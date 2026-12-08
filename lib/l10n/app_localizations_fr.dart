// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get appName => 'LUCIDE';

  @override
  String get homeWelcome => 'Un doute ? Regardons cela ensemble';

  @override
  String get homeWelcomeBack => 'Bon retour ! Prêt à regarder cela ensemble ?';

  @override
  String get verifyTitle => 'Vérifier une information';

  @override
  String get verifySubtitle => 'Un doute ? Regardons cela ensemble';

  @override
  String get verifyButton => 'Vérifier';

  @override
  String get exploreTitle => 'Explorer';

  @override
  String get exploreSubtitle => 'Découvrir des ressources';

  @override
  String get playTitle => 'Défis';

  @override
  String get playSubtitle => 'Entraînons-nous pendant deux minutes';

  @override
  String get tipLabel => 'Le saviez-vous ?';

  @override
  String get tipLearnMore => 'Découvrir pourquoi';

  @override
  String get tipFallback =>
      'Les émotions fortes dans un titre sont souvent un indice de manipulation.';

  @override
  String get importTitle => 'Que voulez-vous vérifier ?';

  @override
  String get importHint => 'Collez un lien ou un texte ici';

  @override
  String get importImageButton => 'Ou importer une image';

  @override
  String get analyzeButton => 'Analyser';

  @override
  String get analysisStep1 => 'Nous regardons la source...';

  @override
  String get analysisStep2 => 'Nous examinons les visages...';

  @override
  String get analysisStep3 => 'Nous vérifions le contexte...';

  @override
  String get analysisStep4 => 'Nous préparons ce que nous avons observé...';

  @override
  String get analysisWait =>
      'Cela demande un peu plus de temps, merci de patienter';

  @override
  String get analysisContent => 'Contenu à analyser';

  @override
  String get importImageSelected => 'Image sélectionnée pour l\'analyse';

  @override
  String get resultTitle => 'Qu\'avons-nous trouvé ?';

  @override
  String get resultShare => 'Partager à un proche';

  @override
  String get resultLearnMore => 'Comprendre davantage';

  @override
  String get resultTrySimilar => 'Essayer un exercice similaire';

  @override
  String get resultClose => 'Fermer';

  @override
  String get playHubTitle => 'Que voulez-vous apprendre ?';

  @override
  String get playHubStart => 'Commencer';

  @override
  String get resourcesTitle => 'Ressources';

  @override
  String get resourceLabel => 'Ressource';

  @override
  String get resourcesHeroTitle => 'Comprendre pour se protéger';

  @override
  String get resourcesHeroSubtitle =>
      'Des guides courts et pratiques pour décrypter le numérique au quotidien.';

  @override
  String get errorTitle => 'Ce n\'est pas encore tout à fait ça';

  @override
  String get errorMessage =>
      'Nous n\'avons pas pu regarder ce contenu. Vérifiez qu\'il s\'agit bien d\'une image, d\'un lien ou d\'un texte.';

  @override
  String get errorRetry => 'Essayer autrement';

  @override
  String get emptyTitle => 'Rien pour le moment';

  @override
  String get emptyMessage => 'Revenez un peu plus tard.';

  @override
  String get resultObservedLabel => 'Ce que LUCIDE a observé';

  @override
  String get shareLinkCopied => 'Lien de partage copié.';

  @override
  String get guidePractical => 'Guide pratique';

  @override
  String get putIntoPractice => 'Mettre en pratique';

  @override
  String get practiceDescription =>
      'Testez vos réflexes avec nos défis pratiques de 2 minutes.';

  @override
  String get launchChallenge => 'Lancer un défi';

  @override
  String get twoComplementaryPaths =>
      'Deux parcours complémentaires pour affûter vos réflexes.';

  @override
  String get exploreSubtitleShort =>
      'Guides courts pour comprendre et vous protéger.';

  @override
  String get browseLabel => 'Parcourir';

  @override
  String get whatYouWillWorkOn => 'Ce que vous allez travailler';

  @override
  String get skillImagesDeepfakes => 'Images & deepfakes';

  @override
  String get skillCognitiveBiases => 'Biais cognitifs';

  @override
  String get skillReliableSources => 'Sources fiables';

  @override
  String get skillResponsibleSharing => 'Partage responsable';

  @override
  String get articleNotFound => 'Article non trouvé.';

  @override
  String readingTime(Object minutes) {
    return '$minutes de lecture';
  }

  @override
  String get backLabel => 'Retour';

  @override
  String get challengeUnavailable => 'Aucun défi disponible';

  @override
  String challengeProgress(Object current, Object total) {
    return 'Défi $current sur $total';
  }

  @override
  String get fewMinutesPerDay =>
      'Quelques minutes par jour suffisent pour repérer les signaux d\'alerte.';

  @override
  String get challengeCorrectLabel => 'Bien vu !';

  @override
  String get challengeObserveLabel => 'À observer';

  @override
  String get challengeCorrectTitle => 'Excellente observation !';

  @override
  String get challengeReviewTitle => 'Regardons cela de plus près';

  @override
  String get challengeLearnMoreResources =>
      'En savoir plus dans les ressources';

  @override
  String get challengeFinishTraining => 'Terminer l\'entraînement';

  @override
  String get challengeContinue => 'Continuer';

  @override
  String articlesBadge(Object count) {
    return '$count articles';
  }

  @override
  String get verifyHelpText => 'Vérifiez une image, un lien ou une actualité.';

  @override
  String get learnMoreAboutMil => 'Apprenez en plus sur le MIL .';

  @override
  String get twoMinutesTraining => '2 min d\'entraînement.';

  @override
  String get facetSourceTitle => 'Source';

  @override
  String get facetSourceDescription =>
      'Le site qui publie cette information n\'est pas reconnu comme une source fiable.';

  @override
  String get facetImageTitle => 'Image';

  @override
  String get facetImageDescription =>
      'Les ombres et la lumière ne correspondent pas à une photo authentique.';

  @override
  String get facetContextTitle => 'Contexte';

  @override
  String get facetContextDescription =>
      'Cette information n\'apparaît dans aucun média établi.';

  @override
  String get facetObservedDescription =>
      'Plusieurs indices suggèrent que ce contenu a été modifié.';

  @override
  String get conclusionDefault =>
      'Cette information mérite d\'être vérifiée avec prudence.';

  @override
  String indicesObserved(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# indices observés',
      one: '# indice observé',
      zero: 'Aucun indice observé',
    );
    return '$_temp0';
  }

  @override
  String get lucideBreakdown =>
      'LUCIDE décortique le contenu en quatre dimensions.';

  @override
  String get inSummary => 'En résumé';

  @override
  String get whatsappTitle => 'LUCIDE Vérification';

  @override
  String get onlineLabel => 'En ligne';

  @override
  String get whatsappUserSampleMessage =>
      'Transfert d\'un message reçu :\n\"Regarde cette photo extraordinaire, un dragon dans le ciel à Paris !\" https://example.org/photo-dragon';

  @override
  String get whatsappAnalysisMessage =>
      '🔍 LUCIDE a analysé votre contenu :\n\n• Source : Inconnue / non vérifiable\n• Image : Incohérences de lumière majeures\n• Conclusion : Cette image a été générée par une IA.\n\nPrenez soin de vérifier avant de transférer à d\'autres proches !';

  @override
  String get whatsappInputHint => 'Transférez un message ou un lien...';

  @override
  String get sessionCompletedTitle => 'Bravo ! Session terminée';

  @override
  String get sessionSkillsIntro =>
      'Voici les réflexes et compétences que vous avez renforcés :';

  @override
  String get verificationAndCriticalThinking =>
      'Vérification et esprit critique';

  @override
  String get backToChallenges => 'Retour aux défis';

  @override
  String get resultHighBadge => 'Éléments rassurants';

  @override
  String get resultHighSubtitle => 'Voici ce que nous avons observé ensemble.';

  @override
  String get resultUncertainBadge => 'Prudence recommandée';

  @override
  String get resultUncertainSubtitle =>
      'Plusieurs indices méritent votre attention.';

  @override
  String get resultErrorBadge => 'Analyse incomplète';

  @override
  String get resultErrorSubtitle =>
      'Quelques indices restent difficiles à interpréter.';

  @override
  String get settingsTitle => 'Paramètres';

  @override
  String get languageSettingLabel => 'Langue';

  @override
  String get systemDefault => 'Système (par défaut)';

  @override
  String get languageFrench => 'Français';

  @override
  String get languageEnglish => 'Anglais';

  @override
  String get languageTooltip => 'Langue';

  @override
  String get languageSheetTitle => 'Choisir la langue';

  @override
  String get languageAppLabel => 'Langue de l\'app';

  @override
  String get languageVoiceLabel => 'Langue de la voix';
}
