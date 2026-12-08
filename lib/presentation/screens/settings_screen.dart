import 'package:flutter/material.dart';
import 'package:prisma/l10n/app_localizations.dart';
import 'package:prisma/app_locale.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  String? _selection; // 'system', 'fr', 'en'

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final override = AppLocale.getOverrideLocaleCode(context);
    setState(() {
      _selection = override == null ? 'system' : override;
    });
  }

  void _onSelect(String? value) async {
    if (value == null) return;
    setState(() => _selection = value);
    if (value == 'system') {
      await AppLocale.setLocale(context, null);
    } else {
      await AppLocale.setLocale(context, value);
    }
  }

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    return Scaffold(
      appBar: AppBar(
        title: Text(loc.settingsTitle),
      ),
      body: ListView(
        children: [
          ListTile(
            title: Text(loc.languageSettingLabel),
          ),
          RadioListTile<String>(
            value: 'system',
            groupValue: _selection,
            onChanged: _onSelect,
            title: Text(loc.systemDefault),
          ),
          RadioListTile<String>(
            value: 'fr',
            groupValue: _selection,
            onChanged: _onSelect,
            title: Text(loc.languageFrench),
          ),
          RadioListTile<String>(
            value: 'en',
            groupValue: _selection,
            onChanged: _onSelect,
            title: Text(loc.languageEnglish),
          ),
        ],
      ),
    );
  }
}
