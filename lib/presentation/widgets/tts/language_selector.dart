import 'package:flutter/material.dart';

import 'package:provider/provider.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/tts/tts_config.dart';
import '../../../l10n/app_localizations.dart';
import '../../providers/locale_provider.dart';
import '../../providers/tts_provider.dart';

/// Sélecteur de langue pour l'écran Home.
///
/// • Icône globe visible uniquement sur Home.
/// • Ouvre un bottom sheet avec deux sections indépendantes :
///   - Langue de l'interface (UI) : FR / EN
///   - Langue de la voix (TTS) : FR / FON / YORUBA
/// • Les deux choix sont sauvegardés indépendamment dans SharedPreferences.
/// • Disparaît automatiquement si le service TTS n'est pas disponible.
class LanguageSelector extends StatelessWidget {
  const LanguageSelector({super.key});

  static const double _globeSize = 24;

  @override
  Widget build(BuildContext context) {
    final ttsProvider = context.watch<TtsProvider>();
    final l10n = AppLocalizations.of(context)!;

    if (!ttsProvider.isAvailable) {
      return const SizedBox.shrink();
    }

    return IconButton(
      icon: const Icon(Icons.public, size: _globeSize),
      color: AppColors.textPrimary,
      tooltip: l10n.languageTooltip,
      onPressed: () => _showLanguageSheet(context),
    );
  }

  void _showLanguageSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => const _LanguageSheet(),
    );
  }
}

class _LanguageSheet extends StatelessWidget {
  const _LanguageSheet();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;
    final localeProvider = context.watch<LocaleProvider>();
    final ttsProvider = context.watch<TtsProvider>();
    final bottomInset = MediaQuery.of(context).viewInsets.bottom;

    return SafeArea(
      child: Container(
        margin: EdgeInsets.only(bottom: bottomInset),
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(24),
            topRight: Radius.circular(24),
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Poignée
            Container(
              margin: const EdgeInsets.only(top: 12, bottom: 8),
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: Colors.grey.shade300,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            // Titre
            Padding(
              padding: const EdgeInsets.only(bottom: 20),
              child: Text(
                l10n.languageSheetTitle,
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            // Section : Langue de l'interface
            _LanguageSection(
              title: l10n.languageAppLabel,
              options: TtsConfig.uiLanguages.map((code) {
                return _LanguageOption(
                  label: TtsConfig.uiLanguageLabels[code] ?? code.toUpperCase(),
                  isSelected: localeProvider.isUiLanguageSelected(code),
                  onTap: () => localeProvider.setUiLanguage(code),
                );
              }).toList(),
            ),
            const SizedBox(height: 24),
            // Section : Langue de la voix
            _LanguageSection(
              title: l10n.languageVoiceLabel,
              options: TtsConfig.availableLanguages.map((code) {
                return _LanguageOption(
                  label: TtsConfig.languageLabels[code] ?? code.toUpperCase(),
                  isSelected: ttsProvider.selectedVoiceLanguage == code,
                  onTap: () => ttsProvider.setVoiceLanguage(code),
                );
              }).toList(),
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}

class _LanguageSection extends StatelessWidget {
  const _LanguageSection({
    required this.title,
    required this.options,
  });

  final String title;
  final List<Widget> options;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: Theme.of(context).textTheme.labelMedium?.copyWith(
                  color: Colors.grey.shade600,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 0.5,
                ),
          ),
          const SizedBox(height: 4),
          ...options,
        ],
      ),
    );
  }
}

class _LanguageOption extends StatelessWidget {
  const _LanguageOption({
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final color = isSelected ? AppColors.primary : Colors.grey.shade800;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 4),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              label,
              style: TextStyle(
                color: color,
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
              ),
            ),
            if (isSelected)
              const Icon(
                Icons.check,
                color: AppColors.primary,
                size: 20,
              ),
          ],
        ),
      ),
    );
  }
}