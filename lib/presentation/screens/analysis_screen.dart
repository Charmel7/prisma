import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:prisma/l10n/app_localizations.dart';
import 'package:prisma/config/routes.dart';
import 'package:prisma/core/constants/app_colors.dart';
import 'package:prisma/core/constants/app_dimensions.dart';
import 'package:prisma/presentation/providers/analysis_provider.dart';
import 'package:prisma/presentation/widgets/design_system/error_state.dart';
import 'package:prisma/presentation/widgets/design_system/loading_card.dart';

class AnalysisScreen extends StatefulWidget {
  const AnalysisScreen({super.key});

  @override
  State<AnalysisScreen> createState() => _AnalysisScreenState();
}

class _AnalysisScreenState extends State<AnalysisScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final provider = context.read<AnalysisProvider>();
      if (provider.state == AnalysisState.idle) {
        provider.startAnalysis(AppLocalizations.of(context)!.analysisContent);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<AnalysisProvider>();

    if (provider.state == AnalysisState.completed) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) {
          Navigator.of(context).pushReplacementNamed(Routes.result);
        }
      });
    }

    return PopScope(
      canPop: false, // Désactive le retour pendant l'analyse
      child: Scaffold(
        backgroundColor: AppColors.background,
        appBar: AppBar(
          elevation: 0,
          backgroundColor: Colors.transparent,
          actions: [
            // Settings temporarily hidden — do not display the settings icon.
          ],
        ),
        body: Center(
          child: Padding(
            padding: AppDimensions.screenPadding,
            child: provider.state == AnalysisState.error
                ? ErrorState(
                    onRetry: () {
                      Navigator.of(context).pop();
                    },
                  )
                : LoadingCard(
                    steps: provider.steps,
                    currentStep: provider.currentStep,
                    complete: provider.state == AnalysisState.completed,
                  ),
          ),
        ),
      ),
    );
  }
}
