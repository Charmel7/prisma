import 'package:flutter/material.dart';

import 'package:prisma/l10n/app_localizations.dart';
import 'package:provider/provider.dart';
import 'package:prisma/core/constants/app_colors.dart';
import 'package:prisma/core/constants/app_dimensions.dart';
import 'package:prisma/core/constants/facet_visuals.dart';
import 'package:prisma/core/tts/speakable_extensions.dart';
import 'package:prisma/data/models/analysis_result.dart';
import 'package:prisma/data/models/facet.dart';
import 'package:prisma/presentation/providers/analysis_provider.dart';
import 'package:prisma/presentation/widgets/design_system/facet_card.dart';
import 'package:prisma/presentation/widgets/design_system/illustrated_card_layout.dart';
import 'package:prisma/presentation/widgets/screen_specific/result_action_bar.dart';
import 'package:prisma/presentation/widgets/tts/tts_fab.dart';

class ResultScreen extends StatelessWidget {
  const ResultScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final provider = context.watch<AnalysisProvider>();
    final result = provider.result;
    final fallbackFacets = [
      Facet(
        icon: 'link',
        title: AppLocalizations.of(context)!.facetSourceTitle,
        description: AppLocalizations.of(context)!.facetSourceDescription,
      ),
      Facet(
        icon: 'image',
        title: AppLocalizations.of(context)!.facetImageTitle,
        description: AppLocalizations.of(context)!.facetImageDescription,
      ),
      Facet(
        icon: 'language',
        title: AppLocalizations.of(context)!.facetContextTitle,
        description: AppLocalizations.of(context)!.facetContextDescription,
      ),
      Facet(
        icon: 'visibility',
        title: AppLocalizations.of(context)!.resultObservedLabel,
        description: AppLocalizations.of(context)!.facetObservedDescription,
      ),
    ];

    final facets = result?.facets ?? fallbackFacets;
    final conclusion = result?.conclusion ??
        AppLocalizations.of(context)!.conclusionDefault;
    final confidence = result?.confidence ?? AnalysisConfidence.uncertain;
    final hero = ResultHeroVisual.forConfidence(confidence, context: context);

    // Résultat synthétique pour la lecture : conclusion → facettes dans l'ordre.
    final speechSegments = result?.toSpeechSegments() ?? [];

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Stack(
          children: [
            SingleChildScrollView(
              padding: AppDimensions.screenPadding,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // En-tête héro contextuel
                  Container(
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: hero.backgroundColor,
                      borderRadius:
                          BorderRadius.circular(AppDimensions.radiusMedium),
                      boxShadow: AppDimensions.elevationLow,
                    ),
                    clipBehavior: Clip.hardEdge,
                    child: IllustratedCardLayout(
                      height: 152,
                      illustrationAsset: hero.illustrationAsset,
                      blendBackgroundColor: hero.backgroundColor,
                      illustrationFraction: 0.4,
                      illustrationBleed: 12,
                      content: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: AppDimensions.space12,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: hero.accentColor.withOpacity(0.15),
                              borderRadius: BorderRadius.circular(
                                AppDimensions.radiusFull,
                              ),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(
                                  _badgeIcon(confidence),
                                  size: 14,
                                  color: hero.accentColor,
                                ),
                                const SizedBox(width: 4),
                                Text(
                                  hero.badgeLabel,
                                  style: theme.textTheme.labelMedium?.copyWith(
                                    color: hero.accentColor,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: AppDimensions.space8),
                          Text(
                            AppLocalizations.of(context)!.resultTitle,
                            style: theme.textTheme.titleLarge?.copyWith(
                              fontWeight: FontWeight.bold,
                              color: AppColors.textPrimary,
                            ),
                          ),
                          const SizedBox(height: AppDimensions.space4),
                          Text(
                            hero.subtitle,
                            style: theme.textTheme.bodyMedium?.copyWith(
                              color: AppColors.textSecondary,
                              height: 1.35,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: AppDimensions.space24),

                  // Compteur d'indices
                  Row(
                    children: [
                      Icon(
                        Icons.fact_check,
                        size: 20,
                        color: AppColors.primary,
                      ),
                      const SizedBox(width: AppDimensions.space8),
                      Text(
                        AppLocalizations.of(context)!
                            .indicesObserved(facets.length),
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppDimensions.space4),
                  Text(
                    AppLocalizations.of(context)!.lucideBreakdown,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: AppColors.textSecondary,
                    ),
                  ),
                  const SizedBox(height: AppDimensions.space16),

                  // Facettes
                  ...facets.asMap().entries.map((entry) {
                    final index = entry.key;
                    final facet = entry.value;
                    return FacetCard(
                      facet: facet,
                      isLast: index == facets.length - 1,
                    );
                  }),

                  const SizedBox(height: AppDimensions.space24),

                  // Conclusion
                  Container(
                    width: double.infinity,
                    padding: AppDimensions.cardPadding,
                    decoration: BoxDecoration(
                      color: AppColors.primary,
                      borderRadius:
                          BorderRadius.circular(AppDimensions.radiusMedium),
                      boxShadow: AppDimensions.elevationMedium,
                    ),
                    child: Column(
                      children: [
                        const Icon(
                          Icons.record_voice_over,
                          color: Colors.white,
                          size: 28,
                        ),
                        const SizedBox(height: AppDimensions.space12),
                        Text(
                          AppLocalizations.of(context)!.inSummary,
                          style: theme.textTheme.labelLarge?.copyWith(
                            color: Colors.white.withOpacity(0.85),
                            fontWeight: FontWeight.w600,
                            letterSpacing: 0.5,
                          ),
                        ),
                        const SizedBox(height: AppDimensions.space8),
                        Text(
                          conclusion,
                          style: theme.textTheme.titleLarge?.copyWith(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            height: 1.35,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: AppDimensions.space24),
                  const ResultActionBar(),
                ],
              ),
            ),

            // === FAB TTS mini (44dp) — écoute le résultat d'analyse ===
            if (speechSegments.isNotEmpty)
              Positioned(
                right: 20,
                bottom: 20,
                child: TtsFloatingActionButton(
                  segments: speechSegments,
                  isMini: true,
                ),
              ),
          ],
        ),
      ),
    );
  }

  IconData _badgeIcon(AnalysisConfidence confidence) {
    return switch (confidence) {
      AnalysisConfidence.high => Icons.verified,
      AnalysisConfidence.error => Icons.error_outline,
      _ => Icons.warning,
    };
  }
}