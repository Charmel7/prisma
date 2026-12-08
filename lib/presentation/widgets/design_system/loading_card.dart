import 'package:flutter/material.dart';
import 'package:prisma/core/constants/app_colors.dart';
import 'package:prisma/core/constants/app_dimensions.dart';
import 'package:prisma/presentation/widgets/screen_specific/lucide_analysis_loader.dart';
import 'package:prisma/presentation/providers/analysis_provider.dart';
import 'package:prisma/l10n/app_localizations.dart';

/// Affichage narratif pendant l'analyse simulée.
class LoadingCard extends StatelessWidget {
  const LoadingCard({
    super.key,
    required this.steps,
    required this.currentStep,
    this.reassuringMessage,
    this.complete = false,
  });

  final List<AnalysisStep> steps;
  final int currentStep;
  final String? reassuringMessage;
  final bool complete;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final progress = steps.isNotEmpty ? (currentStep + 1) / steps.length : 0.0;
    final currentText = steps.isNotEmpty && currentStep < steps.length
      ? _localizedStepLabel(context, steps[currentStep])
      : '';

    return ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 380),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          LucideAnalysisLoader(
            currentStep: currentStep,
            totalSteps: steps.length,
            complete: complete,
            size: 212,
          ),
          const SizedBox(height: AppDimensions.space32),
          AnimatedSwitcher(
            duration: const Duration(milliseconds: 300),
            child: Text(
              currentText,
              key: ValueKey<int>(currentStep),
              style: theme.textTheme.bodyLarge?.copyWith(
                color: AppColors.textSecondary,
                height: 1.5,
              ),
              textAlign: TextAlign.center,
            ),
          ),
          if (reassuringMessage != null) ...[
            const SizedBox(height: AppDimensions.space16),
            Text(
              reassuringMessage!,
              style: theme.textTheme.bodyMedium,
              textAlign: TextAlign.center,
            ),
          ],
        ],
      ),
    );
  }

  String _localizedStepLabel(BuildContext context, AnalysisStep step) {
    final loc = AppLocalizations.of(context)!;
    switch (step) {
      case AnalysisStep.step1:
        return loc.analysisStep1;
      case AnalysisStep.step2:
        return loc.analysisStep2;
      case AnalysisStep.step3:
        return loc.analysisStep3;
      case AnalysisStep.step4:
        return loc.analysisStep4;
    }
  }
}
