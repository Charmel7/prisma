/// États possibles du module TTS.
///
/// • [idle]     — repos, aucune lecture ni chargement en cours.
/// • [loading]  — en attente de la réponse de l'API TTS (spinner, pas de pulsation).
/// • [playing]  — un segment audio est en cours de lecture (stop + pulsation).
enum TtsState {
  idle,
  loading,
  playing,
}
