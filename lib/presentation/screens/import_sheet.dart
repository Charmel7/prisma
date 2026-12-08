import 'package:flutter/material.dart';

import 'package:provider/provider.dart';
import 'package:prisma/config/routes.dart';
import 'package:prisma/core/constants/app_colors.dart';
import 'package:prisma/core/constants/app_dimensions.dart';
 
import 'package:prisma/l10n/app_localizations.dart';
import 'package:prisma/presentation/providers/analysis_provider.dart';
import 'package:prisma/presentation/widgets/design_system/prisma_button.dart';
import 'package:prisma/presentation/widgets/design_system/prisma_input.dart';
import 'package:prisma/presentation/widgets/design_system/prisma_snackbar.dart';
import 'package:prisma/presentation/widgets/design_system/section_header.dart';

class ImportSheet extends StatefulWidget {
  const ImportSheet({super.key});

  @override
  State<ImportSheet> createState() => _ImportSheetState();
}

class _ImportSheetState extends State<ImportSheet> {
  final TextEditingController _controller = TextEditingController();
  bool _hasText = false;

  @override
  void initState() {
    super.initState();
    _controller.addListener(() {
      setState(() {
        _hasText = _controller.text.isNotEmpty;
      });
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final bottomPadding = MediaQuery.of(context).viewInsets.bottom;

    return AnimatedPadding(
      duration: const Duration(milliseconds: 180),
      curve: Curves.easeOut,
      padding: EdgeInsets.only(bottom: bottomPadding),
      child: Container(
        decoration: const BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.vertical(
            top: Radius.circular(AppDimensions.radiusLarge),
          ),
        ),
        padding: const EdgeInsets.fromLTRB(
          AppDimensions.space20,
          AppDimensions.space16,
          AppDimensions.space20,
          AppDimensions.space20,
        ),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  width: 36,
                  height: 4,
                  decoration: BoxDecoration(
                    color: AppColors.textTertiary,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
              const SizedBox(height: AppDimensions.space16),
              SectionHeader(
                title: AppLocalizations.of(context)!.importTitle,
                actionLabel: AppLocalizations.of(context)!.resultClose,
                onAction: () => Navigator.of(context).pop(),
              ),
              const SizedBox(height: AppDimensions.space8),
              Text(
                AppLocalizations.of(context)!.importHint,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: AppColors.textSecondary,
                  height: 1.45,
                ),
              ),
              const SizedBox(height: AppDimensions.space20),
              PrismaInput(controller: _controller),
              const SizedBox(height: AppDimensions.space12),
              PrismaButton(
                label: AppLocalizations.of(context)!.importImageButton,
                variant: PrismaButtonVariant.secondary,
                icon: Icons.image,
                onPressed: () {
                  _controller.text = 'https://example.org/photo-analyse-modele.png';
                  PrismaSnackbar.show(
                    context,
                    message: AppLocalizations.of(context)!.importImageSelected,
                  );
                },
              ),
              const SizedBox(height: AppDimensions.space20),
              PrismaButton(
                label: AppLocalizations.of(context)!.analyzeButton,
                onPressed: _hasText
                    ? () {
                        final content = _controller.text;
                        Navigator.of(context).pop();
                        context.read<AnalysisProvider>().startAnalysis(content);
                        Navigator.of(context).pushNamed(Routes.analysis);
                      }
                    : null,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
