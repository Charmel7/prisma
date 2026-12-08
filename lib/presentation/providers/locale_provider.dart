import 'package:flutter/foundation.dart';
import 'package:prisma/core/locale_state.dart';
import 'package:prisma/core/tts/tts_config.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Gestionnaire d'état pour la langue de l'interface (UI).
///
/// Sauvegarde le choix dans SharedPreferences et notifie les écouteurs
/// afin que le MaterialApp reconfigure sa locale dynamiquement.
///
/// Supporte FR et EN uniquement.
class LocaleProvider extends ChangeNotifier {
  LocaleProvider();

  String _uiLanguage = TtsConfig.defaultUiLanguage;

  String get uiLanguage => _uiLanguage;

  /// Charge la langue UI depuis SharedPreferences (appelée au démarrage).
  static Future<LocaleProvider> createAndLoad() async {
    final prefs = await SharedPreferences.getInstance();
    final saved = prefs.getString(TtsConfig.spUiLanguageKey);
    final provider = LocaleProvider();
    if (saved != null && TtsConfig.uiLanguages.contains(saved)) {
      provider._uiLanguage = saved;
    }
    // Mettre à jour l'état global pour les services hors widget tree.
    LocaleState.currentLocale = provider._uiLanguage;
    return provider;
  }

  /// Change la langue de l'interface et persiste le choix.
  Future<void> setUiLanguage(String languageCode) async {
    if (languageCode == _uiLanguage) return;
    if (!TtsConfig.uiLanguages.contains(languageCode)) return;

    _uiLanguage = languageCode;
    // Mettre à jour l'état global pour les services hors widget tree.
    LocaleState.currentLocale = languageCode;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(TtsConfig.spUiLanguageKey, languageCode);
    notifyListeners();
  }

  /// Indique si la langue donnée est actuellement sélectionnée.
  bool isUiLanguageSelected(String languageCode) =>
      _uiLanguage == languageCode;
}