# Data Models Overview

This file groups the main data models used by the app in one place.

## 1. `Article`

Source: `article.dart`

Purpose:
- Represents a pedagogical MIL article shown in the resources and detail screens.

Fields:
- `id`: unique article identifier.
- `title`: display title.
- `summary`: short preview text.
- `readingTime`: human-readable reading duration.
- `body`: full article content.
- `illustrationAsset`: optional custom illustration asset path.

Notes:
- `resolvedIllustrationAsset` falls back to the shared illustration mapping when the JSON does not define one.

Example JSON:
```json
{
  "id": "article_fact_checking",
  "title": "Vérifier une source",
  "summary": "Avant de partager, vérifiez qui parle et d'où vient l'information.",
  "readingTime": "3 min",
  "body": "Une source fiable est identifiable...",
  "illustrationAsset": "assets/illustrations/fact_checking.svg"
}
```

## 2. `Tip`

Source: `tip.dart`

Purpose:
- Represents the educational tip shown on the Home screen.

Fields:
- `id`: unique tip identifier.
- `text`: main tip text.
- `articleId`: optional link to a related article.

Notes:
- This model is intentionally small and can be null-safe for `text` when a fallback is needed.

Example JSON:
```json
{
  "id": "tip_001",
  "text": "Une image peut être vraie... mais sortie de son contexte.",
  "articleId": "article_fact_checking"
}
```

## 3. `Facet`

Source: `facet.dart`

Purpose:
- Represents one observed analysis facet in the result view.

Fields:
- `icon`: icon name or asset key.
- `title`: facet label.
- `description`: explanation text.

Example JSON:
```json
{
  "icon": "source",
  "title": "Source",
  "description": "Identifier l'origine du contenu et l'auteur."
}
```

## 4. `AnalysisResult`

Source: `analysis_result.dart`

Purpose:
- Holds the full simulated analysis output.

Fields:
- `id`: unique result identifier.
- `facets`: list of `Facet` entries.
- `conclusion`: final plain-language conclusion.
- `confidence`: analysis confidence level.

Related enum:
- `AnalysisConfidence` with values:
  - `high`
  - `uncertain`
  - `error`

Notes:
- JSON confidence strings are mapped to the enum through `_confidenceFromString`.

Example JSON:
```json
{
  "id": "analysis_001",
  "facets": [
    {
      "icon": "source",
      "title": "Source",
      "description": "Identifier l'origine du contenu."
    },
    {
      "icon": "context",
      "title": "Contexte",
      "description": "Vérifier quand et où l'information a été publiée."
    }
  ],
  "conclusion": "Le contenu mérite une vérification complémentaire avant partage.",
  "confidence": "uncertain"
}
```

## 5. `ChallengeOption`

Source: `challenge.dart`

Purpose:
- Represents one answer option in a challenge question.

Fields:
- `id`: option identifier.
- `label`: visible answer text.

Example JSON:
```json
{
  "id": "a",
  "label": "Oui, c'est forcément vrai."
}
```

## 6. `Challenge`

Source: `challenge.dart`

Purpose:
- Represents a single MIL quiz question.

Fields:
- `id`: unique challenge identifier.
- `question`: question text.
- `options`: list of `ChallengeOption` entries.
- `correctOptionId`: identifier of the correct answer.
- `explanation`: feedback shown after answering.
- `indiceLabel`: label of the targeted MIL skill.
- `articleId`: optional related article.
- `illustrationAsset`: optional illustration asset.

Example JSON:
```json
{
  "id": "challenge_001",
  "question": "Que faut-il vérifier avant de partager cette information ?",
  "options": [
    {
      "id": "a",
      "label": "La source et la date de publication"
    },
    {
      "id": "b",
      "label": "Seulement le nombre de likes"
    }
  ],
  "correctOptionId": "a",
  "explanation": "La source et la date aident à évaluer la fiabilité.",
  "indiceLabel": "Vérifier une source",
  "articleId": "article_fact_checking",
  "illustrationAsset": "assets/illustrations/challenge.svg"
}
```

## 7. `ChallengeSession`

Source: `challenge.dart`

Purpose:
- Wraps an ordered list of challenges for a play session.

Fields:
- `challenges`: ordered list of `Challenge` instances.

Helpers:
- `length`: number of questions.
- `operator []`: access a challenge by index.

## 8. `UserProgress`

Source: `user_progress.dart`

Purpose:
- Stores in-memory user progression for the prototype.

Fields:
- `sessionsCompleted`: total completed sessions.
- `skillsPracticed`: list of practiced skill labels.

Example JSON:
```json
{
  "sessionsCompleted": 4,
  "skillsPracticed": ["Vérifier une source", "Identifier un contexte"]
}
```

Notes:
- Includes `copyWith(...)` for convenient immutable updates.

## Relationships

- `ChallengeSession` contains many `Challenge` objects.
- `Challenge` contains many `ChallengeOption` objects.
- `AnalysisResult` contains many `Facet` objects.
- `Tip` can point to an `Article` through `articleId`.
- `Article` may use a resolved illustration fallback through `ArticleIllustrations`.

## JSON-backed models

The following models are loaded from local JSON assets:
- `Article`
- `Tip`
- `Facet`
- `AnalysisResult`
- `Challenge`
- `ChallengeOption`

## Quick summary

- `Article`: long-form educational content.
- `Tip`: short home-screen advice.
- `Facet`: one visible analysis clue.
- `AnalysisResult`: full analysis output.
- `ChallengeOption`: one answer choice.
- `Challenge`: one quiz item.
- `ChallengeSession`: ordered quiz run.
- `UserProgress`: lightweight user stats.