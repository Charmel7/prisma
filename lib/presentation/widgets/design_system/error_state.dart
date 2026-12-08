import 'package:flutter/material.dart';

import 'package:prisma/core/constants/app_colors.dart';
import 'package:prisma/core/constants/app_dimensions.dart';
import 'package:prisma/l10n/app_localizations.dart';
import 'package:prisma/presentation/widgets/design_system/prisma_button.dart';

/// Affichage d'une erreur de manière non anxiogène et bienveillante.
class ErrorState extends StatelessWidget {
  const ErrorState({
    super.key,
    this.title,
    this.message,
    this.retryLabel,
    this.onRetry,
  });

  final String? title;
  final String? message;
  final String? retryLabel;
  final VoidCallback? onRetry;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Center(
      child: Padding(
        padding: AppDimensions.screenPadding,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.warning,
              size: 48,
              color: AppColors.warning,
            ),
            const SizedBox(height: AppDimensions.space16),
            Text(
              title ?? AppLocalizations.of(context)!.errorTitle,
              style: theme.textTheme.titleLarge,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: AppDimensions.space8),
            Text(
              message ?? AppLocalizations.of(context)!.errorMessage,
              style: theme.textTheme.bodyMedium,
              textAlign: TextAlign.center,
            ),
            if (onRetry != null) ...[
              const SizedBox(height: AppDimensions.space24),
              PrismaButton(
                label: retryLabel ?? AppLocalizations.of(context)!.errorRetry,
                variant: PrismaButtonVariant.secondary,
                isFullWidth: false,
                onPressed: onRetry,
              ),
            ],
          ],
        ),
      ),
    );
  }
}
