import 'package:prisma/data/models/facet.dart';

/// Niveau de confiance du résultat d'analyse.
enum AnalysisConfidence { high, uncertain, error }

/// Résultat complet d'une analyse simulée.
class AnalysisResult {
  const AnalysisResult({
    required this.id,
    required this.facets,
    required this.conclusion,
    required this.confidence,
  });

  final String id;
  final List<Facet> facets;

  /// Phrase de conclusion en langage clair, sans jargon technique.
  final String conclusion;
  final AnalysisConfidence confidence;

  factory AnalysisResult.fromJson(Map<String, dynamic> json) {
    return AnalysisResult(
      id: json['id'] as String,
      facets: (json['facets'] as List<dynamic>)
          .map((f) => Facet.fromJson(f as Map<String, dynamic>))
          .toList(),
      conclusion: json['conclusion'] as String,
      confidence: _confidenceFromString(json['confidence'] as String),
    );
  }

  static AnalysisConfidence _confidenceFromString(String value) {
    return switch (value) {
      'high' => AnalysisConfidence.high,
      'uncertain' => AnalysisConfidence.uncertain,
      _ => AnalysisConfidence.error,
    };
  }
}
