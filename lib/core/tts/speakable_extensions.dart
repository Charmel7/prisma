import 'package:prisma/data/models/analysis_result.dart';
import 'package:prisma/data/models/article.dart';
import 'package:prisma/data/models/challenge.dart';
import 'package:prisma/data/models/tip.dart';

import 'speech_segment.dart';

// ---------------------------------------------------------------------------
// Article
// ---------------------------------------------------------------------------
extension ArticleSpeakable on Article {
  /// Ordre de lecture : titre → résumé → corps (section par section).
  List<SpeechSegment> toSpeechSegments() {
    final segments = <SpeechSegment>[];

    if (title.trim().isNotEmpty) {
      segments.add(SpeechSegment(title, role: 'title'));
    }

    if (summary.trim().isNotEmpty) {
      segments.add(SpeechSegment(summary, role: 'summary'));
    }

    if (body.trim().isNotEmpty) {
      segments.add(SpeechSegment(body, role: 'body'));
    }

    return segments;
  }
}

// ---------------------------------------------------------------------------
// AnalysisResult
// ---------------------------------------------------------------------------
extension AnalysisResultSpeakable on AnalysisResult {
  /// Ordre de lecture : conclusion → chaque facette (title + description).
  List<SpeechSegment> toSpeechSegments() {
    final segments = <SpeechSegment>[];

    if (conclusion.trim().isNotEmpty) {
      segments.add(SpeechSegment(conclusion, role: 'conclusion'));
    }

    for (final facet in facets) {
      final text = '${facet.title}. ${facet.description}'.trim();
      if (text.isNotEmpty) {
        segments.add(SpeechSegment(text, role: 'facet'));
      }
    }

    return segments;
  }
}

// ---------------------------------------------------------------------------
// Challenge — question + options
// ---------------------------------------------------------------------------
extension ChallengeSpeakable on Challenge {
  /// Segments lus pendant la session (avant réponse) :
  /// question → options (a, b, c) dans l'ordre.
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

  /// Segments lus après réponse (feedback) :
  /// question → options → explication.
  /// L'explication n'est jamais lue avant que l'utilisateur ait répondu.
  List<SpeechSegment> toFeedbackSpeechSegments() {
    final segments = <SpeechSegment>[];

    if (question.trim().isNotEmpty) {
      segments.add(SpeechSegment(question, role: 'question'));
    }

    for (final option in options) {
      if (option.label.trim().isNotEmpty) {
        segments.add(SpeechSegment(option.label, role: 'option'));
      }
    }

    if (explanation.trim().isNotEmpty) {
      segments.add(SpeechSegment(explanation, role: 'explanation'));
    }

    return segments;
  }
}

// ---------------------------------------------------------------------------
// Tip
// ---------------------------------------------------------------------------
extension TipSpeakable on Tip {
  /// Un seul segment : le texte du tip.
  List<SpeechSegment> toSpeechSegments() {
    final text = this.text;
    if (text == null || text.trim().isEmpty) return [];
    return [SpeechSegment(text, role: 'tip')];
  }
}

// ---------------------------------------------------------------------------
// Map — helper pour les JSON traduits chargés dynamiquement
// ---------------------------------------------------------------------------
extension MapSpeakable on Map<String, dynamic> {
  SpeechSegment? toSegment(String key, {String role = 'text'}) {
    final value = this[key];
    if (value is String && value.trim().isNotEmpty) {
      return SpeechSegment(value.trim(), role: role);
    }
    return null;
  }
}
