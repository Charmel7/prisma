# Audit du dépôt (13 déc. 2026)

## Secrets détectés — à révoquer

Les valeurs ne sont volontairement pas recopiées ici.

| Chemin | Nature | Traitement |
|---|---|---|
| `lib/core/tts/tts_config.dart` | Token Hugging Face et clé d'API TTS compilés dans l'app | **À traiter** : à remplacer par un appel via un backend (`lucide-api`) qui garde les clés côté serveur |
| `scripts/generate_translations.dart` | Idem | Corrigé dans cette PR : lecture depuis `TTS_HF_TOKEN` et `TTS_API_KEY` |
| `scripts/test_tts_timing.dart` | Idem | Corrigé dans cette PR |
| `prisma_tts_v2/scripts/generate_translations.dart` | Idem | **Non modifié** (archive à ne pas toucher sans vérification) |

Les clés sont dans l'historique Git depuis le commit `bf7b231`. Le dépôt est public : révoquer le token et régénérer la clé, quoi qu'il arrive dans le code.

Autre point : le `projectId` du TTS et l'URL du service sont dans `tts_config.dart`. Ce ne sont pas des secrets, mais ils identifient le service.

## Autres vérifications

- Aucun fichier `.env`, keystore, `google-services.json` ou clé privée suivi par Git.
- Aucun motif de clé Google, AWS, GitHub, Slack ou clé privée PEM dans l'historique (4 commits).

## Racine du dépôt

| Élément | Rôle |
|---|---|
| `lib/`, `test/` | Code et tests de l'app |
| `android/ ios/ linux/ macos/ web/ windows/` | Hôtes Flutter |
| `assets/` | `data/` et `json/` (contenu), `fonts/`, `icons/`, `illustrations/` |
| `scripts/` | Scripts Dart et Python (traductions, test TTS, icônes) |
| `tools/` | Utilitaires Python (export de traductions, nettoyage de SVG) |
| `prisma_tts_v2/` | Archive de migration du module TTS |
| `docs/` | Identité visuelle, stratégie de communication, `produit/` |

## Non vérifié

- `flutter analyze` et `flutter test` n'ont pas pu être lancés : Flutter n'est pas installé dans l'environnement de cette session. La CI ajoutée les lancera sur la PR.
