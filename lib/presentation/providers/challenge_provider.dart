import 'package:flutter/foundation.dart';
import 'package:prisma/data/models/challenge.dart';
import 'package:prisma/data/repositories/challenge_repository.dart';

/// Provider pour la gestion d'une session de défis MIL.
class ChallengeProvider extends ChangeNotifier {
  ChallengeProvider({ChallengeRepository? repository})
      : _repository = repository ?? MockChallengeRepository();

  final ChallengeRepository _repository;

  ChallengeSession? _session;
  int _currentIndex = 0;
  String? _selectedOptionId;
  bool _isLoading = false;
  final List<String> _practicedSkills = [];

  ChallengeSession? get session => _session;
  int get currentIndex => _currentIndex;
  String? get selectedOptionId => _selectedOptionId;
  bool get isLoading => _isLoading;
  List<String> get practicedSkills => List.unmodifiable(_practicedSkills);

  Challenge? get currentChallenge =>
      _session != null && _currentIndex < _session!.length
          ? _session![_currentIndex]
          : null;

  bool get isLastChallenge =>
      _session != null && _currentIndex == _session!.length - 1;

  /// Démarre une nouvelle session de défis.
  Future<void> startNewSession() async {
    _isLoading = true;
    _currentIndex = 0;
    _selectedOptionId = null;
    _practicedSkills.clear();
    notifyListeners();

    try {
      _session = await _repository.generateSession();
    } catch (_) {
      _session = null;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  /// Sélectionne une option pour le défi en cours.
  void selectOption(String optionId) {
    _selectedOptionId = optionId;
    notifyListeners();
  }

  /// Valide la réponse et ajoute la compétence si elle n'est pas encore enregistrée.
  void submitAnswer() {
    final challenge = currentChallenge;
    if (challenge != null && !_practicedSkills.contains(challenge.indiceLabel)) {
      _practicedSkills.add(challenge.indiceLabel);
    }
    notifyListeners();
  }

  /// Passe au défi suivant dans la session.
  bool nextChallenge() {
    if (_session != null && _currentIndex < _session!.length - 1) {
      _currentIndex++;
      _selectedOptionId = null;
      notifyListeners();
      return true;
    }
    return false;
  }
}
