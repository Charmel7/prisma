import 'package:flutter/material.dart';

import 'package:prisma/l10n/app_localizations.dart';
import 'package:provider/provider.dart';
import 'package:prisma/config/routes.dart';
import 'package:prisma/core/constants/app_colors.dart';
import 'package:prisma/core/constants/app_dimensions.dart';
import 'package:prisma/presentation/providers/challenge_provider.dart';
import 'package:prisma/presentation/widgets/design_system/illustration_container.dart';
import 'package:prisma/presentation/widgets/design_system/prisma_button.dart';

class SessionEndScreen extends StatelessWidget {
  const SessionEndScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final provider = context.watch<ChallengeProvider>();
    final skills = provider.practicedSkills;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: AppDimensions.screenPadding,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: AppDimensions.space24),

              // Hero illustration SVG de célébration
              const SizedBox(
                height: 200,
                child: IllustrationContainer(
                  assetPath:
                      'assets/illustrations/senior_calm_success_reassured_smiling_satisfied_v2.svg',
                  fit: BoxFit.contain,
                  blendBackgroundColor: AppColors.background,
                ),
              ),
              const SizedBox(height: AppDimensions.space20),

              Text(
                AppLocalizations.of(context)!.sessionCompletedTitle,
                style: theme.textTheme.headlineLarge,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: AppDimensions.space8),
              Text(
                AppLocalizations.of(context)!.sessionSkillsIntro,
                style: theme.textTheme.bodyMedium?.copyWith(
                  height: 1.5,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: AppDimensions.space24),

              // Liste des compétences validées
              if (skills.isEmpty) ...[
                Container(
                  padding: const EdgeInsets.all(AppDimensions.space16),
                  decoration: BoxDecoration(
                    color: AppColors.surface,
                    borderRadius:
                        BorderRadius.circular(AppDimensions.radiusMedium),
                    boxShadow: AppDimensions.elevationLow,
                  ),
                  child: Row(
                    children: [
                      const Icon(
                        Icons.check_circle,
                        color: AppColors.primary,
                        size: 24,
                      ),
                      const SizedBox(width: AppDimensions.space12),
                      Expanded(
                        child: Text(
                          AppLocalizations.of(context)!.verificationAndCriticalThinking,
                          style: theme.textTheme.titleMedium,
                        ),
                      ),
                    ],
                  ),
                ),
              ] else ...[
                ...skills.map(
                  (skill) => Padding(
                    padding: const EdgeInsets.only(
                      bottom: AppDimensions.space12,
                    ),
                    child: Container(
                      padding: const EdgeInsets.all(AppDimensions.space16),
                      decoration: BoxDecoration(
                        color: AppColors.surface,
                        borderRadius: BorderRadius.circular(
                          AppDimensions.radiusMedium,
                        ),
                        boxShadow: AppDimensions.elevationLow,
                      ),
                      child: Row(
                        children: [
                          const Icon(
                            Icons.check_circle,
                            color: AppColors.primary,
                            size: 24,
                          ),
                          const SizedBox(width: AppDimensions.space12),
                          Expanded(
                            child: Text(
                              skill,
                              style: theme.textTheme.titleMedium,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],

              const SizedBox(height: AppDimensions.space32),

              PrismaButton(
                label: AppLocalizations.of(context)!.backToChallenges,
                onPressed: () {
                  Navigator.of(context).pushNamedAndRemoveUntil(
                    Routes.play,
                    (route) => route.settings.name == Routes.home,
                  );
                },
              ),
              const SizedBox(height: AppDimensions.space24),
            ],
          ),
        ),
      ),
    );
  }
}
