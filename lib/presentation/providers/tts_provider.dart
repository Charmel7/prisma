import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/tts/audio_cache_service.dart';
import '../../core/tts/cached_langues_api_tts_service.dart';
import '../../core/tts/langues_api_tts_service.dart';
import '../../core/tts/noop_tts_service.dart';
import '../../core/tts/speech_segment.dart';
import '../../core/tts/tts_config.dart';
import '../../core/tts/tts_service.dart';
import '../../core/tts/tts_state.dart';

/// Gestionnaire d'état du module TTS — Version 3.
///
/// Utilise [CachedLanguesApiTtsService] pour éviter les appels API
/// redondants grâce au cache audio disque.
///
/// Expose [state] (idle / loading / playing) pour que l'UI puisse
/// afficher le bon état du bouton d'écoute.
class TtsProvider extends ChangeNotifier {
  TtsService _service = NoOpTtsService();
  String _selectedVoiceLanguage = TtsConfig.defaultTargetLanguage;
  TtsState _state = TtsState.idle;

  TtsService get service => _service;
  String get selectedVoiceLanguage => _selectedVoiceLanguage;
  TtsState get state => _state;
  bool get isAvailable => _service.isAvailable;
  bool get isPlaying => _state == TtsState.playing;
  bool get isLoading => _state == TtsState.loading;

  Future<void> init() async {
    // Charger la langue de voix depuis SharedPreferences (si disponible).
    try {
      final prefs = await SharedPreferences.getInstance();
      final saved = prefs.getString(TtsConfig.spVoiceLanguageKey);
      if (saved != null && TtsConfig.availableLanguages.contains(saved)) {
        _selectedVoiceLanguage = saved;
      }
    } catch (_) {
      // Ignorer — SharedPreferences peut ne pas être disponible en test.
    }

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

    await _service.speakSegments(
      segments,
      language: _selectedVoiceLanguage,
      onStateChanged: _handleStateChanged,
    );
  }

  Future<void> stop() async {
    await _service.stop();
    _setState(TtsState.idle);
  }

  void _handleStateChanged(TtsState newState) {
    if (newState == _state) return;
    _setState(newState);
  }

  void _setState(TtsState newState) {
    if (_state == newState) return;
    _state = newState;
    // Utiliser addPostFrameCallback pour éviter les rebuilds synchrones
    // coûteux pendant l'animation de pulsation.
    notifyListeners();
  }

  /// Change la langue de voix TTS et persiste le choix.
  Future<void> setVoiceLanguage(String language) async {
    if (!TtsConfig.availableLanguages.contains(language)) return;
    if (language == _selectedVoiceLanguage) return;

    // Arrêter la lecture en cours si elle utilise l'ancienne langue.
    if (_state == TtsState.playing) {
      await stop();
    }

    _selectedVoiceLanguage = language;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(TtsConfig.spVoiceLanguageKey, language);
    notifyListeners();
  }
}
