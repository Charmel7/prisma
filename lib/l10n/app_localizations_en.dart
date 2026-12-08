// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appName => 'LUCIDE';

  @override
  String get homeWelcome => 'Not sure? Let\'s look at this together';

  @override
  String get homeWelcomeBack => 'Welcome back! Ready to look together?';

  @override
  String get verifyTitle => 'Verify information';

  @override
  String get verifySubtitle => 'Not sure? Let\'s look at this together';

  @override
  String get verifyButton => 'Verify';

  @override
  String get exploreTitle => 'Explore';

  @override
  String get exploreSubtitle => 'Discover resources';

  @override
  String get playTitle => 'Challenges';

  @override
  String get playSubtitle => 'Let\'s practice for two minutes';

  @override
  String get tipLabel => 'Did you know?';

  @override
  String get tipLearnMore => 'Learn why';

  @override
  String get tipFallback =>
      'Strong emotions in a headline are often a sign of manipulation.';

  @override
  String get importTitle => 'What would you like to verify?';

  @override
  String get importHint => 'Paste a link or text here';

  @override
  String get importImageButton => 'Or upload an image';

  @override
  String get analyzeButton => 'Analyze';

  @override
  String get analysisStep1 => 'We\'re checking the source...';

  @override
  String get analysisStep2 => 'We\'re examining faces...';

  @override
  String get analysisStep3 => 'We\'re checking the context...';

  @override
  String get analysisStep4 => 'We\'re preparing what we\'ve observed...';

  @override
  String get analysisWait => 'This takes a bit longer, please wait';

  @override
  String get analysisContent => 'Content to analyze';

  @override
  String get importImageSelected => 'Image selected for analysis';

  @override
  String get resultTitle => 'What did we find?';

  @override
  String get resultShare => 'Share with someone';

  @override
  String get resultLearnMore => 'Understand more';

  @override
  String get resultTrySimilar => 'Try a similar exercise';

  @override
  String get resultClose => 'Close';

  @override
  String get playHubTitle => 'What do you want to learn?';

  @override
  String get playHubStart => 'Start';

  @override
  String get resourcesTitle => 'Resources';

  @override
  String get resourceLabel => 'Resource';

  @override
  String get resourcesHeroTitle => 'Understand to protect yourself';

  @override
  String get resourcesHeroSubtitle =>
      'Short, practical guides to decipher digital life daily.';

  @override
  String get errorTitle => 'Not quite right yet';

  @override
  String get errorMessage =>
      'We couldn\'t analyze this content. Make sure it\'s an image, a link, or a text.';

  @override
  String get errorRetry => 'Try another way';

  @override
  String get emptyTitle => 'Nothing for now';

  @override
  String get emptyMessage => 'Come back later.';

  @override
  String get resultObservedLabel => 'What LUCIDE observed';

  @override
  String get shareLinkCopied => 'Share link copied.';

  @override
  String get guidePractical => 'Practical guide';

  @override
  String get putIntoPractice => 'Put into practice';

  @override
  String get practiceDescription =>
      'Test your reflexes with our 2-minute practical challenges.';

  @override
  String get launchChallenge => 'Start a challenge';

  @override
  String get twoComplementaryPaths =>
      'Two complementary paths to sharpen your skills.';

  @override
  String get exploreSubtitleShort =>
      'Short guides to understand and protect yourself.';

  @override
  String get browseLabel => 'Browse';

  @override
  String get whatYouWillWorkOn => 'What you will work on';

  @override
  String get skillImagesDeepfakes => 'Images & deepfakes';

  @override
  String get skillCognitiveBiases => 'Cognitive biases';

  @override
  String get skillReliableSources => 'Reliable sources';

  @override
  String get skillResponsibleSharing => 'Responsible sharing';

  @override
  String get articleNotFound => 'Article not found.';

  @override
  String readingTime(Object minutes) {
    return '$minutes min read';
  }

  @override
  String get backLabel => 'Back';

  @override
  String get challengeUnavailable => 'No challenge available';

  @override
  String challengeProgress(Object current, Object total) {
    return 'Challenge $current of $total';
  }

  @override
  String get fewMinutesPerDay =>
      'A few minutes a day is enough to spot warning signs.';

  @override
  String get challengeCorrectLabel => 'Well spotted!';

  @override
  String get challengeObserveLabel => 'Needs checking';

  @override
  String get challengeCorrectTitle => 'Excellent observation!';

  @override
  String get challengeReviewTitle => 'Let\'s look at this more closely';

  @override
  String get challengeLearnMoreResources => 'Learn more in resources';

  @override
  String get challengeFinishTraining => 'Finish training';

  @override
  String get challengeContinue => 'Continue';

  @override
  String articlesBadge(Object count) {
    return '$count articles';
  }

  @override
  String get verifyHelpText => 'Check an image, a link or a news item.';

  @override
  String get learnMoreAboutMil => 'Learn more about MIL.';

  @override
  String get twoMinutesTraining => '2 min training.';

  @override
  String get facetSourceTitle => 'Source';

  @override
  String get facetSourceDescription =>
      'The site publishing this information is not recognized as a reliable source.';

  @override
  String get facetImageTitle => 'Image';

  @override
  String get facetImageDescription =>
      'Shadows and lighting do not match an authentic photo.';

  @override
  String get facetContextTitle => 'Context';

  @override
  String get facetContextDescription =>
      'This information does not appear in established media.';

  @override
  String get facetObservedDescription =>
      'Several indicators suggest this content was modified.';

  @override
  String get conclusionDefault =>
      'This information should be verified cautiously.';

  @override
  String indicesObserved(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# observed indicators',
      one: '# observed indicator',
      zero: 'No indicators observed',
    );
    return '$_temp0';
  }

  @override
  String get lucideBreakdown =>
      'LUCIDE breaks down the content into four dimensions.';

  @override
  String get inSummary => 'In summary';

  @override
  String get whatsappTitle => 'LUCIDE Verification';

  @override
  String get onlineLabel => 'Online';

  @override
  String get whatsappUserSampleMessage =>
      'Forwarded message received:\n\"Look at this amazing photo, a dragon in the sky over Paris!\" https://example.org/photo-dragon';

  @override
  String get whatsappAnalysisMessage =>
      '🔍 LUCIDE analyzed your content:\n\n• Source: Unknown / not verifiable\n• Image: Major lighting inconsistencies\n• Conclusion: This image was generated by AI.\n\nPlease verify before forwarding to others!';

  @override
  String get whatsappInputHint => 'Forward a message or a link...';

  @override
  String get sessionCompletedTitle => 'Well done! Session completed';

  @override
  String get sessionSkillsIntro =>
      'Here are the reflexes and skills you\'ve strengthened:';

  @override
  String get verificationAndCriticalThinking =>
      'Verification and critical thinking';

  @override
  String get backToChallenges => 'Back to challenges';

  @override
  String get resultHighBadge => 'Reassuring elements';

  @override
  String get resultHighSubtitle => 'Here\'s what we observed together.';

  @override
  String get resultUncertainBadge => 'Caution advised';

  @override
  String get resultUncertainSubtitle =>
      'Several indicators deserve your attention.';

  @override
  String get resultErrorBadge => 'Incomplete analysis';

  @override
  String get resultErrorSubtitle =>
      'Some indicators remain difficult to interpret.';

  @override
  String get settingsTitle => 'Settings';

  @override
  String get languageSettingLabel => 'Language';

  @override
  String get systemDefault => 'System (default)';

  @override
  String get languageFrench => 'French';

  @override
  String get languageEnglish => 'English';

  @override
  String get languageTooltip => 'Language';

  @override
  String get languageSheetTitle => 'Choose language';

  @override
  String get languageAppLabel => 'App language';

  @override
  String get languageVoiceLabel => 'Voice language';
}
