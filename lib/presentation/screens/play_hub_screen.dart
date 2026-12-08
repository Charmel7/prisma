import 'package:flutter/material.dart';
import 'package:prisma/l10n/app_localizations.dart';
import 'package:provider/provider.dart';
import 'package:prisma/config/routes.dart';
import 'package:prisma/core/constants/app_colors.dart';
import 'package:prisma/core/constants/app_dimensions.dart';
import 'package:prisma/presentation/providers/challenge_provider.dart';
import 'package:prisma/presentation/widgets/design_system/illustrated_card_layout.dart';
import 'package:prisma/presentation/widgets/design_system/section_header.dart';

class PlayHubScreen extends StatelessWidget {
  const PlayHubScreen({super.key});

  static const double _cardHeight = 184;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: AppDimensions.screenPadding,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  IconButton(
                    icon: const Icon(Icons.arrow_back),
                    padding: EdgeInsets.zero,
                    constraints: const BoxConstraints(),
                    onPressed: () => Navigator.of(context).pop(),
                  ),
                  const SizedBox(width: AppDimensions.space12),
                  Expanded(
                    child: SectionHeader(title: AppLocalizations.of(context)!.playHubTitle),
                  ),
                ],
              ),
              const SizedBox(height: AppDimensions.space8),
               Text(
                 AppLocalizations.of(context)!.twoComplementaryPaths,
                 style: theme.textTheme.bodyLarge?.copyWith(
                   color: AppColors.textSecondary,
                   height: 1.5,
                 ),
               ),
              const SizedBox(height: AppDimensions.space24),

               _HubOptionCard(
                 height: _cardHeight,
                 backgroundColor: AppColors.accent,
                 title: AppLocalizations.of(context)!.playTitle,
                 subtitle: AppLocalizations.of(context)!.playSubtitle,
                 illustrationAsset:
                     'assets/illustrations/senior_watching_video_media_phone_attentive_expression_v1.svg',
                 blendBackgroundColor: AppColors.accent,
                 titleColor: Colors.white,
                 subtitleColor: Colors.white.withOpacity(0.9),
                 badge: AppLocalizations.of(context)!.twoMinutesTraining,
                 badgeIcon: Icons.sports_esports,
                 actionLabel: AppLocalizations.of(context)!.playHubStart,
                 onTap: () => _startSession(context),
               ),
              const SizedBox(height: AppDimensions.space16),

              _HubOptionCard(
                height: _cardHeight,
                backgroundColor: AppColors.secondary,
                title: AppLocalizations.of(context)!.exploreTitle,
                subtitle: AppLocalizations.of(context)!.exploreSubtitleShort,
                badge: AppLocalizations.of(context)!.articlesBadge(6),
                badgeIcon: Icons.article,
                illustrationAsset:
                    'assets/illustrations/senior_using_magnifying_loupe_on_phone_screen_v1.svg',
                blendBackgroundColor: AppColors.secondary,
                titleColor: AppColors.onSecondary,
                subtitleColor: AppColors.onSecondary.withOpacity(0.85),
                actionLabel: AppLocalizations.of(context)!.browseLabel,
                onTap: () => Navigator.of(context).pushNamed(Routes.resources),
              ),
              const SizedBox(height: AppDimensions.space32),

               Text(
                 AppLocalizations.of(context)!.whatYouWillWorkOn,
                 style: theme.textTheme.titleMedium?.copyWith(
                   fontWeight: FontWeight.bold,
                 ),
               ),
              const SizedBox(height: AppDimensions.space12),
              Wrap(
                spacing: AppDimensions.space8,
                runSpacing: AppDimensions.space8,
                children: [
                   _SkillChip(
                     icon: Icons.image_search,
                     label: AppLocalizations.of(context)!.skillImagesDeepfakes,
                   ),
                   _SkillChip(
                     icon: Icons.psychology,
                     label: AppLocalizations.of(context)!.skillCognitiveBiases,
                   ),
                   _SkillChip(
                     icon: Icons.verified_user,
                     label: AppLocalizations.of(context)!.skillReliableSources,
                   ),
                   _SkillChip(
                     icon: Icons.share,
                     label: AppLocalizations.of(context)!.skillResponsibleSharing,
                   ),
                ],
              ),
              const SizedBox(height: AppDimensions.space24),

              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(AppDimensions.space20),
                decoration: BoxDecoration(
                  color: AppColors.primaryLight,
                  borderRadius:
                      BorderRadius.circular(AppDimensions.radiusMedium),
                  border: Border.all(
                    color: AppColors.primary.withOpacity(0.15),
                  ),
                ),
                child: Row(
                  children: [
                    const Icon(
                      Icons.lightbulb,
                      color: AppColors.primary,
                      size: 28,
                    ),
                    const SizedBox(width: AppDimensions.space12),
                    Expanded(
                      child: Text(
                        AppLocalizations.of(context)!.fewMinutesPerDay,
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: AppColors.primary,
                          height: 1.45,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: AppDimensions.space24),
            ],
          ),
        ),
      ),
    );
  }

  void _startSession(BuildContext context) {
    context.read<ChallengeProvider>().startNewSession();
    Navigator.of(context).pushNamed(Routes.challengeSession);
  }
}

