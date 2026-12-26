# Contribuer à Lucide

## Flux de travail

1. Créer une issue ou en prendre une existante.
2. Créer une branche depuis `main` : `feat/…`, `fix/…`, `docs/…`, `content/…`, `chore/…`.
3. Faire des commits au format `type(portée): message`. Types : `feat`, `fix`, `docs`, `content`, `refactor`, `test`, `chore`.
4. Avant d'ouvrir la PR : `flutter analyze` et `flutter test` doivent passer.
5. Ouvrir une PR vers `main`. Une relecture est demandée avant fusion.

## Règles

- **Jamais de secret dans le dépôt** : clés, tokens, mots de passe. Utiliser des variables d'environnement (voir `.env.example`).
- Ne pas déplacer ni supprimer `prisma_tts_v2/` sans vérifier ses usages.
- Textes de l'interface : passer par les fichiers ARB (`lib/l10n/`), pas de chaîne en dur.
- Contenu MIL : toute information cite sa source. Pas de témoignage inventé, pas de marque réelle d'opérateur ou de banque dans les faux messages (mention « exemple fictif »).
- Respecter l'identité visuelle de `docs/Lucide_Identite_Visuelle.pdf`.
