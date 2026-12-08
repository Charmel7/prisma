import '../locale_state.dart';

/// Configuration globale du module TTS — Version 3 (cache + assets traduits + persistance).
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

  static String get defaultSourceLanguage {
    final locale = LocaleState.currentLocale.toLowerCase();
    // Les données anglais (assets/json/*_en.json) sont en français dans le build actuel.
    // Pour 'en', on garde 'fr' comme langue source pour la traduction TTS.
    if (locale == 'en') return 'fr';
    if (locale.isNotEmpty) return locale;
    return _appConfigLocale ?? 'fr';
  }
  static String defaultTargetLanguage = 'fr';

  static const List<String> availableLanguages = ['fr', 'fon', 'yoruba'];

  static const Map<String, String> languageLabels = {
    'fr': 'FR',
    'fon': 'FON',
    'yoruba': 'YORUBA',
  };

  /// Codes API de traduction (endpoint `/api/v1/translate`).
  static const Map<String, String> apiLanguageCodes = {
    'fr': 'fr',
    'fon': 'fon',
    'yoruba': 'yo',
  };

  /// Codes API TTS (endpoint `/api/v1/tts` — liste `/api/v1/voice/languages`).
  static const Map<String, String> apiTtsCodes = {
    'fr': 'fr',
    'fon': 'fon',
    'yoruba': 'yoruba',
  };

  /// Retourne le code API de traduction pour une langue interne.
  static String toApiCode(String lang) => apiLanguageCodes[lang] ?? lang;

  /// Retourne le code API TTS pour une langue interne.
  static String toApiTtsCode(String lang) => apiTtsCodes[lang] ?? lang;

  // -------------------------------------------------------------------------
  // Langue de l'interface (UI) — indépendante de la langue de la voix TTS
  // -------------------------------------------------------------------------

  /// Langues d'interface supportées (UI).
  static const List<String> uiLanguages = ['fr', 'en'];

  static const Map<String, String> uiLanguageLabels = {
    'fr': 'Français',
    'en': 'Anglais',
  };

  /// Valeur par défaut pour la langue UI (anglais au démarrage).
  static const String defaultUiLanguage = 'en';

  // -------------------------------------------------------------------------
  // Clés SharedPreferences
  // -------------------------------------------------------------------------

  static const String spUiLanguageKey = 'lucide_ui_language';
  static const String spVoiceLanguageKey = 'lucide_voice_language';
}