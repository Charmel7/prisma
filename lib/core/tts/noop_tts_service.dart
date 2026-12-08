import 'speech_segment.dart';
import 'tts_service.dart';
import 'tts_state.dart';

/// Service TTS neutre — utilisé quand [TtsConfig.ttsEnabled] est false
/// ou quand l'API n'est pas disponible.
class NoOpTtsService implements TtsService {
  @override
  bool get isAvailable => false;

  @override
  Future<void> speakSegments(
    List<SpeechSegment> segments, {
    String? language,
    void Function(TtsState)? onStateChanged,
  }) async {
    onStateChanged?.call(TtsState.idle);
  }

  @override
  Future<void> stop() async {
    // Rien ne se fait.
  }
}
