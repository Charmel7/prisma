class AppConfig {
  AppConfig._();

  static const String locale = String.fromEnvironment(
    'APP_LOCALE',
    defaultValue: 'en',
  );
}