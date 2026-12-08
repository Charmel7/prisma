import 'package:flutter/material.dart';

import 'package:prisma/core/constants/app_colors.dart';
import 'package:prisma/core/constants/app_dimensions.dart';
import 'package:prisma/data/models/tip.dart';
import 'package:prisma/l10n/app_localizations.dart';
import 'package:prisma/presentation/widgets/design_system/illustration_container.dart';

/// Carte pédagogique « Le saviez-vous ? » avec hauteur dynamique.
///
/// La carte ne tronque jamais le texte du tip : elle grandit verticalement
/// pour afficher tout le contenu.
class TipCard extends StatelessWidget {
  const TipCard({
    super.key,
    required this.tip,
    this.onLearnMore,
  });

  final Tip tip;
  final VoidCallback? onLearnMore;

  static const double _illustrationSize = 150;
  static const double _contentRightInset = 138;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Material(
      color: Colors.transparent,
      borderRadius: BorderRadius.circular(AppDimensions.radiusMedium),
      child: InkWell(
        onTap: onLearnMore,
        borderRadius: BorderRadius.circular(AppDimensions.radiusMedium),
        splashColor: Colors.white.withOpacity(0.12),
        child: Ink(
          decoration: BoxDecoration(
            color: AppColors.secondary,
            borderRadius: BorderRadius.circular(AppDimensions.radiusMedium),
            boxShadow: AppDimensions.elevationMedium,
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(AppDimensions.radiusMedium),
            child: Stack(
              children: [
                Positioned(
                  right: -10,
                  top: -6,
                  child: IgnorePointer(
                    child: IllustrationContainer(
                      assetPath:
                          'assets/illustrations/senior_pensive_confused_question_mark_thought_bubble_v2.svg',
                      height: _illustrationSize,
                      width: _illustrationSize,
                      fit: BoxFit.contain,
                      alignment: Alignment.topRight,
                      blendBackgroundColor: AppColors.secondary,
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(
                    AppDimensions.space16,
                    AppDimensions.space16,
                    _contentRightInset,
                    AppDimensions.space16,
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: AppDimensions.space12,
                          vertical: 5,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.25),
                          borderRadius: BorderRadius.circular(
                            AppDimensions.radiusFull,
                          ),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(
                              Icons.lightbulb,
                              size: 15,
                              color: AppColors.onSecondary,
                              fill: 1,
                            ),
                            const SizedBox(width: AppDimensions.space4),
                            Text(
                              AppLocalizations.of(context)!.tipLabel,
                              style: theme.textTheme.labelMedium?.copyWith(
                                color: AppColors.onSecondary,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: AppDimensions.space12),
                      Text(
                        tip.text ?? AppLocalizations.of(context)!.tipFallback,
                        style: theme.textTheme.bodyLarge?.copyWith(
                          fontSize:
                              (theme.textTheme.bodyLarge?.fontSize ?? 16) - 2,
                          height: 1.28,
                          color: AppColors.onSecondary,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      if (tip.articleId != null || onLearnMore != null) ...[
                        const SizedBox(height: AppDimensions.space12),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: AppDimensions.space12,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.surface,
                            borderRadius: BorderRadius.circular(
                              AppDimensions.radiusFull,
                            ),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                AppLocalizations.of(context)!.tipLearnMore,
                                style: theme.textTheme.labelMedium?.copyWith(
                                  color: AppColors.primary,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(width: 4),
                              const Icon(
                                Icons.arrow_forward,
                                size: 15,
                                color: AppColors.primary,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
