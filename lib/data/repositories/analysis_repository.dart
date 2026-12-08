import 'dart:math';
import 'package:prisma/core/locale_state.dart';
import 'package:prisma/data/models/analysis_result.dart';
import 'package:prisma/data/services/local_json_loader.dart';
import 'package:prisma/data/services/mock_delay_service.dart';

/// Contrat du repository d'analyse.
abstract class AnalysisRepository {
  /// Analyse un contenu et retourne un résultat simulé.
  ///
  /// [content] : le texte ou l'URL soumis.
  /// TODO(hackathon): Remplacer l'implémentation mock par un vrai appel API.
  Future<AnalysisResult> analyzeContent(String content);
}

/// Implémentation mock : sélectionne un résultat pré-défini aléatoirement.
class MockAnalysisRepository implements AnalysisRepository {
  MockAnalysisRepository({
    LocalJsonLoader? loader,
    MockDelayService? delayService,
  })  : _loader = loader ?? const LocalJsonLoader(),
        _delayService = delayService ?? const MockDelayService();

  final LocalJsonLoader _loader;
  final MockDelayService _delayService;
  final Random _random = Random();

  List<AnalysisResult>? _cache;
  String? _cachedLocale;

  Future<List<AnalysisResult>> _loadResults() async {
    final locale = LocaleState.currentLocale;
    // Invalider le cache si la langue a changé.
    if (_cache == null || _cachedLocale != locale) {
      final data = await _loader.loadList('assets/json/analysis_results.json');
      _cache = data.map(AnalysisResult.fromJson).toList();
      _cachedLocale = locale;
    }
    return _cache!;
  }

  @override
  Future<AnalysisResult> analyzeContent(String content) async {
    await _delayService.analysisDelay();
    final results = await _loadResults();
    return results[_random.nextInt(results.length)];
  }
}
