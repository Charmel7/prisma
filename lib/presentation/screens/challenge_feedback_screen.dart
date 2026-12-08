import 'package:flutter/material.dart';

import 'package:provider/provider.dart';
import 'package:prisma/l10n/app_localizations.dart';
import 'package:prisma/config/routes.dart';
import 'package:prisma/core/constants/app_colors.dart';
import 'package:prisma/core/constants/app_dimensions.dart';
import 'package:prisma/core/tts/speakable_extensions.dart';
import 'package:prisma/presentation/providers/challenge_provider.dart';
import 'package:prisma/presentation/widgets/design_system/illustration_container.dart';
import 'package:prisma/presentation/widgets/design_system/prisma_button.dart';
import 'package:prisma/presentation/widgets/design_system/safe_fab_positioner.dart';
import 'package:prisma/presentation/widgets/tts/tts_fab.dart';

class ChallengeFeedbackScreen extends StatelessWidget {
  const ChallengeFeedbackScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final provider = context.watch<ChallengeProvider>();
    final challenge = provider.currentChallenge;

    if (challenge == null) {
      return const SizedBox.shrink();
    }

    final isCorrect = provider.selectedOptionId == challenge.correctOptionId;
    final isLast = provider.isLastChallenge;

    // Segments TTS après réponse : question → options → explication
    // (l'explication n'est jamais lue avant que l'utilisateur ait répondu).
    final speechSegments = challenge.toFeedbackSpeechSegments();

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Stack(
          children: [
            SingleChildScrollView(
              padding: AppDimensions.screenPadding,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: AppDimensions.space16),

                  // En-tête avec illustration expressive SVG
                  Center(
                    child: Container(
                      height: 180,
                      margin: const EdgeInsets.only(bottom: AppDimensions.space20),
                      child: IllustrationContainer(
                        assetPath: isCorrect
                            ? 'assets/illustrations/senior_calm_success_reassured_smiling_satisfied_v1.svg'
                            : 'assets/illustrations/senior_pensive_confused_question_mark_thought_bubble_v1.svg',
                        fit: BoxFit.contain,
                        blendBackgroundColor: AppColors.background,
                      ),
                    ),
                  ),

                  // Pastille statut
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: AppDimensions.space12,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: isCorrect
                              ? AppColors.primaryLight
                              : AppColors.errorLight,
                          borderRadius: BorderRadius.circular(
                            AppDimensions.radiusFull,
                          ),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              isCorrect ? Icons.check_circle : Icons.error,
                              size: 16,
                              color:
                                  isCorrect ? AppColors.primary : AppColors.error,
                            ),
                            const SizedBox(width: AppDimensions.space4),
                            Text(
                              isCorrect
                                ? AppLocalizations.of(context)!.challengeCorrectLabel
                                : AppLocalizations.of(context)!.challengeObserveLabel,
                              style: theme.textTheme.labelMedium?.copyWith(
                                color:
                                    isCorrect ? AppColors.primary : AppColors.error,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppDimensions.space12),

                  // Titre
                  Text(
                    isCorrect
                        ? AppLocalizations.of(context)!.challengeCorrectTitle
                        : AppLocalizations.of(context)!.challengeReviewTitle,
                    style: theme.textTheme.headlineLarge,
                  ),
                  const SizedBox(height: AppDimensions.space16),

                  // Explication dans une carte propre
                  Container(
                    padding: const EdgeInsets.all(AppDimensions.space20),
                    decoration: BoxDecoration(
                      color: AppColors.surface,
                      borderRadius:
                          BorderRadius.circular(AppDimensions.radiusMedium),
                      boxShadow: AppDimensions.elevationLow,
                    ),
                    child: Text(
                      challenge.explanation,
                      style: theme.textTheme.bodyLarge?.copyWith(
                        height: 1.65,
                        color: AppColors.textPrimary,
                      ),
                    ),
                  ),
                  const SizedBox(height: AppDimensions.space20),

                  // Lien facultatif "En savoir plus"
                  if (challenge.articleId != null) ...[
                    PrismaButton(
                      label: AppLocalizations.of(context)!.challengeLearnMoreResources,
                      variant: PrismaButtonVariant.tertiary,
                      isFullWidth: false,
                      onPressed: () {
                        Navigator.of(context).pushNamed(Routes.resources);
                      },
                    ),
                    const SizedBox(height: AppDimensions.space20),
                  ],

                   const SizedBox(height: AppDimensions.space24),

                   // Bouton Continuer / Terminer
                   PrismaButton(
                     label: isLast
                         ? AppLocalizations.of(context)!.challengeFinishTraining
                         : AppLocalizations.of(context)!.challengeContinue,
                     onPressed: () {
                       if (isLast) {
                         Navigator.of(context)
                             .pushReplacementNamed(Routes.sessionEnd);
                       } else {
                         provider.nextChallenge();
                         Navigator.of(context).pop();
                       }
                     },
                   ),
                   const SizedBox(height: AppDimensions.space16),

                   // === FAB TTS mini — aligné à droite avant le bouton continuer ===
                   if (speechSegments.isNotEmpty)
                     Row(
                       mainAxisAlignment: MainAxisAlignment.end,
                       children: [
                         SafeFabPositioner(
                           hasBottomCTA: true,
                           fab: TtsFloatingActionButton(
                             segments: speechSegments,
                             isMini: true,
                           ),
                         ),
                       ],
                     ),
                ],
              ),
            ),

          ],
        ),
      ),
    );
  }
}