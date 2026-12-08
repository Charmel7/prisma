import 'package:flutter/material.dart';

import 'package:prisma/config/routes.dart';
import 'package:prisma/core/constants/app_colors.dart';
import 'package:prisma/core/constants/app_dimensions.dart';
import 'package:prisma/l10n/app_localizations.dart';
import 'package:prisma/presentation/providers/locale_provider.dart';
import 'package:prisma/data/models/article.dart';
import 'package:prisma/data/repositories/article_repository.dart';
import 'package:prisma/presentation/widgets/design_system/article_card.dart';
import 'package:prisma/presentation/widgets/design_system/illustrated_card_layout.dart';
import 'package:prisma/presentation/widgets/design_system/section_header.dart';
import 'package:provider/provider.dart';

class ResourcesScreen extends StatefulWidget {
  const ResourcesScreen({super.key});

  @override
  State<ResourcesScreen> createState() => _ResourcesScreenState();
}

class _ResourcesScreenState extends State<ResourcesScreen> {
  final ArticleRepository _repository = MockArticleRepository();
  List<Article> _articles = [];
  bool _isLoading = true;
  String? _loadedLocale;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final locale = context.read<LocaleProvider>().uiLanguage;
    // Recharger les articles si la langue a changé.
    if (_loadedLocale != locale) {
      _loadedLocale = locale;
      _loadArticles();
    }
  }

  Future<void> _loadArticles() async {
    setState(() => _isLoading = true);
    final list = await _repository.getArticles();
    if (mounted) {
      setState(() {
        _articles = list;
        _isLoading = false;
      });
    }
  }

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
              // Header avec bouton retour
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
                    child:
                        SectionHeader(title: AppLocalizations.of(context)!.resourcesTitle),
                  ),
                ],
              ),
              const SizedBox(height: AppDimensions.space20),

              // Bannières héro visuel
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(AppDimensions.space20),
                decoration: BoxDecoration(
                  color: AppColors.primaryLight,
                  borderRadius:
                      BorderRadius.circular(AppDimensions.radiusMedium),
                ),
                  child: IllustratedCardLayout(
                  height: 136,
                  illustrationAsset:
                      'assets/illustrations/intergenerational_trust_senior_grandparent_younger_looking_phone_together_v1.svg',
                  blendBackgroundColor: AppColors.primaryLight,
                  illustrationFraction: 0.38,
                  illustrationBleed: 12,
                  padding: EdgeInsets.zero,
                  content: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        AppLocalizations.of(context)!.resourcesHeroTitle,
                        style: theme.textTheme.titleLarge?.copyWith(
                          color: AppColors.primary,
                        ),
                      ),
                      const SizedBox(height: AppDimensions.space8),
                      Text(
                        AppLocalizations.of(context)!.resourcesHeroSubtitle,
                        style: theme.textTheme.bodyMedium?.copyWith(
                          height: 1.5,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: AppDimensions.space24),

              if (_isLoading)
                const Padding(
                  padding: EdgeInsets.symmetric(vertical: 40),
                  child: Center(
                    child: CircularProgressIndicator(color: AppColors.primary),
                  ),
                )
              else
                ListView.separated(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: _articles.length,
                  separatorBuilder: (_, __) =>
                      const SizedBox(height: AppDimensions.space20),
                  itemBuilder: (context, index) {
                    final article = _articles[index];
                    return ArticleCard(
                      article: article,
                      colorIndex: index,
                      onTap: () {
                        Navigator.of(context).pushNamed(
                          Routes.articleDetail,
                          arguments: article.id,
                        );
                      },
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