import 'dart:math';
import 'package:prisma/core/locale_state.dart';
import 'package:prisma/data/models/tip.dart';
import 'package:prisma/data/services/local_json_loader.dart';

/// Contrat du repository de conseils (Tips).
abstract class TipRepository {
  /// Récupère le conseil du jour (ou un conseil aléatoire).
  Future<Tip> getDailyTip();
}

/// Implémentation mock : tire un conseil depuis tips.json.
class MockTipRepository implements TipRepository {
  MockTipRepository({LocalJsonLoader? loader})
      : _loader = loader ?? const LocalJsonLoader();

  final LocalJsonLoader _loader;
  final Random _random = Random();
  List<Tip>? _cache;
  String? _cachedLocale;

  Future<List<Tip>> _loadAll() async {
    final locale = LocaleState.currentLocale;
    // Invalider le cache si la langue a changé.
    if (_cache == null || _cachedLocale != locale) {
      final data = await _loader.loadList('assets/json/tips.json');
      _cache = data.map(Tip.fromJson).toList();
      _cachedLocale = locale;
    }
    return _cache!;
  }

  @override
  Future<Tip> getDailyTip() async {
    final tips = await _loadAll();
    return tips[_random.nextInt(tips.length)];
  }
}
