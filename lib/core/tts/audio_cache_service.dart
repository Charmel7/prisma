import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:crypto/crypto.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:path_provider/path_provider.dart';

/// Gère le cache audio sur disque.
///
/// Les fichiers sont stockés dans `ApplicationDocumentsDirectory/tts_cache/`
/// (ou `TemporaryDirectory/tts_cache/` sur Web, car `getApplicationDocumentsDirectory`
/// n'est pas disponible sur Flutter Web).
///
/// La clé de cache est un hash MD5 du texte + langue.
class AudioCacheService {
  static const String _cacheFolder = 'tts_cache';

  String? _cacheDir;

  Future<void> init() async {
    try {
      final Directory dir = kIsWeb
          ? await getTemporaryDirectory()
          : await getApplicationDocumentsDirectory();
      _cacheDir = '${dir.path}/$_cacheFolder';

      if (!kIsWeb) {
        await Directory(_cacheDir!).create(recursive: true);
      }
      // Sur Web, le cache disque n'est pas fiable — on se fie au cache en mémoire
      // du navigateur via localStorage. Le dossier temporel est utilisé si possible.
    } catch (_) {
      // Si path_provider échoue (ex: contraintes de sécurité Web), désactiver le cache.
      _cacheDir = null;
    }
  }

  /// Retourne les bytes audio si le fichier est en cache, sinon `null`.
  Future<Uint8List?> get(String text, String language) async {
    if (_cacheDir == null) return null;
    final file = File('$_cacheDir/${_key(text, language)}.wav');
    if (await file.exists()) {
      return file.readAsBytes();
    }
    return null;
  }

  /// Sauvegarde les bytes audio dans le cache.
  Future<void> put(String text, String language, Uint8List bytes) async {
    if (_cacheDir == null) return;
    try {
      final file = File('$_cacheDir/${_key(text, language)}.wav');
      await file.writeAsBytes(bytes);
    } catch (_) {
      // Ignorer les erreurs d'écriture (ex: Web)
    }
  }

  /// Supprime tout le cache audio.
  Future<void> clear() async {
    if (_cacheDir == null) return;
    final dir = Directory(_cacheDir!);
    if (await dir.exists()) {
      await dir.delete(recursive: true);
      await dir.create(recursive: true);
    }
  }

  String _key(String text, String language) {
    final input = '$text|$language';
    return md5.convert(utf8.encode(input)).toString();
  }
}
