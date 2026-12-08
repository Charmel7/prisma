import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:prisma/data/models/analysis_result.dart';
import 'package:prisma/data/repositories/analysis_repository.dart';

enum AnalysisState { idle, analyzing, completed, error }

enum AnalysisStep { step1, step2, step3, step4 }

/// Provider pour la gestion du déroulement de l'analyse simulée.
class AnalysisProvider extends ChangeNotifier {
  AnalysisProvider({AnalysisRepository? repository})
      : _repository = repository ?? MockAnalysisRepository();

  final AnalysisRepository _repository;

  AnalysisState _state = AnalysisState.idle;
  int _currentStep = 0;
  AnalysisResult? _result;
  String? _errorMessage;

  final List<AnalysisStep> _steps = const [
    AnalysisStep.step1,
    AnalysisStep.step2,
    AnalysisStep.step3,
    AnalysisStep.step4,
  ];

  AnalysisState get state => _state;
  int get currentStep => _currentStep;
  List<AnalysisStep> get steps => _steps;
  AnalysisResult? get result => _result;
  String? get errorMessage => _errorMessage;

  /// Lance l'analyse simulée du contenu donné.
  Future<void> startAnalysis(String content) async {
    _state = AnalysisState.analyzing;
    _currentStep = 0;
    _result = null;
    _errorMessage = null;
    notifyListeners();

    // Simulation des étapes d'analyse
    for (int i = 0; i < _steps.length; i++) {
      await Future<void>.delayed(const Duration(milliseconds: 1400));
      _currentStep = i;
      notifyListeners();
    }

    try {
      _result = await _repository.analyzeContent(content);
      _state = AnalysisState.completed;
    } catch (e) {
      _errorMessage = null;
      _state = AnalysisState.error;
    }
    notifyListeners();
  }

  void reset() {
    _state = AnalysisState.idle;
    _currentStep = 0;
    _result = null;
    _errorMessage = null;
    notifyListeners();
  }
}
