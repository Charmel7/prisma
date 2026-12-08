# Script de traduction selective — Documentation

## Probleme resolu

Le script V1 traduisait **tout** le JSON, y compris :
- Les URLs d'images (`imageUrl`, `thumbnailUrl`)
- Les IDs (`id`, `authorId`, `correctOptionId`)
- Les timestamps (`createdAt`, `updatedAt`)
- Les nombres et booleens convertis en String par erreur

La V2 ne traduit **que les champs textuels que vous autorisez**.

---

## Comment configurer les champs a traduire

Dans `scripts/generate_translations.dart`, modifiez la constante
`_fieldsToTranslate` :

```dart
const Map<String, List<String>> _fieldsToTranslate = {
  // Pour 'articles.json' :
  'articles': [
    'title',    // traduit
    'body',     // traduit
    'summary',  // traduit
    // 'imageUrl' n'est PAS liste => ignore
  ],

   // Pour 'challenges.json' :
   'challenges': [
     'question',
     'indiceLabel',
     'explanation',
     'options.label',   // traduit 'label' dans CHAQUE objet de la liste 'options'
   ],
};
```

>  **Note** : Le champ `hint` a été retiré du mapping `challenges` car il n’est pas
>  présent dans les fichiers JSON source actuels.

### Syntaxe des champs

| Syntaxe | Exemple | Signification |
|---------|---------|---------------|
| `champ` | `'title'` | Traduit le champ `title` |
| `liste.champ` | `'options.label'` | Dans chaque objet de la liste `options`, traduit `label` |
| (absent) | — | Champ copie tel quel, jamais traduit |

---

## Champs globalement ignores

La liste `_globalIgnoreFields` contient les champs ignores partout :

```dart
const List<String> _globalIgnoreFields = [
   'id', 'imageUrl', 'thumbnailUrl', 'url', 'email',
   'createdAt', 'updatedAt', 'authorId', 'correctOptionId',
   'articleId', 'readingTime', 'illustrationAsset',
   // ...
];
```

**Ajoutez-y vos champs sensibles** si vous en avez d'autres.

---

## Exemple concret

### JSON source (articles.json)

```json
[
  {
    "id": "art_001",
    "title": "Comment detecter une infox",
    "body": "Voici les etapes...",
    "imageUrl": "https://cdn.example.com/img1.png",
    "authorId": "user_42",
    "createdAt": "2024-01-15T10:00:00Z"
  }
]
```

### Resultat (articles_fon.json)

```json
[
  {
    "id": "art_001",
    "title": "Nusɛn wɛ mí na xɔ̀ kplé ɖé dó...",
    "body": "Nusɛn wɛ yi ɖé dó...",
    "imageUrl": "https://cdn.example.com/img1.png",
    "authorId": "user_42",
    "createdAt": "2024-01-15T10:00:00Z"
  }
]
```

→ `title` et `body` sont traduits. `id`, `imageUrl`, `authorId`, `createdAt`
  sont preserves.

---

## Adapter a vos modeles

Si vos fichiers JSON ont des noms differents ou des champs supplementaires :

1. **Renommez la cle dans `_fieldsToTranslate`** pour matcher le nom de fichier
   (sans l'extension `.json`).
2. **Ajoutez les champs textuels** a traduire.
3. **Ajoutez les champs sensibles** dans `_globalIgnoreFields`.

---

## Optimisation par lots (BATCH)

Le script utilise **l'optimisation par lots** comme méthode principale :

1. **`collectTranslatableStrings()`** — parcourt le JSON et récupère tous les textes à traduire dans l'ordre d'apparition
2. **`translateBatch()`** — envoie **tous les textes en un seul appel API** (envoi d'un tableau dans le champ `text`)
3. **`reconstructTranslatedJson()`** — réinjecte les traductions dans la structure JSON

### Fallback automatique

Si l'API ne supporte pas le mode batch (erreur 500, erreur réseau, etc.), le script **basculera automatiquement** en mode traduction individuelle grâce à `_fallbackIndividualTranslation()`. Aucune intervention manuelle n'est nécessaire.

### Estimation des appels API

| Mode | Appels API | Temps estimé |
|---|---|---|
| Batch (recommandé) | 8 (4 fichiers × 2 langues) | ~2 min |
| Individuel (fallback) | 308 (154 textes × 2 langues) | ~1h10 |

---

## Execution

```bash
# 1. Placez vos JSON source dans assets/data/fr/
# 2. Lancez le script
dart run scripts/generate_translations.dart

# 3. Verifiez les fichiers generes dans assets/data/fon/ et assets/data/yoruba/
# 4. Ajoutez les chemins dans pubspec.yaml
```

### Options

| Option | Description |
|---|---|
| `--skip-existing` | Saute les fichiers déjà traduits (existants dans le dossier cible). Utile pour relancer le script après un échec partiel. |

```bash
# Relance en sautant les fichiers deja traduits
dart run scripts/generate_translations.dart --skip-existing
```
