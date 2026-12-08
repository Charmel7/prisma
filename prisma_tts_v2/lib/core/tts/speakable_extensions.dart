import '../../models/article.dart';
import '../../models/analysis_result.dart';
import '../../models/facet.dart';
import '../../models/challenge.dart';
import '../../models/tip.dart';
import 'speech_segment.dart';

extension ArticleSpeakable on Article {
  List<SpeechSegment> toSpeechSegments() {
    return [
      if (title.trim().isNotEmpty) SpeechSegment(title, role: 'title'),
      if (body.trim().isNotEmpty) SpeechSegment(body, role: 'body'),
    ];
  }
}

extension AnalysisResultSpeakable on AnalysisResult {
  List<SpeechSegment> toSpeechSegments() {
    final segments = <SpeechSegment>[];

    for (final facet in facets) {
      final text = '${facet.title}. ${facet.description}'.trim();
      if (text.isNotEmpty) {
        segments.add(SpeechSegment(text, role: 'facet'));
      }
    }

    if (conclusion.trim().isNotEmpty) {
      segments.add(SpeechSegment(conclusion, role: 'conclusion'));
    }

    return segments;
  }
}

extension ChallengeSpeakable on Challenge {
  List<SpeechSegment> toSpeechSegments() {
    final segments = <SpeechSegment>[];

    if (question.trim().isNotEmpty) {
      segments.add(SpeechSegment(question, role: 'question'));
    }

    for (final option in options) {
      if (option.label.trim().isNotEmpty) {
        segments.add(SpeechSegment(option.label, role: 'option'));
      }
    }

    return segments;
  }

  List<SpeechSegment> toFeedbackSpeechSegments() {
    final segments = <SpeechSegment>[];

    if (indiceLabel.trim().isNotEmpty) {
      segments.add(SpeechSegment(indiceLabel, role: 'hint'))
    }

    if (explanation.trim().isNotEmpty) {
      segments.add(SpeechSegment(explanation, role: 'explanation'));
    }

    return segments;
  }
}

extension TipSpeakable on Tip {
  List<SpeechSegment> toSpeechSegments() {
    if (text.trim().isEmpty) return [];
    return [SpeechSegment(text, role: 'tip')];
  }
}

/// Helper pour générer des segments depuis une Map brute
/// (utile pour les JSON traduits chargés dynamiquement).
extension MapSpeakable on Map<String, dynamic> {
  SpeechSegment? toSegment(String key, {String role = 'text'}) {
    final value = this[key];
    if (value is String && value.trim().isNotEmpty) {
      return SpeechSegment(value.trim(), role: role);
    }
    return null;
  }
}
