import 'dart:convert';

import 'package:flutter/services.dart';

/// Charge les contenus JSON traduits depuis les assets.
///
/// Structure attendue dans `pubspec.yaml` :
/// ```yaml
/// flutter:
///   assets:
///     - assets/data/fr/
///     - assets/data/fon/
///     - assets/data/yoruba/
/// ```
///
/// Usage :
/// ```dart
/// final articles = await TranslatedAssetLoader.loadArticles('fon');
/// ```
class TranslatedAssetLoader {
  static const String _basePath = 'assets/data';

  /// Charge une liste d'objets depuis un JSON traduit.
  static Future<List<T>> loadList<T>(
    String assetName,
    String language,
    T Function(Map<String, dynamic>) fromJson,
  ) async {
    final path = '$_basePath/$language/$assetName.json';
    final jsonString = await rootBundle.loadString(path);
    final List<dynamic> jsonList = jsonDecode(jsonString);
    return jsonList.map((e) => fromJson(e as Map<String, dynamic>)).toList();
  }

  /// Charge un objet unique depuis un JSON traduit.
  static Future<T> loadObject<T>(
    String assetName,
    String language,
    T Function(Map<String, dynamic>) fromJson,
  ) async {
    final path = '$_basePath/$language/$assetName.json';
    final jsonString = await rootBundle.loadString(path);
    final jsonMap = jsonDecode(jsonString) as Map<String, dynamic>;
    return fromJson(jsonMap);
  }

  // -------------------------------------------------------------------------
  // Helpers pratiques (à adapter selon vos noms de fichiers)
  // -------------------------------------------------------------------------

  static Future<List<dynamic>> loadArticles(String language) async {
    return _loadRawList('articles', language);
  }

  static Future<List<dynamic>> loadChallenges(String language) async {
    return _loadRawList('challenges', language);
  }

  static Future<List<dynamic>> loadTips(String language) async {
    return _loadRawList('tips', language);
  }

  static Future<List<dynamic>> _loadRawList(String name, String language) async {
    final path = '$_basePath/$language/$name.json';
    final jsonString = await rootBundle.loadString(path);
    return jsonDecode(jsonString) as List<dynamic>;
  }
}
