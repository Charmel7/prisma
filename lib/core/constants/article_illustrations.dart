/// Illustrations SVG associées aux articles MIL.
/// Source de vérité partagée entre ArticleCard et ArticleDetailScreen.
class ArticleIllustrations {
  ArticleIllustrations._();

  static const String _defaultAsset =
      'assets/illustrations/intergenerational_trust_senior_grandparent_younger_looking_phone_together_v1.svg';

  static const Map<String, String> _byArticleId = {
    'a1':
        'assets/illustrations/senior_using_magnifying_loupe_on_phone_screen_v1.svg',
    'a2':
        'assets/illustrations/senior_pensive_confused_question_mark_thought_bubble_v1.svg',
    'a3':
        'assets/illustrations/senior_watching_video_media_phone_attentive_expression_v1.svg',
    'a4':
        'assets/illustrations/senior_scrutinizing_phone_photo_furrowed_brow_v1.svg',
    'a5':
        'assets/illustrations/senior_loading_analysis_phone_clock_icon_realtime_v1.svg',
    'a6':
        'assets/illustrations/intergenerational_trust_senior_grandparent_younger_looking_phone_together_v1.svg',
  };

  static String forArticle({required String id, String? illustrationAsset}) {
    if (illustrationAsset != null && illustrationAsset.isNotEmpty) {
      return illustrationAsset;
    }
    return _byArticleId[id] ?? _defaultAsset;
  }
}
