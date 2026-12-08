/// Modèle représentant une option de réponse à un défi.
class ChallengeOption {
  const ChallengeOption({
    required this.id,
    required this.label,
  });

  final String id;
  final String label;

  factory ChallengeOption.fromJson(Map<String, dynamic> json) {
    return ChallengeOption(
      id: json['id'] as String,
      label: json['label'] as String,
    );
  }
}

/// Modèle représentant un défi MIL (Media and Information Literacy).
class Challenge {
  const Challenge({
    required this.id,
    required this.question,
    required this.options,
    required this.correctOptionId,
    required this.explanation,
    required this.indiceLabel,
    this.articleId,
    this.illustrationAsset,
  });

  final String id;
  final String question;
  final List<ChallengeOption> options;
  final String correctOptionId;
  final String explanation;

  /// Nom de l'indice MIL ciblé (ex: "Vérifier une source").
  final String indiceLabel;
  final String? articleId;
  final String? illustrationAsset;

  factory Challenge.fromJson(Map<String, dynamic> json) {
    return Challenge(
      id: json['id'] as String,
      question: json['question'] as String,
      options: (json['options'] as List<dynamic>)
          .map((o) => ChallengeOption.fromJson(o as Map<String, dynamic>))
          .toList(),
      correctOptionId: json['correctOptionId'] as String,
      explanation: json['explanation'] as String,
      indiceLabel: json['indiceLabel'] as String,
      articleId: json['articleId'] as String?,
      illustrationAsset: json['illustrationAsset'] as String?,
    );
  }
}

/// Session de jeu : une liste ordonnée de défis.
class ChallengeSession {
  const ChallengeSession({
    required this.challenges,
  });

  final List<Challenge> challenges;

  int get length => challenges.length;
  Challenge operator [](int index) => challenges[index];
}
