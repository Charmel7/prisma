import 'dart:math';
import 'package:prisma/core/locale_state.dart';
import 'package:prisma/data/models/challenge.dart';
import 'package:prisma/data/services/local_json_loader.dart';

/// Contrat du repository de défis.
abstract class ChallengeRepository {
  /// Génère une session de 4 défis tirés aléatoirement.
  Future<ChallengeSession> generateSession();
}

/// Implémentation mock : charge depuis challenges.json et tire 4 défis aléatoires.
class MockChallengeRepository implements ChallengeRepository {
  MockChallengeRepository({LocalJsonLoader? loader})
      : _loader = loader ?? const LocalJsonLoader();

  final LocalJsonLoader _loader;
  final Random _random = Random();
  List<Challenge>? _cache;
  String? _cachedLocale;

  Future<List<Challenge>> _loadAll() async {
    final locale = LocaleState.currentLocale;
    // Invalider le cache si la langue a changé.
    if (_cache == null || _cachedLocale != locale) {
      final data = await _loader.loadList('assets/json/challenges.json');
      _cache = data.map(Challenge.fromJson).toList();
      _cachedLocale = locale;
    }
    return _cache!;
  }

  @override
  Future<ChallengeSession> generateSession() async {
    final all = await _loadAll();
    final shuffled = List<Challenge>.from(all)..shuffle(_random);
    return ChallengeSession(challenges: shuffled.take(4).toList());
  }
}
