import 'speech_segment.dart';
import 'tts_state.dart';

/// Contrat pour tout service TTS (réel ou neutre).
abstract class TtsService {
  bool get isAvailable;

  /// Vocalise une liste de segments dans la langue cible.
  ///
  /// Si [language] est null, le service utilise [TtsConfig.defaultTargetLanguage].
  ///
  /// [onStateChanged] est appelé à chaque transition d'état majeur
  /// (loading → playing → idle) pour permettre à l'UI de se mettre à jour
  /// sans rebuild coûteux.
  Future<void> speakSegments(
    List<SpeechSegment> segments, {
    String? language,
    void Function(TtsState)? onStateChanged,
  });

  /// Arrête la lecture en cours.
  Future<void> stop();
}
