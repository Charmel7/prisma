import 'package:flutter/widgets.dart';

import 'config/app_config.dart';

/// Small helper to change the app locale from other widgets without
/// creating a tight circular dependency on `app.dart` internals.
class AppLocale {
  /// Set the app locale override. Pass `null` to clear and use system.
  // ignore: unused_parameter
  static Future<void> setLocale(BuildContext context, String? code) async {
    // TODO(hackathon): re-enable runtime switching post-submission if needed.
    // Locale is build-time only during the hackathon.
    return Future<void>.value();
  }

  /// Returns the override language code if set, otherwise null.
  // ignore: unused_parameter
  static String? getOverrideLocaleCode(BuildContext context) {
    // TODO(hackathon): re-enable runtime switching post-submission if needed.
    return AppConfig.locale == 'en' ? 'en' : null;
  }
}
