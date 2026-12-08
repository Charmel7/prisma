import '../config/app_config.dart';

/// État global de la langue d'interface (UI) au runtime.
///
/// Sert de pont entre le [LocaleProvider] (runtime) et les services hors
/// widget tree (ex: [LocalJsonLoader]) qui doivent charger les assets JSON
/// localisés (`tips_en.json`, `articles_fr.json`, ...) selon la langue
/// sélectionnée par l'utilisateur à l'exécution.
class LocaleState {
  LocaleState._();

  /// Langue courante de l'interface. Initialisée avec le build-time
  /// [AppConfig.locale], puis mise à jour par [LocaleProvider].
  static String currentLocale = AppConfig.locale.toLowerCase() == 'en'
      ? 'en'
      : AppConfig.locale.toLowerCase();
}