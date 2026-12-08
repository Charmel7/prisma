import 'package:flutter/material.dart';

import 'package:prisma/config/routes.dart';
import 'package:prisma/core/constants/app_dimensions.dart';
 
import 'package:prisma/l10n/app_localizations.dart';
import 'package:prisma/presentation/widgets/design_system/prisma_button.dart';
import 'package:prisma/presentation/widgets/design_system/prisma_snackbar.dart';

/// Barre d'actions verticales affichée au bas de ResultScreen.
class ResultActionBar extends StatelessWidget {
  const ResultActionBar({
    super.key,
    this.onShare,
    this.onLearnMore,
    this.onTrySimilar,
    this.onClose,
  });

  final VoidCallback? onShare;
  final VoidCallback? onLearnMore;
  final VoidCallback? onTrySimilar;
  final VoidCallback? onClose;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        PrismaButton(
          label: AppLocalizations.of(context)!.resultShare,
          icon: Icons.share,
          onPressed: onShare ??
              () {
                PrismaSnackbar.show(
                  context,
                  message: AppLocalizations.of(context)!.shareLinkCopied,
                );
              },
        ),
        const SizedBox(height: AppDimensions.space12),
        PrismaButton(
          label: AppLocalizations.of(context)!.resultLearnMore,
          variant: PrismaButtonVariant.secondary,
          onPressed: onLearnMore ??
              () {
                Navigator.of(context).pushNamed(Routes.resources);
              },
        ),
        const SizedBox(height: AppDimensions.space12),
        PrismaButton(
          label: AppLocalizations.of(context)!.resultTrySimilar,
          variant: PrismaButtonVariant.tertiary,
          onPressed: onTrySimilar ??
              () {
                Navigator.of(context).pushNamed(Routes.play);
              },
        ),
        const SizedBox(height: AppDimensions.space12),
        PrismaButton(
          label: AppLocalizations.of(context)!.resultClose,
          variant: PrismaButtonVariant.tertiary,
          onPressed: onClose ??
              () {
                Navigator.of(context).pushNamedAndRemoveUntil(
                  Routes.home,
                  (route) => false,
                );
              },
        ),
      ],
    );
  }
}
