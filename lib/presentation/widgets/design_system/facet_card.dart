import 'package:flutter/material.dart';
import 'package:prisma/core/constants/app_colors.dart';
import 'package:prisma/core/constants/app_dimensions.dart';
import 'package:prisma/core/constants/facet_visuals.dart';
import 'package:prisma/data/models/facet.dart';

import 'illustration_container.dart';

/// Carte affichant une facette d'analyse avec fond teinté et illustration.
class FacetCard extends StatelessWidget {
  const FacetCard({
    super.key,
    required this.facet,
    this.isLast = false,
  });

  final Facet facet;
  final bool isLast;

  static const double _cardHeight = 132;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final visual = FacetVisuals.forIcon(facet.icon);

    return Padding(
      padding: EdgeInsets.only(
        bottom: isLast ? 0 : AppDimensions.space12,
      ),
      child: Container(
        height: _cardHeight,
        decoration: BoxDecoration(
          color: visual.backgroundColor,
          borderRadius: BorderRadius.circular(AppDimensions.radiusMedium),
          boxShadow: AppDimensions.elevationLow,
        ),
        clipBehavior: Clip.hardEdge,
        child: Row(
          children: [
            SizedBox(
              width: 108,
              child: IllustrationContainer(
                assetPath: visual.illustrationAsset,
                height: _cardHeight,
                width: 108,
                fit: BoxFit.contain,
                blendBackgroundColor: visual.backgroundColor,
              ),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  vertical: AppDimensions.space16,
                  horizontal: AppDimensions.space16,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      facet.title,
                      style: theme.textTheme.titleMedium?.copyWith(
                        color: visual.foregroundColor,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: AppDimensions.space8),
                    Text(
                      facet.description,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: AppColors.textPrimary,
                        height: 1.4,
                      ),
                      maxLines: 3,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