class _HubOptionCard extends StatelessWidget {
  const _HubOptionCard({
    required this.height,
    required this.backgroundColor,
    required this.title,
    required this.subtitle,
    required this.badge,
    required this.badgeIcon,
    required this.illustrationAsset,
    required this.blendBackgroundColor,
    required this.titleColor,
    required this.subtitleColor,
    required this.actionLabel,
    required this.onTap,
  });

  final double height;
  final Color backgroundColor;
  final String title;
  final String subtitle;
  final String badge;
  final IconData badgeIcon;
  final String illustrationAsset;
  final Color blendBackgroundColor;
  final Color titleColor;
  final Color subtitleColor;
  final String actionLabel;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Material(
      color: Colors.transparent,
      borderRadius: BorderRadius.circular(AppDimensions.radiusMedium),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppDimensions.radiusMedium),
        child: Ink(
          height: height,
          decoration: BoxDecoration(
            color: backgroundColor,
            borderRadius: BorderRadius.circular(AppDimensions.radiusMedium),
            boxShadow: AppDimensions.elevationMedium,
          ),
          child: IllustratedCardLayout(
            height: height,
            illustrationAsset: illustrationAsset,
            blendBackgroundColor: blendBackgroundColor,
            illustrationFraction: 0.44,
            illustrationBleed: 16,
            content: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppDimensions.space12,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.22),
                    borderRadius: BorderRadius.circular(
                      AppDimensions.radiusFull,
                    ),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(badgeIcon, size: 14, color: titleColor),
                      const SizedBox(width: 4),
                      Text(
                        badge,
                        style: theme.textTheme.labelMedium?.copyWith(
                          color: titleColor,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: AppDimensions.space8),
                Text(
                  title,
                  style: theme.textTheme.titleLarge?.copyWith(
                    color: titleColor,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: AppDimensions.space4),
                Text(
                  subtitle,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: subtitleColor,
                    height: 1.35,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: AppDimensions.space8),
                Row(
                  children: [
                    Text(
                      actionLabel,
                      style: theme.textTheme.labelLarge?.copyWith(
                        color: titleColor,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(width: 4),
                    Icon(
                      Icons.arrow_forward,
                      size: 16,
                      color: titleColor,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _SkillChip extends StatelessWidget {
  const _SkillChip({
    required this.icon,
    required this.label,
  });

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppDimensions.space12,
        vertical: AppDimensions.space8,
      ),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppDimensions.radiusFull),
        boxShadow: AppDimensions.elevationLow,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 16, color: AppColors.primary),
          const SizedBox(width: AppDimensions.space8),
          Text(
            label,
            style: theme.textTheme.labelMedium?.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
