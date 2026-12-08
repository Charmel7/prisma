import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:prisma/l10n/app_localizations.dart';
import 'config/routes.dart';
import 'presentation/providers/analysis_provider.dart';
import 'presentation/providers/challenge_provider.dart';
import 'presentation/providers/home_provider.dart';
import 'presentation/providers/locale_provider.dart';
import 'presentation/providers/tts_provider.dart';
import 'presentation/screens/analysis_screen.dart';
import 'presentation/screens/article_detail_screen.dart';
import 'presentation/screens/challenge_feedback_screen.dart';
import 'presentation/screens/challenge_session_screen.dart';
import 'presentation/screens/home_screen.dart';
import 'presentation/screens/play_hub_screen.dart';
import 'presentation/screens/resources_screen.dart';
import 'presentation/screens/result_screen.dart';
import 'presentation/screens/session_end_screen.dart';
import 'presentation/screens/splash_screen.dart';
import 'presentation/screens/whatsapp_mock_screen.dart';
import 'theme/app_theme.dart';

class PrismaApp extends StatelessWidget {
  const PrismaApp({super.key, this.ttsProvider, this.localeProvider});

  final TtsProvider? ttsProvider;
  final LocaleProvider? localeProvider;

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => HomeProvider()),
        ChangeNotifierProvider(create: (_) => AnalysisProvider()),
        ChangeNotifierProvider(create: (_) => ChallengeProvider()),
        if (ttsProvider != null)
          ChangeNotifierProvider.value(value: ttsProvider),
        if (localeProvider != null)
          ChangeNotifierProvider.value(value: localeProvider),
      ],
      child: Consumer<LocaleProvider>(
        builder: (context, localeProvider, _) {
          final uiLanguage = localeProvider.uiLanguage;
          return MaterialApp(
            title: 'LUCIDE',
            debugShowCheckedModeBanner: false,
            theme: AppTheme.lightTheme,
            initialRoute: Routes.splash,
            supportedLocales: const [
              Locale('fr'),
              Locale('en'),
            ],
            localizationsDelegates: const [
              AppLocalizations.delegate,
              GlobalMaterialLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
            ],
            locale: Locale(uiLanguage),
            localeResolutionCallback: (locale, supportedLocales) {
              if (locale == null) return null;
              if (supportedLocales.contains(locale)) return locale;
              if (locale.languageCode == 'fon') {
                return const Locale('fr');
              }
              return null;
            },
            routes: {
              Routes.splash: (_) => const SplashScreen(),
              Routes.home: (_) => const HomeScreen(),
              Routes.analysis: (_) => const AnalysisScreen(),
              Routes.result: (_) => const ResultScreen(),
              Routes.play: (_) => const PlayHubScreen(),
              Routes.challengeSession: (_) => const ChallengeSessionScreen(),
              Routes.challengeFeedback: (_) => const ChallengeFeedbackScreen(),
              Routes.sessionEnd: (_) => const SessionEndScreen(),
              Routes.resources: (_) => const ResourcesScreen(),
              Routes.articleDetail: (_) => const ArticleDetailScreen(),
              Routes.whatsAppMock: (_) => const WhatsAppMockScreen(),
            },
          );
        },
      ),
    );
  }
}