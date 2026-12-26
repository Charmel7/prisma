# Lucide (dépôt `prisma`)

Application Flutter d'éducation aux médias et à l'information (MIL), pensée pour les seniors de 60 ans et plus et pour le lien entre générations. Projet lauréat du UNESCO Youth Hackathon 2026. Anciennement TrueLens, puis Prisma.

> **Stay lucid.** Verify Together. Learn Together.

Statut : en cours de développement. Les analyses et plusieurs repositories de données sont encore simulés (voir [Architecture](#architecture)).

## Prérequis

- Flutter (SDK compatible avec `pubspec.yaml`)
- Un émulateur ou un appareil Android/iOS, ou un navigateur pour le web

## Installation

```bash
git clone https://github.com/Charmel7/prisma.git
cd prisma
flutter pub get
flutter gen-l10n
flutter run --dart-define=APP_LOCALE=fr
```

`APP_LOCALE` accepte `fr` ou `en` (valeur par défaut : `en`).

## Tests et qualité

```bash
flutter analyze
flutter test
```

## Structure

| Dossier | Rôle |
|---|---|
| `lib/` | Code de l'application (présentation, données, TTS, thème, localisation) |
| `assets/` | Illustrations, icônes, polices, données JSON localisées |
| `scripts/` | Scripts Dart (génération de traductions, test TTS) |
| `tools/` | Utilitaires Python de maintenance des assets |
| `docs/` | Documentation produit, identité visuelle, stratégie |
| `prisma_tts_v2/` | Archive de migration du module TTS, **ne pas supprimer sans vérifier ses usages** |

## Architecture

Couches : écrans, providers (état UI), repositories, services locaux. Voir `docs/produit/` pour les spécifications et `docs/` pour l'identité visuelle.

## Configuration et secrets

Aucun secret n'est versionné. Copier `.env.example` et définir les variables dans votre environnement. Voir [SECURITY.md](SECURITY.md).

## Contribuer

Voir [CONTRIBUTING.md](CONTRIBUTING.md).

## Licence

À définir par l'équipe.
