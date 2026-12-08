import 'package:flutter/material.dart';

import 'package:prisma/core/constants/app_colors.dart';
import 'package:prisma/core/constants/app_dimensions.dart';
import 'package:prisma/l10n/app_localizations.dart';
import 'package:prisma/data/models/article.dart';
import 'package:prisma/presentation/widgets/design_system/illustrated_card_layout.dart';

/// Palette de couleurs vives pour les cartes ressources.
const List<Color> _cardVibrantColors = [
  AppColors.primary,
  AppColors.secondary,
  AppColors.accent,
  Color(0xFF0284C7),
];

/// Carte représentant une ressource / article MIL pleinement colorée avec illustration à droite.
class ArticleCard extends StatelessWidget {
  const ArticleCard({
    super.key,
    required this.article,
    this.onTap,
    this.colorIndex = 0,
  });

  final Article article;
  final VoidCallback? onTap;
  final int colorIndex;

  static const double _cardHeight = 196;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cardColor = _cardVibrantColors[colorIndex % _cardVibrantColors.length];
    final textColor = _textColorFor(cardColor);

    return Material(
      color: Colors.transparent,
      borderRadius: BorderRadius.circular(AppDimensions.radiusMedium),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppDimensions.radiusMedium),
        splashColor: Colors.white.withOpacity(0.15),
        highlightColor: Colors.white.withOpacity(0.08),
        child: Ink(
          decoration: BoxDecoration(
            color: cardColor,
            borderRadius: BorderRadius.circular(AppDimensions.radiusMedium),
            boxShadow: AppDimensions.elevationMedium,
          ),
          child: IllustratedCardLayout(
            height: _cardHeight,
            illustrationAsset: article.resolvedIllustrationAsset,
            blendBackgroundColor: cardColor,
            illustrationFraction: 0.46,
            illustrationBleed: 18,
            content: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppDimensions.space12,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.22),
                    borderRadius: BorderRadius.circular(
                      AppDimensions.radiusFull,
                    ),
                  ),
                  child: Text(
                    AppLocalizations.of(context)!.resourceLabel,
                    style: theme.textTheme.labelMedium?.copyWith(
                      color: textColor,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 0.5,
                    ),
                  ),
                ),
                const SizedBox(height: AppDimensions.space8),
                Text(
                  article.title,
                  style: theme.textTheme.titleMedium?.copyWith(
                    color: textColor,
                    fontWeight: FontWeight.bold,
                    height: 1.25,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: AppDimensions.space4),
                Text(
                  article.summary,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: textColor.withOpacity(0.9),
                    height: 1.35,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: AppDimensions.space8),
                Row(
                  children: [
                    Icon(Icons.schedule, size: 14, color: textColor),
                    const SizedBox(width: AppDimensions.space4),
                    Text(
                      article.readingTime,
                      style: theme.textTheme.labelMedium?.copyWith(
                        color: textColor,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(width: AppDimensions.space8),
                    Icon(Icons.arrow_forward, size: 15, color: textColor),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Color _textColorFor(Color cardColor) {
    return cardColor == AppColors.secondary
        ? AppColors.onSecondary
        : Colors.white;
  }
}
