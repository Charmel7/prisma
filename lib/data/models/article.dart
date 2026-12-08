import 'package:prisma/core/constants/article_illustrations.dart';

/// Article pédagogique MIL affiché dans ResourcesScreen et ArticleDetailScreen.
class Article {
  const Article({
    required this.id,
    required this.title,
    required this.summary,
    required this.readingTime,
    required this.body,
    this.illustrationAsset,
    this.source,
  });

  final String id;
  final String title;
  final String summary;
  final String readingTime;
  final String body;

  /// Asset illustration optionnel (ex: 'assets/illustrations/...svg').
  final String? illustrationAsset;

  /// Source/référence de l'article (URL ou nom).
  final String? source;

  /// Illustration résolue : champ JSON ou repli par identifiant d'article.
  String get resolvedIllustrationAsset => ArticleIllustrations.forArticle(
        id: id,
        illustrationAsset: illustrationAsset,
      );

  factory Article.fromJson(Map<String, dynamic> json) {
    return Article(
      id: json['id'] as String,
      title: json['title'] as String,
      summary: json['summary'] as String,
      readingTime: json['readingTime'] as String,
      body: json['body'] as String,
      illustrationAsset: json['illustrationAsset'] as String?,
      source: json['source'] as String?,
    );
  }
}

