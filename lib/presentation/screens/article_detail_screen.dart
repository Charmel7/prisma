import 'package:flutter/material.dart';

import 'package:prisma/config/routes.dart';
import 'package:prisma/core/constants/app_colors.dart';
import 'package:prisma/core/constants/app_dimensions.dart';
import 'package:prisma/core/tts/speakable_extensions.dart';
import 'package:prisma/data/models/article.dart';
import 'package:prisma/data/repositories/article_repository.dart';
import 'package:prisma/l10n/app_localizations.dart';
import 'package:prisma/presentation/providers/locale_provider.dart';
import 'package:prisma/presentation/widgets/design_system/article_body_parser.dart';
import 'package:provider/provider.dart';
import 'package:prisma/presentation/widgets/design_system/illustration_container.dart';
import 'package:prisma/presentation/widgets/design_system/prisma_button.dart';
import 'package:prisma/presentation/widgets/design_system/prisma_snackbar.dart';
import 'package:prisma/presentation/widgets/design_system/safe_fab_positioner.dart';
import 'package:prisma/presentation/widgets/tts/tts_fab.dart';

class ArticleDetailScreen extends StatefulWidget {
  const ArticleDetailScreen({super.key, this.articleId});

  final String? articleId;

  @override
  State<ArticleDetailScreen> createState() => _ArticleDetailScreenState();
}

class _ArticleDetailScreenState extends State<ArticleDetailScreen> {
  final ArticleRepository _repository = MockArticleRepository();
  Article? _article;
  bool _isLoading = true;
  String? _loadedLocale;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final locale = context.read<LocaleProvider>().uiLanguage;
    // Recharger l'article si la langue a changé.
    if (_loadedLocale != locale) {
      _loadedLocale = locale;
      _loadArticle();
    }
  }

  Future<void> _loadArticle() async {
    final argsId = ModalRoute.of(context)?.settings.arguments as String?;
    final id = widget.articleId ?? argsId ?? 'a1';
    final article = await _repository.getArticleById(id);
    if (mounted) {
      setState(() {
        _article = article;
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    if (_isLoading) {
      return const Scaffold(
        backgroundColor: AppColors.background,
        body: Center(
          child: CircularProgressIndicator(color: AppColors.primary),
        ),
      );
    }

    if (_article == null) {
      return Scaffold(
        backgroundColor: AppColors.background,
        appBar: AppBar(
          backgroundColor: AppColors.background,
          elevation: 0,
        ),
        body: Center(
          child: Text(
            AppLocalizations.of(context)!.articleNotFound,
            style: theme.textTheme.titleLarge,
          ),
        ),
      );
    }

    final article = _article!;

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
                  // Navigation haut
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      IconButton(
                        icon: const Icon(Icons.arrow_back),
                        padding: EdgeInsets.zero,
                        constraints: const BoxConstraints(),
                        onPressed: () => Navigator.of(context).pop(),
                      ),
                      IconButton(
                        icon: const Icon(Icons.share, color: AppColors.primary),
                        onPressed: () {
                          PrismaSnackbar.show(
                            context,
                            message: AppLocalizations.of(context)!.shareLinkCopied,
                            duration: const Duration(seconds: 2),
                          );
                        },
                      ),
                    ],
                  ),
                  const SizedBox(height: AppDimensions.space12),

                  // Badge catégorie — fond primaire, texte blanc pour AA
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppDimensions.space12,
                      vertical: 5,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.primary,
                      borderRadius: BorderRadius.circular(AppDimensions.radiusFull),
                    ),
                    child: Text(
                      AppLocalizations.of(context)!.guidePractical,
                      style: theme.textTheme.labelMedium?.copyWith(
                        color: AppColors.onPrimary,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  const SizedBox(height: AppDimensions.space12),

                  // Titre principal
                  Text(
                    article.title,
                    style: theme.textTheme.displayMedium?.copyWith(
                      height: 1.25,
                    ),
                  ),
                  const SizedBox(height: AppDimensions.space12),

                  // Temps de lecture
                  Row(
                    children: [
                      const Icon(
                        Icons.schedule,
                        size: 16,
                        color: AppColors.textTertiary,
                      ),
                      const SizedBox(width: AppDimensions.space4),
                       Text(
                         article.readingTime,
                         style: theme.textTheme.labelMedium?.copyWith(
                           color: AppColors.textTertiary,
                         ),
                       ),
                    ],
                  ),
                  const SizedBox(height: AppDimensions.space20),

                  // Illustration héro
                  SizedBox(
                    width: double.infinity,
                    height: 180,
                    child: IllustrationContainer(
                      assetPath: article.resolvedIllustrationAsset,
                      fit: BoxFit.contain,
                      blendBackgroundColor: AppColors.background,
                    ),
                  ),
                  const SizedBox(height: AppDimensions.space24),

                  // Corps d'article structuré
                  ArticleBodyParser(bodyText: article.body),

                  // Source distincte
                  if (article.source != null)
                    Padding(
                      padding: const EdgeInsets.only(
                        top: AppDimensions.space16,
                        bottom: AppDimensions.space32,
                      ),
                      child: Row(
                        children: [
                          Icon(
                            Icons.link,
                            size: 14,
                            color: AppColors.textTertiary,
                          ),
                          const SizedBox(width: AppDimensions.space4),
                          Text(
                            article.source!,
                            style: theme.textTheme.labelSmall?.copyWith(
                              color: AppColors.textTertiary,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ),
                  if (article.source == null)
                    const SizedBox(height: AppDimensions.space32),

                  // Bloc d'action / Entraînement lié
                  Container(
                    padding: const EdgeInsets.all(AppDimensions.space20),
                    decoration: BoxDecoration(
                      color: AppColors.accentLight,
                      borderRadius:
                          BorderRadius.circular(AppDimensions.radiusMedium),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            const Icon(
                              Icons.sports_esports,
                              color: AppColors.accent,
                            ),
                            const SizedBox(width: AppDimensions.space8),
                            Text(
                              AppLocalizations.of(context)!.putIntoPractice,
                              style: theme.textTheme.titleMedium?.copyWith(
                                color: AppColors.accent,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: AppDimensions.space8),
                        Text(
                          AppLocalizations.of(context)!.practiceDescription,
                          style: theme.textTheme.bodyMedium,
                        ),
                        const SizedBox(height: AppDimensions.space16),
                        PrismaButton(
                          label: AppLocalizations.of(context)!.launchChallenge,
                          variant: PrismaButtonVariant.secondary,
                          onPressed: () {
                            Navigator.of(context).pushNamed(Routes.play);
                          },
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: AppDimensions.space32),
                ],
              ),
            ),

            // === FAB TTS mini — gestion collision avec carte CTA basse ===
            Positioned(
              right: 20,
              bottom: 20,
              child: SafeFabPositioner(
                hasBottomCTA: true,
                fab: TtsFloatingActionButton(
                  segments: article.toSpeechSegments(),
                  isMini: true,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}