import 'dart:convert';
import 'dart:developer' as developer;
import 'dart:typed_data';

import 'package:audioplayers/audioplayers.dart';
import 'package:http/http.dart' as http;

import 'speech_segment.dart';
import 'tts_config.dart';
import 'tts_service.dart';
import 'tts_state.dart';

/// Service TTS réel utilisant l'API directe de 229Langues.
///
/// **V2** : expose `fetchAudioBytes()` pour permettre au cache de stocker
/// les fichiers audio sans duplication de logique.
class LanguesApiTtsService implements TtsService {
  LanguesApiTtsService({
    required this.baseUrl,
    required this.hfToken,
    required this.apiKey,
  });

  final String baseUrl;
  final String hfToken;
  final String apiKey;

  bool _isAvailable = false;
  AudioPlayer? _player;

  @override
  bool get isAvailable => _isAvailable;

  Future<void> init() async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/api/v1/languages'),
        headers: _headers,
      );
      _isAvailable = response.statusCode == 200;
      developer.log('[TTS] Health check : ${_isAvailable ? "OK" : "KO"}');
    } catch (e, st) {
      _isAvailable = false;
      developer.log('[TTS] Health check échoué', error: e, stackTrace: st);
    }
  }

  Map<String, String> get _headers => {
        'Authorization': 'Bearer $hfToken',
        'X-API-Key': apiKey,
        'Content-Type': 'application/json',
      };

  /// Traduction (gardée pour compatibilité / fallback)
  Future<String?> translate(String text, String from, String to) async {
    final body = jsonEncode({
      'text': text,
      'from_lang': from,
      'to_lang': to,
      'save_to_cache': true,
    });

    final response = await http.post(
      Uri.parse('$baseUrl/api/v1/translate'),
      headers: _headers,
      body: body,
    );

    if (response.statusCode != 200) {
      throw Exception('Translate HTTP ${response.statusCode}');
    }

    final jsonBody = jsonDecode(response.body) as Map<String, dynamic>;
    if (jsonBody['success'] != true) {
      throw Exception('Translate API error : ${jsonBody['error']}');
    }

    final data = jsonBody['data'] as Map<String, dynamic>;
    return data['text'] as String?;
  }

  /// Récupère les bytes audio bruts depuis l'API TTS.
  Future<Uint8List> fetchAudioBytes(String text, String language) async {
    final apiLang = TtsConfig.toApiTtsCode(language);

    final body = jsonEncode({
      'text': text,
      'language': apiLang,
    });

    final response = await http.post(
      Uri.parse('$baseUrl/api/v1/tts'),
      headers: _headers,
      body: body,
    );

    if (response.statusCode != 200) {
      throw Exception('TTS HTTP ${response.statusCode}');
    }

    return response.bodyBytes;
  }

  Future<void> _playBytes(Uint8List bytes) async {
    _player ??= AudioPlayer();
    await _player!.stop();
    await _player!.play(BytesSource(bytes));
    await _player!.onPlayerComplete.first;
  }

  @override
  Future<void> speakSegments(
    List<SpeechSegment> segments, {
    String? language,
    void Function(TtsState)? onStateChanged,
  }) async {
    final targetLang = language ?? TtsConfig.defaultTargetLanguage;
    final sourceLang = TtsConfig.defaultSourceLanguage;
    final needTranslation = sourceLang != targetLang;

    onStateChanged?.call(TtsState.loading);

    for (final segment in segments) {
      try {
        String textToSpeak = segment.text.trim();
        if (textToSpeak.isEmpty) continue;

        onStateChanged?.call(TtsState.loading);

        if (needTranslation) {
          final translated = await translate(textToSpeak, sourceLang, targetLang);
          if (translated != null && translated.trim().isNotEmpty) {
            textToSpeak = translated.trim();
          }
        }

        final bytes = await fetchAudioBytes(textToSpeak, targetLang);

        onStateChanged?.call(TtsState.playing);
        await _playBytes(bytes);
      } catch (e, st) {
        developer.log(
          '[TTS] Erreur segment "${segment.role}" — ignoré',
          error: e,
          stackTrace: st,
        );
        continue;
      }
    }

    onStateChanged?.call(TtsState.idle);
  }

  @override
  Future<void> stop() async {
    if (_player != null) await _player!.stop();
  }
}
