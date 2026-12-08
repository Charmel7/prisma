import 'package:flutter/material.dart';

import 'package:prisma/core/constants/app_colors.dart';
import 'package:prisma/core/constants/app_dimensions.dart';

/// Widget de rendu structuré pour le corps des articles MIL LUCIDE.
/// Transforme le texte brut en sections typographiques riches, cartes de conseils et takeaways.
class ArticleBodyParser extends StatelessWidget {
  const ArticleBodyParser({
    super.key,
    required this.bodyText,
  });

  final String bodyText;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final blocks = bodyText.split('\n\n').where((b) => b.trim().isNotEmpty).toList();

    if (blocks.isEmpty) {
      return const SizedBox.shrink();
    }

    final List<Widget> widgets = [];

    for (int i = 0; i < blocks.length; i++) {
      final block = blocks[i].trim();

      // 1. Premier paragraphe = Intro chapeau
      if (i == 0) {
        widgets.add(
          Container(
            padding: const EdgeInsets.all(AppDimensions.space16),
            decoration: BoxDecoration(
              color: AppColors.primaryLight,
              borderRadius: BorderRadius.circular(AppDimensions.radiusMedium),
              border: Border.all(color: AppColors.primary.withOpacity(0.2)),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Icon(
                  Icons.auto_awesome,
                  color: AppColors.primary,
                  size: 22,
                ),
                const SizedBox(width: AppDimensions.space12),
                Expanded(
                  child: Text(
                    block,
                    style: theme.textTheme.bodyLarge?.copyWith(
                      fontWeight: FontWeight.w500,
                      height: 1.6,
                      color: AppColors.textPrimary,
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
        widgets.add(const SizedBox(height: AppDimensions.space24));
        continue;
      }

      // 2. Détection des titres de sections (lignes courtes ou questions)
      final isHeader = _isSectionHeader(block);

      if (isHeader) {
        final isActionSection = _isActionHeader(block);

        // Si le bloc suivant existe, c'est le contenu de la section
        final nextBlock = (i + 1 < blocks.length && !_isSectionHeader(blocks[i + 1]))
            ? blocks[i + 1].trim()
            : null;

        if (isActionSection && nextBlock != null) {
          // Encadré d'action / de conclusion ("Que faire ?", "Comment se protéger ?", etc.)
          widgets.add(
            _buildActionCalloutCard(context, title: block, content: nextBlock),
          );
          widgets.add(const SizedBox(height: AppDimensions.space24));
          i++; // On consomme le bloc suivant
        } else {
          // Titre de section standard
          widgets.add(
            Padding(
              padding: const EdgeInsets.only(
                top: AppDimensions.space8,
                bottom: AppDimensions.space8,
              ),
              child: Row(
                children: [
                  Container(
                    width: 4,
                    height: 20,
                    decoration: BoxDecoration(
                      color: AppColors.secondary,
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                  const SizedBox(width: AppDimensions.space8),
                  Expanded(
                    child: Text(
                      block,
                      style: theme.textTheme.titleLarge?.copyWith(
                        color: AppColors.textPrimary,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        }
      } else if (_isEnumerationItem(block)) {
        // Élément de liste : puce au lieu de paragraphe
        widgets.add(
          Padding(
            padding: const EdgeInsets.only(
              left: AppDimensions.space16,
              top: AppDimensions.space4,
              bottom: AppDimensions.space4,
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  margin: const EdgeInsets.only(top: 8),
                  width: 6,
                  height: 6,
                  decoration: const BoxDecoration(
                    color: AppColors.primary,
                    shape: BoxShape.circle,
                  ),
                ),
                const SizedBox(width: AppDimensions.space12),
                Expanded(
                  child: Text(
                    block,
                    style: theme.textTheme.bodyLarge?.copyWith(
                      height: 1.75,
                      color: AppColors.textPrimary.withOpacity(0.85),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
        widgets.add(const SizedBox(height: AppDimensions.space12));
      } else {
        // Paragraphe courant
        widgets.add(
          Text(
            block,
            style: theme.textTheme.bodyLarge?.copyWith(
              height: 1.75,
              color: AppColors.textPrimary.withOpacity(0.85),
            ),
          ),
        );
        widgets.add(const SizedBox(height: AppDimensions.space16));
      }
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: widgets,
    );
  }

  bool _isEnumerationItem(String text) {
    final lower = text.toLowerCase();
    return lower.startsWith('le premier') ||
        lower.startsWith('le deuxième') ||
        lower.startsWith('1.') ||
        lower.startsWith('2.') ||
        lower.startsWith('•') ||
        lower.startsWith('-');
  }

  bool _isSectionHeader(String text) {
    if (text.length < 60 && !text.endsWith('.')) {
      return true;
    }
    if (text.endsWith('?') && text.length < 50) {
      return true;
    }
    return false;
  }

  bool _isActionHeader(String title) {
    final lower = title.toLowerCase();
    return lower.contains('que faire') ||
        lower.contains('se protéger') ||
        lower.contains('comment réagir') ||
        lower.contains('outils disponibles') ||
        lower.contains('règle') ||
        lower.contains('fact-checking');
  }

  Widget _buildActionCalloutCard(
    BuildContext context, {
    required String title,
    required String content,
  }) {
    final theme = Theme.of(context);

    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppDimensions.radiusMedium),
        border: Border.all(color: AppColors.secondary.withOpacity(0.3)),
        boxShadow: AppDimensions.elevationLow,
      ),
      child: IntrinsicHeight(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(
              width: 6,
              color: AppColors.secondary,
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(AppDimensions.space20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        const Icon(
                          Icons.verified_user,
                          color: AppColors.secondary,
                          size: 20,
                        ),
                        const SizedBox(width: AppDimensions.space8),
                        Text(
                          title,
                          style: theme.textTheme.titleMedium?.copyWith(
                            color: AppColors.secondary,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: AppDimensions.space12),
                    Text(
                      content,
                      style: theme.textTheme.bodyLarge?.copyWith(
                        height: 1.6,
                        color: AppColors.textPrimary,
                      ),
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
