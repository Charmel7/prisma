import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_fr.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
      : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
    delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
  ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('fr')
  ];

  /// No description provided for @appName.
  ///
  /// In fr, this message translates to:
  /// **'LUCIDE'**
  String get appName;

  /// No description provided for @homeWelcome.
  ///
  /// In fr, this message translates to:
  /// **'Un doute ? Regardons cela ensemble'**
  String get homeWelcome;

  /// No description provided for @homeWelcomeBack.
  ///
  /// In fr, this message translates to:
  /// **'Bon retour ! Prêt à regarder cela ensemble ?'**
  String get homeWelcomeBack;

  /// No description provided for @verifyTitle.
  ///
  /// In fr, this message translates to:
  /// **'Vérifier une information'**
  String get verifyTitle;

  /// No description provided for @verifySubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Un doute ? Regardons cela ensemble'**
  String get verifySubtitle;

  /// No description provided for @verifyButton.
  ///
  /// In fr, this message translates to:
  /// **'Vérifier'**
  String get verifyButton;

  /// No description provided for @exploreTitle.
  ///
  /// In fr, this message translates to:
  /// **'Explorer'**
  String get exploreTitle;

  /// No description provided for @exploreSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Découvrir des ressources'**
  String get exploreSubtitle;

  /// No description provided for @playTitle.
  ///
  /// In fr, this message translates to:
  /// **'Défis'**
  String get playTitle;

  /// No description provided for @playSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Entraînons-nous pendant deux minutes'**
  String get playSubtitle;

  /// No description provided for @tipLabel.
  ///
  /// In fr, this message translates to:
  /// **'Le saviez-vous ?'**
  String get tipLabel;

  /// No description provided for @tipLearnMore.
  ///
  /// In fr, this message translates to:
  /// **'Découvrir pourquoi'**
  String get tipLearnMore;

  /// No description provided for @tipFallback.
  ///
  /// In fr, this message translates to:
  /// **'Les émotions fortes dans un titre sont souvent un indice de manipulation.'**
  String get tipFallback;

  /// No description provided for @importTitle.
  ///
  /// In fr, this message translates to:
  /// **'Que voulez-vous vérifier ?'**
  String get importTitle;

  /// No description provided for @importHint.
  ///
  /// In fr, this message translates to:
  /// **'Collez un lien ou un texte ici'**
  String get importHint;

  /// No description provided for @importImageButton.
  ///
  /// In fr, this message translates to:
  /// **'Ou importer une image'**
  String get importImageButton;

  /// No description provided for @analyzeButton.
  ///
  /// In fr, this message translates to:
  /// **'Analyser'**
  String get analyzeButton;

  /// No description provided for @analysisStep1.
  ///
  /// In fr, this message translates to:
  /// **'Nous regardons la source...'**
  String get analysisStep1;

  /// No description provided for @analysisStep2.
  ///
  /// In fr, this message translates to:
  /// **'Nous examinons les visages...'**
  String get analysisStep2;

  /// No description provided for @analysisStep3.
  ///
  /// In fr, this message translates to:
  /// **'Nous vérifions le contexte...'**
  String get analysisStep3;

  /// No description provided for @analysisStep4.
  ///
  /// In fr, this message translates to:
  /// **'Nous préparons ce que nous avons observé...'**
  String get analysisStep4;

  /// No description provided for @analysisWait.
  ///
  /// In fr, this message translates to:
  /// **'Cela demande un peu plus de temps, merci de patienter'**
  String get analysisWait;

  /// No description provided for @analysisContent.
  ///
  /// In fr, this message translates to:
  /// **'Contenu à analyser'**
  String get analysisContent;

  /// No description provided for @importImageSelected.
  ///
  /// In fr, this message translates to:
  /// **'Image sélectionnée pour l\'analyse'**
  String get importImageSelected;

  /// No description provided for @resultTitle.
  ///
  /// In fr, this message translates to:
  /// **'Qu\'avons-nous trouvé ?'**
  String get resultTitle;

  /// No description provided for @resultShare.
  ///
  /// In fr, this message translates to:
  /// **'Partager à un proche'**
  String get resultShare;

  /// No description provided for @resultLearnMore.
  ///
  /// In fr, this message translates to:
  /// **'Comprendre davantage'**
  String get resultLearnMore;

  /// No description provided for @resultTrySimilar.
  ///
  /// In fr, this message translates to:
  /// **'Essayer un exercice similaire'**
  String get resultTrySimilar;

  /// No description provided for @resultClose.
  ///
  /// In fr, this message translates to:
  /// **'Fermer'**
  String get resultClose;

  /// No description provided for @playHubTitle.
  ///
  /// In fr, this message translates to:
  /// **'Que voulez-vous apprendre ?'**
  String get playHubTitle;

  /// No description provided for @playHubStart.
  ///
  /// In fr, this message translates to:
  /// **'Commencer'**
  String get playHubStart;

  /// No description provided for @resourcesTitle.
  ///
  /// In fr, this message translates to:
  /// **'Ressources'**
  String get resourcesTitle;

  /// No description provided for @resourceLabel.
  ///
  /// In fr, this message translates to:
  /// **'Ressource'**
  String get resourceLabel;

  /// No description provided for @resourcesHeroTitle.
  ///
  /// In fr, this message translates to:
  /// **'Comprendre pour se protéger'**
  String get resourcesHeroTitle;

  /// No description provided for @resourcesHeroSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Des guides courts et pratiques pour décrypter le numérique au quotidien.'**
  String get resourcesHeroSubtitle;

  /// No description provided for @errorTitle.
  ///
  /// In fr, this message translates to:
  /// **'Ce n\'est pas encore tout à fait ça'**
  String get errorTitle;

  /// No description provided for @errorMessage.
  ///
  /// In fr, this message translates to:
  /// **'Nous n\'avons pas pu regarder ce contenu. Vérifiez qu\'il s\'agit bien d\'une image, d\'un lien ou d\'un texte.'**
  String get errorMessage;

  /// No description provided for @errorRetry.
  ///
  /// In fr, this message translates to:
  /// **'Essayer autrement'**
  String get errorRetry;

  /// No description provided for @emptyTitle.
  ///
  /// In fr, this message translates to:
  /// **'Rien pour le moment'**
  String get emptyTitle;

  /// No description provided for @emptyMessage.
  ///
  /// In fr, this message translates to:
  /// **'Revenez un peu plus tard.'**
  String get emptyMessage;

  /// No description provided for @resultObservedLabel.
  ///
  /// In fr, this message translates to:
  /// **'Ce que LUCIDE a observé'**
  String get resultObservedLabel;

  /// Snackbar message when a share link has been copied to clipboard
  ///
  /// In fr, this message translates to:
  /// **'Lien de partage copié.'**
  String get shareLinkCopied;

  /// No description provided for @guidePractical.
  ///
  /// In fr, this message translates to:
  /// **'Guide pratique'**
  String get guidePractical;

  /// No description provided for @putIntoPractice.
  ///
  /// In fr, this message translates to:
  /// **'Mettre en pratique'**
  String get putIntoPractice;

  /// No description provided for @practiceDescription.
  ///
  /// In fr, this message translates to:
  /// **'Testez vos réflexes avec nos défis pratiques de 2 minutes.'**
  String get practiceDescription;

  /// No description provided for @launchChallenge.
  ///
  /// In fr, this message translates to:
  /// **'Lancer un défi'**
  String get launchChallenge;

  /// No description provided for @twoComplementaryPaths.
  ///
  /// In fr, this message translates to:
  /// **'Deux parcours complémentaires pour affûter vos réflexes.'**
  String get twoComplementaryPaths;

  /// No description provided for @exploreSubtitleShort.
  ///
  /// In fr, this message translates to:
  /// **'Guides courts pour comprendre et vous protéger.'**
  String get exploreSubtitleShort;

  /// No description provided for @browseLabel.
  ///
  /// In fr, this message translates to:
  /// **'Parcourir'**
  String get browseLabel;

  /// No description provided for @whatYouWillWorkOn.
  ///
  /// In fr, this message translates to:
  /// **'Ce que vous allez travailler'**
  String get whatYouWillWorkOn;

  /// No description provided for @skillImagesDeepfakes.
  ///
  /// In fr, this message translates to:
  /// **'Images & deepfakes'**
  String get skillImagesDeepfakes;

  /// No description provided for @skillCognitiveBiases.
  ///
  /// In fr, this message translates to:
  /// **'Biais cognitifs'**
  String get skillCognitiveBiases;

  /// No description provided for @skillReliableSources.
  ///
  /// In fr, this message translates to:
  /// **'Sources fiables'**
  String get skillReliableSources;

  /// No description provided for @skillResponsibleSharing.
  ///
  /// In fr, this message translates to:
  /// **'Partage responsable'**
  String get skillResponsibleSharing;

  /// No description provided for @articleNotFound.
  ///
  /// In fr, this message translates to:
  /// **'Article non trouvé.'**
  String get articleNotFound;

  /// Reading time label, minutes placeholder
  ///
  /// In fr, this message translates to:
  /// **'{minutes} de lecture'**
  String readingTime(Object minutes);

  /// No description provided for @backLabel.
  ///
  /// In fr, this message translates to:
  /// **'Retour'**
  String get backLabel;

  /// No description provided for @challengeUnavailable.
  ///
  /// In fr, this message translates to:
  /// **'Aucun défi disponible'**
  String get challengeUnavailable;

  /// Challenge progress text with current and total placeholders
  ///
  /// In fr, this message translates to:
  /// **'Défi {current} sur {total}'**
  String challengeProgress(Object current, Object total);

  /// No description provided for @fewMinutesPerDay.
  ///
  /// In fr, this message translates to:
  /// **'Quelques minutes par jour suffisent pour repérer les signaux d\'alerte.'**
  String get fewMinutesPerDay;

  /// No description provided for @challengeCorrectLabel.
  ///
  /// In fr, this message translates to:
  /// **'Bien vu !'**
  String get challengeCorrectLabel;

  /// No description provided for @challengeObserveLabel.
  ///
  /// In fr, this message translates to:
  /// **'À observer'**
  String get challengeObserveLabel;

  /// No description provided for @challengeCorrectTitle.
  ///
  /// In fr, this message translates to:
  /// **'Excellente observation !'**
  String get challengeCorrectTitle;

  /// No description provided for @challengeReviewTitle.
  ///
  /// In fr, this message translates to:
  /// **'Regardons cela de plus près'**
  String get challengeReviewTitle;

  /// No description provided for @challengeLearnMoreResources.
  ///
  /// In fr, this message translates to:
  /// **'En savoir plus dans les ressources'**
  String get challengeLearnMoreResources;

  /// No description provided for @challengeFinishTraining.
  ///
  /// In fr, this message translates to:
  /// **'Terminer l\'entraînement'**
  String get challengeFinishTraining;

  /// No description provided for @challengeContinue.
  ///
  /// In fr, this message translates to:
  /// **'Continuer'**
  String get challengeContinue;

  /// Badge showing number of articles
  ///
  /// In fr, this message translates to:
  /// **'{count} articles'**
  String articlesBadge(Object count);

  /// No description provided for @verifyHelpText.
  ///
  /// In fr, this message translates to:
  /// **'Vérifiez une image, un lien ou une actualité.'**
  String get verifyHelpText;

  /// No description provided for @learnMoreAboutMil.
  ///
  /// In fr, this message translates to:
  /// **'Apprenez en plus sur le MIL .'**
  String get learnMoreAboutMil;

  /// No description provided for @twoMinutesTraining.
  ///
  /// In fr, this message translates to:
  /// **'2 min d\'entraînement.'**
  String get twoMinutesTraining;

  /// No description provided for @facetSourceTitle.
  ///
  /// In fr, this message translates to:
  /// **'Source'**
  String get facetSourceTitle;

  /// No description provided for @facetSourceDescription.
  ///
  /// In fr, this message translates to:
  /// **'Le site qui publie cette information n\'est pas reconnu comme une source fiable.'**
  String get facetSourceDescription;

  /// No description provided for @facetImageTitle.
  ///
  /// In fr, this message translates to:
  /// **'Image'**
  String get facetImageTitle;

  /// No description provided for @facetImageDescription.
  ///
  /// In fr, this message translates to:
  /// **'Les ombres et la lumière ne correspondent pas à une photo authentique.'**
  String get facetImageDescription;

  /// No description provided for @facetContextTitle.
  ///
  /// In fr, this message translates to:
  /// **'Contexte'**
  String get facetContextTitle;

  /// No description provided for @facetContextDescription.
  ///
  /// In fr, this message translates to:
  /// **'Cette information n\'apparaît dans aucun média établi.'**
  String get facetContextDescription;

  /// No description provided for @facetObservedDescription.
  ///
  /// In fr, this message translates to:
  /// **'Plusieurs indices suggèrent que ce contenu a été modifié.'**
  String get facetObservedDescription;

  /// No description provided for @conclusionDefault.
  ///
  /// In fr, this message translates to:
  /// **'Cette information mérite d\'être vérifiée avec prudence.'**
  String get conclusionDefault;

  /// Number of observed facets (pluralized)
  ///
  /// In fr, this message translates to:
  /// **'{count, plural, =0{Aucun indice observé} one{# indice observé} other{# indices observés}}'**
  String indicesObserved(num count);

  /// No description provided for @lucideBreakdown.
  ///
  /// In fr, this message translates to:
  /// **'LUCIDE décortique le contenu en quatre dimensions.'**
  String get lucideBreakdown;

  /// No description provided for @inSummary.
  ///
  /// In fr, this message translates to:
  /// **'En résumé'**
  String get inSummary;

  /// No description provided for @whatsappTitle.
  ///
  /// In fr, this message translates to:
  /// **'LUCIDE Vérification'**
  String get whatsappTitle;

  /// No description provided for @onlineLabel.
  ///
  /// In fr, this message translates to:
  /// **'En ligne'**
  String get onlineLabel;

  /// Sample message shown in the WhatsApp mock screen to illustrate forwarded content
  ///
  /// In fr, this message translates to:
  /// **'Transfert d\'un message reçu :\n\"Regarde cette photo extraordinaire, un dragon dans le ciel à Paris !\" https://example.org/photo-dragon'**
  String get whatsappUserSampleMessage;

  /// Analysis summary text used when sharing analysis via mock WhatsApp
  ///
  /// In fr, this message translates to:
  /// **'🔍 LUCIDE a analysé votre contenu :\n\n• Source : Inconnue / non vérifiable\n• Image : Incohérences de lumière majeures\n• Conclusion : Cette image a été générée par une IA.\n\nPrenez soin de vérifier avant de transférer à d\'autres proches !'**
  String get whatsappAnalysisMessage;

  /// Hint text for WhatsApp mock input
  ///
  /// In fr, this message translates to:
  /// **'Transférez un message ou un lien...'**
  String get whatsappInputHint;

  /// No description provided for @sessionCompletedTitle.
  ///
  /// In fr, this message translates to:
  /// **'Bravo ! Session terminée'**
  String get sessionCompletedTitle;

  /// No description provided for @sessionSkillsIntro.
  ///
  /// In fr, this message translates to:
  /// **'Voici les réflexes et compétences que vous avez renforcés :'**
  String get sessionSkillsIntro;

  /// No description provided for @verificationAndCriticalThinking.
  ///
  /// In fr, this message translates to:
  /// **'Vérification et esprit critique'**
  String get verificationAndCriticalThinking;

  /// No description provided for @backToChallenges.
  ///
  /// In fr, this message translates to:
  /// **'Retour aux défis'**
  String get backToChallenges;

  /// No description provided for @resultHighBadge.
  ///
  /// In fr, this message translates to:
  /// **'Éléments rassurants'**
  String get resultHighBadge;

  /// No description provided for @resultHighSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Voici ce que nous avons observé ensemble.'**
  String get resultHighSubtitle;

  /// No description provided for @resultUncertainBadge.
  ///
  /// In fr, this message translates to:
  /// **'Prudence recommandée'**
  String get resultUncertainBadge;

  /// No description provided for @resultUncertainSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Plusieurs indices méritent votre attention.'**
  String get resultUncertainSubtitle;

  /// No description provided for @resultErrorBadge.
  ///
  /// In fr, this message translates to:
  /// **'Analyse incomplète'**
  String get resultErrorBadge;

  /// No description provided for @resultErrorSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Quelques indices restent difficiles à interpréter.'**
  String get resultErrorSubtitle;

  /// No description provided for @settingsTitle.
  ///
  /// In fr, this message translates to:
  /// **'Paramètres'**
  String get settingsTitle;

  /// No description provided for @languageSettingLabel.
  ///
  /// In fr, this message translates to:
  /// **'Langue'**
  String get languageSettingLabel;

  /// No description provided for @systemDefault.
  ///
  /// In fr, this message translates to:
  /// **'Système (par défaut)'**
  String get systemDefault;

  /// No description provided for @languageFrench.
  ///
  /// In fr, this message translates to:
  /// **'Français'**
  String get languageFrench;

  /// No description provided for @languageEnglish.
  ///
  /// In fr, this message translates to:
  /// **'Anglais'**
  String get languageEnglish;

  /// No description provided for @languageTooltip.
  ///
  /// In fr, this message translates to:
  /// **'Langue'**
  String get languageTooltip;

  /// No description provided for @languageSheetTitle.
  ///
  /// In fr, this message translates to:
  /// **'Choisir la langue'**
  String get languageSheetTitle;

  /// No description provided for @languageAppLabel.
  ///
  /// In fr, this message translates to:
  /// **'Langue de l\'app'**
  String get languageAppLabel;

  /// No description provided for @languageVoiceLabel.
  ///
  /// In fr, this message translates to:
  /// **'Langue de la voix'**
  String get languageVoiceLabel;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'fr'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'fr':
      return AppLocalizationsFr();
  }

  throw FlutterError(
      'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
      'an issue with the localizations generation tool. Please file an issue '
      'on GitHub with a reproducible sample app and the gen-l10n configuration '
      'that was used.');
}
