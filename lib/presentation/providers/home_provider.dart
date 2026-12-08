import 'package:flutter/foundation.dart';
import 'package:prisma/data/models/tip.dart';
import 'package:prisma/data/repositories/tip_repository.dart';

/// Provider pour la gestion de l'état de l'écran Home.
class HomeProvider extends ChangeNotifier {
  HomeProvider({TipRepository? tipRepository})
      : _tipRepository = tipRepository ?? MockTipRepository();

  final TipRepository _tipRepository;

  Tip? _dailyTip;
  bool _isLoading = false;

  Tip? get dailyTip => _dailyTip;
  bool get isLoading => _isLoading;

  Future<void> loadDailyTip() async {
    if (_isLoading) return;
    _isLoading = true;
    notifyListeners();
    try {
      _dailyTip = await _tipRepository.getDailyTip();
    } catch (_) {
      // Fallback
      _dailyTip = const Tip(
        id: 'fallback',
        text: null,
      );
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  /// Recharge le tip du jour (utilisé quand la langue d'interface change).
  Future<void> reloadDailyTip() => loadDailyTip();
}
