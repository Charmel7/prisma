import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:crypto/crypto.dart';
import 'package:path_provider/path_provider.dart';

/// Gère le cache audio sur disque.
///
/// Les fichiers sont stockés dans `ApplicationDocumentsDirectory/tts_cache/`.
/// La clé de cache est un hash MD5 du texte + langue.
class AudioCacheService {
  static const String _cacheFolder = 'tts_cache';

  String? _cacheDir;

  Future<void> init() async {
    final appDir = await getApplicationDocumentsDirectory();
    _cacheDir = '${appDir.path}/$_cacheFolder';
    await Directory(_cacheDir!).create(recursive: true);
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
    final file = File('$_cacheDir/${_key(text, language)}.wav');
    await file.writeAsBytes(bytes);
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
