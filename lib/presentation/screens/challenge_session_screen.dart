import 'package:flutter/material.dart';

import 'package:prisma/l10n/app_localizations.dart';
import 'package:provider/provider.dart';
import 'package:prisma/config/routes.dart';
import 'package:prisma/core/constants/app_colors.dart';
import 'package:prisma/core/constants/app_dimensions.dart';
import 'package:prisma/core/tts/speakable_extensions.dart';
import 'package:prisma/presentation/providers/challenge_provider.dart';
import 'package:prisma/presentation/widgets/design_system/illustration_container.dart';
import 'package:prisma/presentation/widgets/screen_specific/challenge_option_button.dart';
import 'package:prisma/presentation/widgets/tts/tts_fab.dart';

class ChallengeSessionScreen extends StatelessWidget {
  const ChallengeSessionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final provider = context.watch<ChallengeProvider>();

    if (provider.isLoading) {
      return const Scaffold(
        backgroundColor: AppColors.background,
        body: Center(
          child: CircularProgressIndicator(color: AppColors.primary),
        ),
      );
    }

    final challenge = provider.currentChallenge;
    final session = provider.session;

    if (challenge == null || session == null) {
      return Scaffold(
        backgroundColor: AppColors.background,
        body: SafeArea(
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  AppLocalizations.of(context)!.challengeUnavailable,
                  style: theme.textTheme.titleLarge,
                ),
                const SizedBox(height: AppDimensions.space16),
                ElevatedButton(
                  onPressed: () => Navigator.of(context).pop(),
                  child: Text(AppLocalizations.of(context)!.backLabel),
                ),
              ],
            ),
          ),
        ),
      );
    }

    final total = session.length;
    final currentNumber = provider.currentIndex + 1;
    final progress = currentNumber / total;

    // Segments TTS : question → options (a, b, c) dans l'ordre.
    final speechSegments = challenge.toSpeechSegments();

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Stack(
          children: [
            Column(
              children: [
                // Top Bar + Progression
                Padding(
                  padding: const EdgeInsets.only(
                    top: AppDimensions.space8,
                    bottom: AppDimensions.space8,
                  ),
                  child: Row(
                    children: [
                      const SizedBox(width: AppDimensions.space4),
                      IconButton(
                        icon: const Icon(Icons.arrow_back),
                        onPressed: () => Navigator.of(context).pop(),
                      ),
                      Expanded(
                        child: Padding(
                          padding: const EdgeInsets.only(
                            left: AppDimensions.space8,
                            right: AppDimensions.space20,
                          ),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(4),
                            child: LinearProgressIndicator(
                              value: progress,
                              minHeight: 6,
                              backgroundColor: AppColors.divider,
                              valueColor: const AlwaysStoppedAnimation<Color>(
                                AppColors.accent,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                Expanded(
                  child: SingleChildScrollView(
                    padding: AppDimensions.screenPadding,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Tag de l'indice
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: AppDimensions.space12,
                            vertical: AppDimensions.space4,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.accentLight,
                            borderRadius: BorderRadius.circular(
                              AppDimensions.radiusFull,
                            ),
                          ),
                          child: Text(
                            challenge.indiceLabel,
                            style: theme.textTheme.labelMedium?.copyWith(
                              color: AppColors.accent,
                            ),
                          ),
                        ),
                        const SizedBox(height: AppDimensions.space24),

                        // Question
                        Text(
                          challenge.question,
                          style: theme.textTheme.headlineMedium,
                        ),
                        const SizedBox(height: AppDimensions.space32),

                        // Illustration optionnelle
                        if (challenge.illustrationAsset != null) ...[
                          Center(
                            child: IllustrationContainer(
                              assetPath: challenge.illustrationAsset!,
                              height: 140,
                              fit: BoxFit.contain,
                              blendBackgroundColor: AppColors.background,
                              borderRadius: BorderRadius.circular(
                                AppDimensions.radiusMedium,
                              ),
                            ),
                          ),
                          const SizedBox(height: AppDimensions.space32),
                        ],

                        // Options
                        ...challenge.options.map((option) {
                          final isSelected =
                              provider.selectedOptionId == option.id;
                          return ChallengeOptionButton(
                            label: option.label,
                            state: isSelected
                                ? ChallengeOptionState.selected
                                : ChallengeOptionState.normal,
                            onTap: () {
                              provider.selectOption(option.id);
                              provider.submitAnswer();
                              Navigator.of(context).pushNamed(
                                Routes.challengeFeedback,
                              );
                            },
                          );
                        }),
                      ],
                    ),
                  ),
                ),

                // Footer indicateur de progression
                Padding(
                  padding: const EdgeInsets.all(AppDimensions.space16),
                  child: Text(
                    AppLocalizations.of(context)!
                        .challengeProgress(currentNumber, total),
                    style: theme.textTheme.labelMedium?.copyWith(
                      color: AppColors.textTertiary,
                    ),
                  ),
                ),
              ],
            ),

            // === FAB TTS mini (44dp) — lire la question + options ===
            if (speechSegments.isNotEmpty)
              Positioned(
                right: 20,
                bottom: 20,
                child: TtsFloatingActionButton(
                  segments: speechSegments,
                  isMini: true,
                ),
              ),
          ],
        ),
      ),
    );
  }
}