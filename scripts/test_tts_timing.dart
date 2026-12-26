#!/usr/bin/env dart
// ignore_for_file: avoid_print, dangling_library_doc_comments, unused_local_variable

/// Script de test — Mesure le temps de TTS sur un article traduit.
///
/// Usage :
///   dart run scripts/test_tts_timing.dart [langue]
///
/// Exemple :
///   dart run scripts/test_tts_timing.dart fon
///   dart run scripts/test_tts_timing.dart yoruba

import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:http/http.dart' as http;

// ---------------------------------------------------------------------------
// Configuration (identique à tts_config.dart)
// ---------------------------------------------------------------------------
const String _apiBaseUrl = 'https://ronaldodev-api.hf.space';
final String _hfToken = Platform.environment['TTS_HF_TOKEN'] ?? '';
final String _apiKey = Platform.environment['TTS_API_KEY'] ?? '';

const Map<String, String> _apiTtsCodes = {
  'fr': 'fr',
  'fon': 'fon',
  'yoruba': 'yoruba',
};

Map<String, String> get _headers => {
      'Authorization': 'Bearer $_hfToken',
      'X-API-Key': _apiKey,
      'Content-Type': 'application/json',
    };

// ---------------------------------------------------------------------------
// TTS API call (identique à LanguesApiTtsService.fetchAudioBytes)
// ---------------------------------------------------------------------------
Future<Uint8List> fetchAudioBytes(String text, String language) async {
  final apiLang = _apiTtsCodes[language] ?? language;
  final body = jsonEncode({
    'text': text,
    'language': apiLang,
  });

  final response = await http.post(
    Uri.parse('$_apiBaseUrl/api/v1/tts'),
    headers: _headers,
    body: body,
  );

  if (response.statusCode != 200) {
    throw Exception('TTS HTTP ${response.statusCode} : ${response.body}');
  }

  return response.bodyBytes;
}

// ---------------------------------------------------------------------------
// Main
// ---------------------------------------------------------------------------
Future<void> main(List<String> args) async {
  if (_hfToken.isEmpty || _apiKey.isEmpty) {
    stderr.writeln('Variables manquantes : TTS_HF_TOKEN et TTS_API_KEY (voir .env.example).');
    exit(64);
  }
  final language = args.isNotEmpty ? args[0] : 'fon';
  final articlePath = 'assets/data/$language/articles.json';

  print('==============================================');
  print('  Test TTS — Article en $language');
  print('==============================================');
  print('');

  final file = File(articlePath);
  if (!file.existsSync()) {
    print('ERREUR : Fichier introuvable : $articlePath');
    print('         Assurez-vous d\'avoir genere les traductions.');
    exit(1);
  }

  final jsonString = await file.readAsString();
  final List<dynamic> articles = jsonDecode(jsonString) as List<dynamic>;
  if (articles.isEmpty) {
    print('ERREUR : Aucun article trouvé.');
    exit(1);
  }

  final article = articles.first as Map<String, dynamic>;
  final title = article['title'] as String;
  final body = article['body'] as String;
  final articleId = article['id'] as String;

  print('Article selectionne : $articleId');
  print('Titre  : ${title.substring(0, title.length > 60 ? 60 : title.length)}...');
  print('Corps  : ${body.length} caracteres');
  print('');

  final segments = <Map<String, String>>[
    {'role': 'title', 'text': title},
    {'role': 'body', 'text': body},
  ];

  print('Segments a vocaliser : ${segments.length}');
  print('');

  int successCount = 0;
  int failCount = 0;
  final stopwatch = Stopwatch()..start();

  for (final segment in segments) {
    final role = segment['role']!;
    final text = segment['text']!;
    final preview = text.length > 60 ? '${text.substring(0, 60)}...' : text;

    stdout.write('  [$role] "$preview" — Appel TTS... ');
    final segmentWatch = Stopwatch()..start();

    try {
      final audioBytes = await fetchAudioBytes(text, language);
      segmentWatch.stop();
      print('OK (${audioBytes.length} octets, ${segmentWatch.elapsedMilliseconds}ms)');
      successCount++;
    } catch (e) {
      segmentWatch.stop();
      print('ECHEC ($e)');
      failCount++;
    }
  }

  stopwatch.stop();
  print('');
  print('==============================================');
  print('Resultat :');
  print('  Segments reussis : $successCount / ${segments.length}');
  print('  Segments echoues : $failCount / ${segments.length}');
  print('  Temps total : ${stopwatch.elapsed}');
  print('');
  if (successCount > 0) {
    final avg = stopwatch.elapsedMilliseconds / (1.0 * successCount);
    print('  Temps moyen par segment : ${avg.toStringAsFixed(0)}ms');
    print('');
    print('NOTE : Avec le cache audio, les segments vocauxises une seule');
    print('fois. Les appels API ne sont faits qu\'en premier lecture.');
  }
  print('==============================================');
}
