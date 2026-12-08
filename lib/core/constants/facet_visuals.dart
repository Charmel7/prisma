import 'package:flutter/material.dart';
import 'package:prisma/core/constants/app_colors.dart';
import 'package:prisma/data/models/analysis_result.dart';
import 'package:prisma/l10n/app_localizations.dart';

/// Apparence visuelle d'une facette d'analyse (couleurs + illustration).
class FacetVisual {
  const FacetVisual({
    required this.backgroundColor,
    required this.foregroundColor,
    required this.illustrationAsset,
  });

  final Color backgroundColor;
  final Color foregroundColor;
  final String illustrationAsset;
}

class FacetVisuals {
  FacetVisuals._();

  static const String _scrutinizing =
      'assets/illustrations/senior_scrutinizing_phone_photo_furrowed_brow_v1.svg';
  static const String _magnifying =
      'assets/illustrations/senior_using_magnifying_loupe_on_phone_screen_v1.svg';
  static const String _pensive =
      'assets/illustrations/senior_pensive_confused_question_mark_thought_bubble_v1.svg';
  static const String _inspecting =
      'assets/illustrations/senior_zoomed_inspecting_phone_media_detailed_v1.svg';

  static FacetVisual forIcon(String icon) {
    return switch (icon) {
      'link' => const FacetVisual(
          backgroundColor: AppColors.primaryLight,
          foregroundColor: AppColors.primary,
          illustrationAsset: _scrutinizing,
        ),
      'image' => const FacetVisual(
          backgroundColor: AppColors.secondaryLight,
          foregroundColor: Color(0xFFB45309),
          illustrationAsset: _magnifying,
        ),
      'language' => const FacetVisual(
          backgroundColor: AppColors.accentLight,
          foregroundColor: AppColors.accent,
          illustrationAsset: _pensive,
        ),
      'visibility' => const FacetVisual(
          backgroundColor: Color(0xFFE0F2FE),
          foregroundColor: Color(0xFF0284C7),
          illustrationAsset: _inspecting,
        ),
      _ => const FacetVisual(
          backgroundColor: AppColors.primaryLight,
          foregroundColor: AppColors.primary,
          illustrationAsset: _scrutinizing,
        ),
    };
  }
}

/// Visuels de l'en-tête ResultScreen selon le niveau de confiance.
class ResultHeroVisual {
  const ResultHeroVisual({
    required this.backgroundColor,
    required this.accentColor,
    required this.badgeLabel,
    required this.subtitle,
    required this.illustrationAsset,
  });

  final Color backgroundColor;
  final Color accentColor;
  final String badgeLabel;
  final String subtitle;
  final String illustrationAsset;

  static ResultHeroVisual forConfidence(
    AnalysisConfidence? confidence, {
    required BuildContext context,
  }) {
    final l10n = AppLocalizations.of(context)!;
    return switch (confidence) {
      AnalysisConfidence.high => ResultHeroVisual(
          backgroundColor: const Color(0xFFE8F8EF),
          accentColor: AppColors.success,
          badgeLabel: l10n.resultHighBadge,
          subtitle: l10n.resultHighSubtitle,
          illustrationAsset:
              'assets/illustrations/senior_calm_success_reassured_smiling_satisfied_v2.svg',
        ),
      AnalysisConfidence.error => ResultHeroVisual(
          backgroundColor: AppColors.errorLight,
          accentColor: AppColors.error,
          badgeLabel: l10n.resultErrorBadge,
          subtitle: l10n.resultErrorSubtitle,
          illustrationAsset:
              'assets/illustrations/senior_pensive_confused_question_mark_thought_bubble_v2.svg',
        ),
      _ => ResultHeroVisual(
          backgroundColor: AppColors.warningLight,
          accentColor: AppColors.warning,
          badgeLabel: l10n.resultUncertainBadge,
          subtitle: l10n.resultUncertainSubtitle,
          illustrationAsset:
              'assets/illustrations/screen_decrypt_analysis_result.png',
        ),
    };
  }
}
