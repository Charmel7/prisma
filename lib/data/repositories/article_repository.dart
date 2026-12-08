import 'package:prisma/core/locale_state.dart';
import 'package:prisma/data/models/article.dart';
import 'package:prisma/data/services/local_json_loader.dart';

/// Contrat du repository d'articles.
abstract class ArticleRepository {
  /// Récupère la liste de tous les articles.
  Future<List<Article>> getArticles();

  /// Récupère un article par son identifiant.
  Future<Article?> getArticleById(String id);
}

/// Implémentation mock : charge la liste d'articles depuis articles.json.
class MockArticleRepository implements ArticleRepository {
  MockArticleRepository({LocalJsonLoader? loader})
      : _loader = loader ?? const LocalJsonLoader();

  final LocalJsonLoader _loader;
  List<Article>? _cache;
  String? _cachedLocale;

  Future<List<Article>> _loadAll() async {
    final locale = LocaleState.currentLocale;
    // Invalider le cache si la langue a changé.
    if (_cache == null || _cachedLocale != locale) {
      final data = await _loader.loadList('assets/json/articles.json');
      _cache = data.map(Article.fromJson).toList();
      _cachedLocale = locale;
    }
    return _cache!;
  }

  @override
  Future<List<Article>> getArticles() async {
    return await _loadAll();
  }

  @override
  Future<Article?> getArticleById(String id) async {
    final articles = await _loadAll();
    try {
      return articles.firstWhere((a) => a.id == id);
    } catch (_) {
      return null;
    }
  }
}
