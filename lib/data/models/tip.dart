/// Conseil pédagogique affiché en bas de l'écran Home.
class Tip {
  const Tip({
    required this.id,
    required this.text,
    this.articleId,
  });

  final String id;
  final String? text;

  /// Lien optionnel vers un article pour "Découvrir pourquoi".
  final String? articleId;

  factory Tip.fromJson(Map<String, dynamic> json) {
    return Tip(
      id: json['id'] as String,
      text: json['text'] as String?,
      articleId: json['articleId'] as String?,
    );
  }
}
