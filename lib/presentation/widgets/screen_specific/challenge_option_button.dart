import 'package:flutter/material.dart';
import 'package:prisma/core/constants/app_colors.dart';
import 'package:prisma/core/constants/app_dimensions.dart';
import 'package:prisma/presentation/widgets/design_system/prisma_card.dart';

enum ChallengeOptionState { normal, selected, correct, incorrect }

/// Bouton d'option de réponse pour la session de défi.
class ChallengeOptionButton extends StatelessWidget {
  const ChallengeOptionButton({
    super.key,
    required this.label,
    this.state = ChallengeOptionState.normal,
    this.onTap,
  });

  final String label;
  final ChallengeOptionState state;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    final (bgColor, borderColor, textColor) = switch (state) {
      ChallengeOptionState.normal => (
          AppColors.surface,
          AppColors.divider,
          AppColors.textPrimary
        ),
      ChallengeOptionState.selected => (
          AppColors.primaryLight,
          AppColors.primary,
          AppColors.primary
        ),
      ChallengeOptionState.correct => (
          AppColors.primaryLight,
          AppColors.success,
          AppColors.textPrimary
        ),
      ChallengeOptionState.incorrect => (
          const Color(0xFFFADBD8),
          AppColors.error,
          AppColors.textPrimary
        ),
    };

    return Padding(
      padding: const EdgeInsets.only(bottom: AppDimensions.space12),
      child: PrismaCard(
        padding: EdgeInsets.zero,
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppDimensions.radiusSmall),
        child: Container(
          width: double.infinity,
          constraints: const BoxConstraints(minHeight: AppDimensions.buttonHeight),
          padding: const EdgeInsets.symmetric(
            horizontal: AppDimensions.space16,
            vertical: AppDimensions.space16,
          ),
          decoration: BoxDecoration(
            color: bgColor,
            borderRadius: BorderRadius.circular(AppDimensions.radiusSmall),
            border: Border.all(
              color: borderColor,
              width: state == ChallengeOptionState.normal ? 1.0 : 2.0,
            ),
          ),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  label,
                  style: theme.textTheme.bodyLarge?.copyWith(
                    color: textColor,
                    fontWeight: state == ChallengeOptionState.selected
                        ? FontWeight.bold
                        : FontWeight.normal,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
