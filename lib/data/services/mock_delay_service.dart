import 'dart:math';

/// Simule un délai réseau pour le prototype.
///
/// Utiliser pour rendre l'analyse réaliste sans backend réel.
/// TODO(hackathon): Remplacer par un vrai appel API en production.
class MockDelayService {
  const MockDelayService();

  static final Random _random = Random();

  /// Délai d'analyse variable entre [minMs] et [maxMs] millisecondes.
  Future<void> analysisDelay({
    int minMs = 1500,
    int maxMs = 3000,
  }) async {
    final delay = minMs + _random.nextInt(maxMs - minMs);
    await Future<void>.delayed(Duration(milliseconds: delay));
  }

  /// Délai court pour les chargements de données statiques (JSON).
  Future<void> quickDelay() async {
    await Future<void>.delayed(const Duration(milliseconds: 200));
  }
}
