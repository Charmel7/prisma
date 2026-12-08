import 'package:flutter/material.dart';
import 'app.dart';
import 'config/app_config.dart';
import 'core/tts/tts_config.dart';
import 'presentation/providers/locale_provider.dart';
import 'presentation/providers/tts_provider.dart';

// Build modes:
// flutter build apk --dart-define=APP_LOCALE=fr
// flutter build apk --dart-define=APP_LOCALE=en --release
Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialise la langue source depuis AppConfig
  TtsConfig.init(appLocale: AppConfig.locale);

  // Crée et initialise le provider TTS
  final ttsProvider = TtsProvider();
  await ttsProvider.init();

  // Crée et charge le provider de langue UI depuis SharedPreferences
  final localeProvider = await LocaleProvider.createAndLoad();

  runApp(PrismaApp(
    ttsProvider: ttsProvider,
    localeProvider: localeProvider,
  ));
}