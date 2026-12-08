import 'dart:developer' as developer;
import 'dart:typed_data';

import 'package:audioplayers/audioplayers.dart';

import 'audio_cache_service.dart';
import 'langues_api_tts_service.dart';
import 'speech_segment.dart';
import 'tts_config.dart';
import 'tts_service.dart';

/// Wrapper TTS avec cache audio disque.
///
/// Avant chaque appel API :
/// 1. Vérifie le cache disque
/// 2. Si trouvé → joue directement
/// 3. Sinon → appelle l'API, joue, puis stocke dans le cache
///
/// Ainsi, un segment n'est jamais vocalisé deux fois via l'API.
class CachedLanguesApiTtsService implements TtsService {
  CachedLanguesApiTtsService({
    required LanguesApiTtsService apiService,
    required AudioCacheService cache,
  })  : _api = apiService,
        _cache = cache;

  final LanguesApiTtsService _api;
  final AudioCacheService _cache;
  AudioPlayer? _player;

  @override
  bool get isAvailable => _api.isAvailable;

  Future<void> init() async {
    await _cache.init();
  }

  @override
  Future<void> speakSegments(
    List<SpeechSegment> segments, {
    String? language,
  }) async {
    final targetLang = language ?? TtsConfig.defaultTargetLanguage;

    for (final segment in segments) {
      try {
        final text = segment.text.trim();
        if (text.isEmpty) continue;

        // 1. Vérifier le cache
        final cached = await _cache.get(text, targetLang);

        Uint8List audioBytes;
        if (cached != null) {
          developer.log('[TTS] Cache hit : ${segment.role}');
          audioBytes = cached;
        } else {
          developer.log('[TTS] Cache miss : ${segment.role} — appel API');
          audioBytes = await _api.fetchAudioBytes(text, targetLang);
          await _cache.put(text, targetLang, audioBytes);
        }

        // 2. Jouer
        _player ??= AudioPlayer();
        await _player!.stop();
        await _player!.play(BytesSource(audioBytes));
        await _player!.onPlayerComplete.first;
      } catch (e, st) {
        developer.log(
          '[TTS] Erreur segment "${segment.role}" — ignoré',
          error: e,
          stackTrace: st,
        );
        continue;
      }
    }
  }

  @override
  Future<void> stop() async {
    if (_player != null) await _player!.stop();
    await _api.stop();
  }
}
