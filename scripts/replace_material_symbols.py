import os
import re

# Mapping des icônes Material Symbols vers Material standard
ICON_MAPPING = {
    'Symbols.arrow_back': 'Icons.arrow_back',
    'Symbols.sports_esports': 'Icons.sports_esports',
    'Symbols.article': 'Icons.article',
    'Symbols.image_search': 'Icons.image_search',
    'Symbols.psychology': 'Icons.psychology',
    'Symbols.verified_user': 'Icons.verified_user',
    'Symbols.share': 'Icons.share',
    'Symbols.lightbulb': 'Icons.lightbulb',
    'Symbols.arrow_forward': 'Icons.arrow_forward',
    'Symbols.public': 'Icons.public',
    'Symbols.check_circle': 'Icons.check_circle',
    'Symbols.error': 'Icons.error',
    'Symbols.auto_awesome': 'Icons.auto_awesome',
    'Symbols.schedule': 'Icons.schedule',
    'Symbols.link': 'Icons.link',
    'Symbols.warning': 'Icons.warning',
    'Symbols.close': 'Icons.close',
    'Symbols.search': 'Icons.search',
    'Symbols.fact_check': 'Icons.fact_check',
    'Symbols.record_voice_over': 'Icons.record_voice_over',
    'Symbols.verified': 'Icons.verified',
    'Symbols.error_outline': 'Icons.error_outline',
    'Symbols.shield': 'Icons.shield',
    'Symbols.sentiment_satisfied': 'Icons.sentiment_satisfied',
    'Symbols.attach_file': 'Icons.attach_file',
    'Symbols.mic': 'Icons.mic',
    'Symbols.image': 'Icons.image',
}

# Liste des fichiers à modifier
files_to_modify = [
    'lib/presentation/screens/challenge_session_screen.dart',
    'lib/presentation/widgets/tts/language_selector.dart',
    'lib/presentation/screens/whatsapp_mock_screen.dart',
    'lib/presentation/screens/challenge_feedback_screen.dart',
    'lib/presentation/widgets/design_system/article_body_parser.dart',
    'lib/presentation/widgets/design_system/article_card.dart',
    'lib/presentation/screens/resources_screen.dart',
    'lib/presentation/screens/session_end_screen.dart',
    'lib/presentation/screens/article_detail_screen.dart',
    'lib/presentation/screens/import_sheet.dart',
    'lib/presentation/widgets/design_system/error_state.dart',
    'lib/presentation/widgets/design_system/prisma_input.dart',
    'lib/presentation/screens/result_screen.dart',
    'lib/presentation/widgets/design_system/tip_card.dart',
    'lib/presentation/screens/home_screen.dart',
    'lib/presentation/widgets/screen_specific/result_action_bar.dart',
]

for filepath in files_to_modify:
    if not os.path.exists(filepath):
        print(f"Fichier non trouvé: {filepath}")
        continue
    
    with open(filepath, 'r', encoding='utf-8') as f:
        content = f.read()
    
    # Supprimer l'import material_symbols_icons
    content = re.sub(
        r"import 'package:material_symbols_icons/material_symbols_icons.dart';\n?",
        "",
        content
    )
    
    # Remplacer les icônes
    for old_icon, new_icon in ICON_MAPPING.items():
        content = re.sub(
            r'\b' + re.escape(old_icon) + r'\b',
            new_icon,
            content
        )
    
    with open(filepath, 'w', encoding='utf-8') as f:
        f.write(content)
    
    print(f"✓ Modifié: {filepath}")

print("\nTous les fichiers ont été traités.")