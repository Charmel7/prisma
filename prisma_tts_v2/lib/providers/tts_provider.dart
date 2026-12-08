import 'package:flutter/foundation.dart';

import '../core/tts/audio_cache_service.dart';
import '../core/tts/cached_langues_api_tts_service.dart';
import '../core/tts/langues_api_tts_service.dart';
import '../core/tts/noop_tts_service.dart';
import '../core/tts/speech_segment.dart';
import '../core/tts/tts_config.dart';
import '../core/tts/tts_service.dart';

/// Gestionnaire d'état du module TTS — Version 2.
///
/// Utilise [CachedLanguesApiTtsService] pour éviter les appels API
/// redondants grâce au cache audio disque.
class TtsProvider extends ChangeNotifier {
  TtsService _service = NoOpTtsService();
  String _selectedLanguage = TtsConfig.defaultTargetLanguage;
  bool _isPlaying = false;

  TtsService get service => _service;
  String get selectedLanguage => _selectedLanguage;
  bool get isPlaying => _isPlaying;
  bool get isAvailable => _service.isAvailable;

  Future<void> init() async {
    if (!TtsConfig.ttsEnabled) {
      _service = NoOpTtsService();
      notifyListeners();
      return;
    }

    final apiService = LanguesApiTtsService(
      baseUrl: TtsConfig.apiBaseUrl,
      hfToken: TtsConfig.hfAuthToken,
      apiKey: TtsConfig.apiKey,
    );

    await apiService.init();

    if (apiService.isAvailable) {
      final cache = AudioCacheService();
      final cachedService = CachedLanguesApiTtsService(
        apiService: apiService,
        cache: cache,
      );
      await cachedService.init();
      _service = cachedService;
    } else {
      _service = NoOpTtsService();
    }

    notifyListeners();
  }

  Future<void> speakSegments(List<SpeechSegment> segments) async {
    if (!_service.isAvailable || segments.isEmpty) return;

    _isPlaying = true;
    notifyListeners();

    await _service.speakSegments(segments, language: _selectedLanguage);

    _isPlaying = false;
    notifyListeners();
  }

  Future<void> stop() async {
    await _service.stop();
    _isPlaying = false;
    notifyListeners();
  }

  void setLanguage(String language) {
    if (TtsConfig.availableLanguages.contains(language)) {
      _selectedLanguage = language;
      notifyListeners();
    }
  }
}
