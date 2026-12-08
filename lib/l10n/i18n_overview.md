# i18n Overview

This app currently supports French and English.

## Current setup

- `lib/l10n/app_fr.arb` contains the French source strings.
- `lib/l10n/app_en.arb` contains the English translations.
- Flutter generates `AppLocalizations` from those ARB files.
- Widgets read text through `AppLocalizations.of(context)`.
- `lib/config/app_config.dart` reads `APP_LOCALE` from `--dart-define`.
- `lib/app.dart` wires localization into `MaterialApp` with a fixed locale:
  - `locale: Locale(AppConfig.locale)`
  - `supportedLocales: [Locale('fr'), Locale('en')]`
  - `localizationsDelegates`

## How the language changes

1. The app starts with the build-time locale from `APP_LOCALE`.
2. `AppLocalizations` serves the matching strings (`fr` or `en`).
3. There is no runtime locale switching during the hackathon build.

## Runtime change

- Runtime locale switching helpers remain only as compatibility shims.
- The selected code is now compile-time only, so all non-widget code can rely on `AppConfig.locale`.

## JSON assets

- `lib/data/services/local_json_loader.dart` loads local JSON files.
- When the active language is English, it tries the matching `_en.json` file first.
- If that localized file is missing, it falls back to the default JSON file.

## Files involved

- `lib/config/app_config.dart`
- `lib/app.dart`
- `lib/app_locale.dart`
- `lib/core/locale_state.dart`
- `lib/data/services/local_json_loader.dart`
- `lib/l10n/app_fr.arb`
- `lib/l10n/app_en.arb`

## Current state

- French is the default build target.
- English is available as a separate build target.
- JSON loading follows the build locale, so there is no runtime FR/EN mixing in the hackathon build.