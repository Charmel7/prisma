/// Configuration globale du module TTS — Version 2 (cache + assets traduits).
class TtsConfig {
  static bool ttsEnabled = true;

  static const String apiBaseUrl = 'https://ronaldodev-api.hf.space';
  static const String hfAuthToken =
      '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';
  static const String apiKey =
      '4PqlHpzt5FOdCUimOe49D3R97l11l1VhPk7YWaOWo2c';
  static const String projectId = 'proj_927edb3456eebf84';

  /// Chemin de base dans les assets pour les contenus traduits.
  static const String assetsDataPath = 'assets/data';

  /// Langues pour lesquelles vous avez généré des assets JSON traduits.
  static const List<String> translatedAssetLanguages = ['fr', 'fon', 'yoruba'];

  static String? _appConfigLocale;

  static void init({String? appLocale}) {
    _appConfigLocale = appLocale;
  }

  static String get defaultSourceLanguage => _appConfigLocale ?? 'fr';
  static String defaultTargetLanguage = 'fr';

  static const List<String> availableLanguages = ['fr', 'fon', 'yoruba'];

  static const Map<String, String> languageLabels = {
    'fr': 'FR',
    'fon': 'FON',
    'yoruba': 'YORUBA',
  };

  static const Map<String, String> apiLanguageCodes = {
    'fr': 'fr',
    'fon': 'fon',
    'yoruba': 'yo',
  };

  static String toApiCode(String lang) => apiLanguageCodes[lang] ?? lang;
}
