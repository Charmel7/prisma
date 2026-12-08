import 'package:flutter/material.dart';

import 'package:prisma/config/routes.dart';
import 'package:prisma/core/constants/app_colors.dart';
import 'package:prisma/core/constants/app_dimensions.dart';
import 'package:prisma/core/tts/speakable_extensions.dart';
import 'package:prisma/l10n/app_localizations.dart';
import 'package:prisma/presentation/providers/home_provider.dart';
import 'package:prisma/presentation/screens/import_sheet.dart';
import 'package:prisma/presentation/widgets/design_system/illustrated_card_layout.dart';
import 'package:prisma/presentation/widgets/design_system/prisma_card.dart';
import 'package:prisma/presentation/widgets/design_system/safe_fab_positioner.dart';
import 'package:prisma/presentation/widgets/design_system/tip_card.dart';
import 'package:prisma/presentation/widgets/tts/language_selector.dart';
import 'package:prisma/presentation/widgets/tts/tts_fab.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  String _toTwoLines(String text) {
    final trimmed = text.trim();
    if (trimmed.isEmpty) return trimmed;
    final words = trimmed.split(RegExp(r'\s+'));
    if (words.length <= 1) return trimmed;

    final midpoint = words.length ~/ 2;
    final firstLine = words.take(midpoint).join(' ');
    final secondLine = words.skip(midpoint).join(' ');
    return '$firstLine\n$secondLine';
  }

  @override
  Widget build(BuildContext context) {
    // Ensure daily tip is loaded after the first frame so that
    // the resolved locale (and LocaleState) is available for the
    // JSON loader. This avoids mixed-language UI when assets are
    // selected before localization is resolved (notably on web).
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final homeProvider = context.read<HomeProvider>();
      if (homeProvider.dailyTip == null && !homeProvider.isLoading) {
        homeProvider.loadDailyTip();
      }
    });
    final theme = Theme.of(context);
    final welcomeText = _toTwoLines(AppLocalizations.of(context)!.homeWelcome);
    final homeProvider = context.watch<HomeProvider>();
    final tip = homeProvider.dailyTip;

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
                  // Branding compact: logo + app name + sélecteur de langue.
                  Padding(
                    padding:
                        const EdgeInsets.only(bottom: AppDimensions.space12),
                    child: Row(
                      children: [
                        Flexible(
                          fit: FlexFit.loose,
                          child: Row(
                            children: [
                              Image.asset(
                                'assets/icons/lucide-icon-64.png',
                                width: 64,
                                height: 64,
                                fit: BoxFit.contain,
                              ),
                              const SizedBox(width: AppDimensions.space8),
                              Flexible(
                                child: Text(
                                  'LUCIDE',
                                  style: theme.textTheme.bodySmall?.copyWith(
                                    color: AppColors.textSecondary,
                                    fontWeight: FontWeight.w800,
                                    letterSpacing: 0.2,
                                    fontSize: 18,
                                  ),
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                            ],
                          ),
                        ),
                        // Sélecteur de langue (globe) — visible uniquement sur Home.
                        const LanguageSelector(),
                      ],
                    ),
                  ),

                  // Salutation
                  Text(
                    welcomeText,
                    style: theme.textTheme.headlineMedium?.copyWith(
                      color: AppColors.textSecondary,
                      fontWeight: FontWeight.bold,
                      height: 1.05,
                    ),
                    maxLines: 2,
                    softWrap: true,
                  ),
                  const SizedBox(height: AppDimensions.space24),

                  // === VERIFY CARD ===
                  PrismaCard(
                    variant: PrismaCardVariant.primary,
                    padding: EdgeInsets.zero,
                    height: 262,
                    onTap: () => _showImportSheet(context),
                    child: IllustratedCardLayout(
                      height: 262,
                      illustrationAsset:
                          'assets/illustrations/intergenerational_trust_senior_grandparent_younger_looking_phone_together_v1.svg',
                      blendBackgroundColor: AppColors.primary,
                      illustrationFraction: 0.50,
                      illustrationBleed: 16,
                      content: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            AppLocalizations.of(context)!.verifyTitle,
                            style: theme.textTheme.titleLarge?.copyWith(
                              color: AppColors.onPrimary,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: AppDimensions.space8),
                          Text(
                            AppLocalizations.of(context)!.verifyHelpText,
                            style: theme.textTheme.bodyMedium?.copyWith(
                              color: AppColors.onPrimary.withOpacity(0.9),
                              height: 1.5,
                            ),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                          const SizedBox(height: AppDimensions.space16),
                          ElevatedButton.icon(
                            onPressed: () => _showImportSheet(context),
                            icon: const Icon(Icons.search, size: 14),
                            label: Text(
                                AppLocalizations.of(context)!.playHubStart),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppColors.surface,
                              foregroundColor: AppColors.primary,
                              elevation: 0,
                              padding: const EdgeInsets.symmetric(
                                horizontal: 14,
                                vertical: 8,
                              ),
                              minimumSize: const Size(40, 40),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(24),
                              ),
                              textStyle: const TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: AppDimensions.space16),

                  // === GRILLE 2 COLONNES ===
                  Row(
                    children: [
                      // EXPLORER
                      Expanded(
                        child: PrismaCard(
                          variant: PrismaCardVariant.secondary,
                          padding: EdgeInsets.zero,
                          height: 204,
                          onTap: () =>
                              Navigator.of(context).pushNamed(Routes.resources),
                          child: CompactIllustratedCardLayout(
                            height: 204,
                            illustrationAsset:
                                'assets/illustrations/senior_using_magnifying_loupe_on_phone_screen_v1.svg',
                            blendBackgroundColor: AppColors.secondaryLight,
                            illustrationSize: 130,
                            content: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  AppLocalizations.of(context)!.exploreTitle,
                                  style: theme.textTheme.titleLarge?.copyWith(
                                    color: AppColors.primary,
                                  ),
                                ),
                                const SizedBox(height: AppDimensions.space4),
                                Text(
                                  AppLocalizations.of(context)!
                                      .learnMoreAboutMil,
                                  style: theme.textTheme.bodyMedium,
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: AppDimensions.space16),

                      // DÉFIS
                      Expanded(
                        child: PrismaCard(
                          variant: PrismaCardVariant.accent,
                          padding: EdgeInsets.zero,
                          height: 204,
                          onTap: () =>
                              Navigator.of(context).pushNamed(Routes.play),
                          child: CompactIllustratedCardLayout(
                            height: 204,
                            illustrationAsset:
                                'assets/illustrations/senior_watching_video_media_phone_attentive_expression_v1.svg',
                            blendBackgroundColor: AppColors.accentLight,
                            illustrationSize: 128,
                            content: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  AppLocalizations.of(context)!.playTitle,
                                  style: theme.textTheme.titleLarge?.copyWith(
                                    color: AppColors.accent,
                                  ),
                                ),
                                const SizedBox(height: AppDimensions.space4),
                                Text(
                                  AppLocalizations.of(context)!
                                      .twoMinutesTraining,
                                  style: theme.textTheme.bodyMedium,
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppDimensions.space16),

                  // === TIP CARD + FAB TTS ===
                  if (tip != null) ...[
                    TipCard(
                      tip: tip,
                      onLearnMore: () {
                        if (tip.articleId != null) {
                          Navigator.of(context).pushNamed(
                            Routes.articleDetail,
                            arguments: tip.articleId,
                          );
                        } else {
                          Navigator.of(context).pushNamed(Routes.resources);
                        }
                      },
                    ),
                    const SizedBox(height: AppDimensions.space16),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        SafeFabPositioner(
                          hasBottomCTA: tip.articleId != null,
                          fab: TtsFloatingActionButton(
                            segments: tip.toSpeechSegments(),
                          ),
                        ),
                      ],
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showImportSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => const ImportSheet(),
    );
  }
}
