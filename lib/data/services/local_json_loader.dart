import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:prisma/config/app_config.dart';
import 'package:prisma/core/locale_state.dart';

/// Charge et parse un fichier JSON depuis les assets Flutter.
class LocalJsonLoader {
  const LocalJsonLoader();

  /// Charge une liste depuis un fichier JSON asset.
  ///
  /// Exemple : `loader.loadList('assets/json/articles.json')`
  Future<List<Map<String, dynamic>>> loadList(String assetPath) async {
    final raw = await _loadPreferLocale(assetPath);
    final decoded = jsonDecode(raw) as List<dynamic>;
    return decoded.cast<Map<String, dynamic>>();
  }

  /// Charge un objet unique depuis un fichier JSON asset.
  Future<Map<String, dynamic>> loadMap(String assetPath) async {
    final raw = await _loadPreferLocale(assetPath);
    return jsonDecode(raw) as Map<String, dynamic>;
  }

  Future<String> _loadPreferLocale(String assetPath) async {
    // Utiliser la locale runtime (LocaleState) d'abord, puis le
    // build-time AppConfig.locale en repli.
    final runtimeLocale = LocaleState.currentLocale.toLowerCase();
    final buildLocale = AppConfig.locale.toLowerCase();
    final locale = (runtimeLocale.isNotEmpty ? runtimeLocale : buildLocale);

    // 1. Essayer d'abord les assets localisés dans assets/data/{lang}/
    final translatedCandidates = _candidateTranslatedDataAssets(assetPath, locale);
    for (final candidate in translatedCandidates) {
      try {
        return await rootBundle.loadString(candidate);
      } catch (_) {
        // fall through
      }
    }

    // 2. Puis les candidats suffixés (_fr, _fon, ...) dans le même dossier
    final localizedAssets = _candidateLocalizedAssets(assetPath, locale);
    for (final localized in localizedAssets) {
      if (localized == assetPath) continue;
      try {
        return await rootBundle.loadString(localized);
      } catch (_) {
        // fall through
      }
    }

    // 3. Fallback sur l'asset original
    return await rootBundle.loadString(assetPath);
  }

  List<String> _candidateTranslatedDataAssets(String assetPath, String locale) {
    final baseName = assetPath.replaceFirst(RegExp(r'^.*/'), '').replaceFirst(RegExp(r'\.json$'), '');
    final candidates = <String>[];

    // Les assets traduits existent seulement pour fr/fon/yoruba dans
    // assets/data/{lang}/. Pour 'en', on utilise le fallback classique
    // (assets/json/tips_en.json, etc.).
    final translatedLangs = <String>{'fr', 'fon', 'yoruba'};

    if (locale.isNotEmpty && translatedLangs.contains(locale)) {
      candidates.add('assets/data/$locale/$baseName.json');
    }

    final language = locale.split('-').first;
    if (language.isNotEmpty && language != locale && translatedLangs.contains(language)) {
      candidates.add('assets/data/$language/$baseName.json');
    }

    return candidates;
  }

  List<String> _candidateLocalizedAssets(String assetPath, String locale) {
    final baseName = assetPath.replaceFirst(RegExp(r'\.json$'), '');
    final candidates = <String>[];

    if (locale.isNotEmpty) {
      candidates.add('${baseName}_$locale.json');
    }

    final language = locale.split('-').first;
    if (language.isNotEmpty && language != locale) {
      candidates.add('${baseName}_$language.json');
    }

    return candidates;
  }
}