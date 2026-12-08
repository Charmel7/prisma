#!/usr/bin/env dart
// ignore_for_file: avoid_print

/// Script de generation des assets JSON traduits.
///
/// A executer AVANT le build Flutter :
/// ```bash
/// dart scripts/generate_translations.dart
/// ```
///
/// Prerequis :
///   dart pub add http crypto path
///
/// Ce script :
/// 1. Lit les fichiers JSON source depuis `assets/data/fr/`
/// 2. Traduit chaque texte vers `fon` et `yoruba` via l'API 229Langues
/// 3. Ecrit les fichiers traduits dans `assets/data/fon/` et `assets/data/yoruba/`
///
/// **Rate limit** : 5 req/minute -> delai de 13s entre chaque appel.

import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;

// ---------------------------------------------------------------------------
// Configuration
// ---------------------------------------------------------------------------
const String _apiBaseUrl = 'https://ronaldodev-api.hf.space';
const String _hfToken = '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';
const String _apiKey = '4PqlHpzt5FOdCUimOe49D3R97l11l1VhPk7YWaOWo2c';

const String _sourceLang = 'fr';
const List<String> _targetLanguages = ['fon', 'yoruba'];

/// Fichiers a traduire (dans `assets/data/fr/`)
const List<String> _filesToTranslate = [
  'articles',
  'challenges',
  'tips',
  'analysis_results',
];

// ---------------------------------------------------------------------------
// Headers
// ---------------------------------------------------------------------------
Map<String, String> get _headers => {
      'Authorization': 'Bearer $_hfToken',
      'X-API-Key': _apiKey,
      'Content-Type': 'application/json',
    };

// ---------------------------------------------------------------------------
// Traduction d'un texte
// ---------------------------------------------------------------------------
Future<String> translateText(String text, String toLang) async {
  final body = jsonEncode({
    'text': text,
    'from_lang': _sourceLang,
    'to_lang': toLang,
    'save_to_cache': true,
  });

  final response = await http.post(
    Uri.parse('$_apiBaseUrl/api/v1/translate'),
    headers: _headers,
    body: body,
  );

  if (response.statusCode == 429) {
    print('  Rate limit atteint. Attente de 60s...');
    await Future.delayed(const Duration(seconds: 60));
    return translateText(text, toLang);
  }

  if (response.statusCode != 200) {
    throw Exception('HTTP ${response.statusCode} : ${response.body}');
  }

  final jsonBody = jsonDecode(response.body) as Map<String, dynamic>;
  if (jsonBody['success'] != true) {
    throw Exception('API error : ${jsonBody['error']}');
  }

  final data = jsonBody['data'] as Map<String, dynamic>;
  return data['text'] as String;
}

// ---------------------------------------------------------------------------
// Traduction recursive d'un objet JSON
// ---------------------------------------------------------------------------
dynamic _translateValue(dynamic value, String toLang) async {
  if (value is String) {
    if (value.trim().isEmpty) return value;
    final preview = value.length > 40 ? '${value.substring(0, 40)}...' : value;
    print('  Traduction : "$preview"');
    final translated = await translateText(value, toLang);
    await Future.delayed(const Duration(seconds: 13)); // Respect rate limit
    return translated;
  }

  if (value is List) {
    final result = <dynamic>[];
    for (final item in value) {
      result.add(await _translateValue(item, toLang));
    }
    return result;
  }

  if (value is Map) {
    final result = <String, dynamic>{};
    for (final entry in value.entries) {
      result[entry.key as String] = await _translateValue(entry.value, toLang);
    }
    return result;
  }

  return value;
}

// ---------------------------------------------------------------------------
// Main
// ---------------------------------------------------------------------------
Future<void> main() async {
  print('Generation des traductions d\'assets...');
  print('   Source : assets/data/$_sourceLang/');
  print('   Cibles : ${_targetLanguages.join(", ")}');
  print('');

  final sourceDir = Directory('assets/data/$_sourceLang');
  if (!sourceDir.existsSync()) {
    print('Dossier source introuvable : ${sourceDir.path}');
    print('   Creez-le et placez-y vos fichiers JSON.');
    exit(1);
  }

  for (final fileName in _filesToTranslate) {
    final sourceFile = File('${sourceDir.path}/$fileName.json');
    if (!sourceFile.existsSync()) {
      print('Fichier ignore (introuvable) : $fileName.json');
      continue;
    }

    print('Traitement de $fileName.json...');
    final sourceJson = jsonDecode(sourceFile.readAsStringSync());

    for (final targetLang in _targetLanguages) {
      final targetDir = Directory('assets/data/$targetLang');
      targetDir.createSync(recursive: true);

      print('   -> Traduction en $targetLang...');
      final translatedJson = await _translateValue(sourceJson, targetLang);

      final targetFile = File('${targetDir.path}/$fileName.json');
      targetFile.writeAsStringSync(
        const JsonEncoder.withIndent('  ').convert(translatedJson),
      );
      print('   Ecrit : ${targetFile.path}');
    }
    print('');
  }

  print('Termine ! N\'oubliez pas d\'ajouter les nouveaux dossiers dans pubspec.yaml :');
  print('');
  print('flutter:');
  print('  assets:');
  print('    - assets/data/fr/');
  print('    - assets/data/fon/');
  print('    - assets/data/yoruba/');
}
