# Migration V1 -> V2 (Cache + Assets traduits)

Ce guide suppose que vous avez deja integre le module TTS V1.

---

## 1. Dependances supplementaires

Dans `pubspec.yaml` :

```yaml
dependencies:
  path_provider: ^2.1.2
  crypto: ^3.0.3

flutter:
  assets:
    - assets/data/fr/
    - assets/data/fon/
    - assets/data/yoruba/
```

Puis :
```bash
flutter pub get
```

---

## 2. Remplacer les fichiers existants

Copiez les fichiers **modifies** du ZIP pour ecraser ceux de la V1 :

| Fichier V1 | Action |
|---|---|
| `lib/core/tts/langues_api_tts_service.dart` | **Remplacer** (expose `fetchAudioBytes`) |
| `lib/core/tts/tts_config.dart` | **Remplacer** (ajout chemins assets) |
| `lib/core/tts/speakable_extensions.dart` | **Remplacer** (ajout helper `MapSpeakable`) |
| `lib/providers/tts_provider.dart` | **Remplacer** (utilise `CachedLanguesApiTtsService`) |

---

## 3. Ajouter les nouveaux fichiers

Copiez ces fichiers **nouveaux** dans votre projet :

```
lib/core/tts/
  ├── audio_cache_service.dart          (NOUVEAU)
  ├── cached_langues_api_tts_service.dart (NOUVEAU)
  └── translated_asset_loader.dart      (NOUVEAU)

scripts/
  └── generate_translations.dart        (NOUVEAU)
```

---

## 4. Generer les assets traduits (avant le build)

### 4.1 Preparer les dossiers

```
assets/
└── data/
    └── fr/
        ├── articles.json
        ├── challenges.json
        ├── tips.json
        └── analysis_results.json   <- vos fichiers source en francais
```

### 4.2 Executer le script

```bash
# Depuis la racine du projet Flutter
dart scripts/generate_translations.dart
```

Le script va creer automatiquement :

```
assets/data/fon/
assets/data/yoruba/
```

> Le script respecte le rate limit (5 req/min). Soyez patient.

### 4.3 Verifier pubspec.yaml

Assurez-vous que les nouveaux dossiers sont bien dans `assets:`.

---

## 5. Charger les contenus traduits dans vos ecrans

**Avant (V1)** :
```dart
// Vous chargez toujours le meme JSON
final articles = await loadArticles(); // articles.json
```

**Apres (V2)** :
```dart
import 'core/tts/translated_asset_loader.dart';

// Dans un ecran qui ecoute la langue TTS :
final lang = context.watch<TtsProvider>().selectedLanguage;
final rawList = await TranslatedAssetLoader.loadArticles(lang);
final articles = rawList.map((e) => Article.fromJson(e)).toList();
```

Ou, si vous preferez garder votre logique de chargement actuelle et juste
changer le chemin d'asset selon la langue :

```dart
String assetPath(String baseName) {
  final lang = context.read<TtsProvider>().selectedLanguage;
  return 'assets/data/$lang/$baseName.json';
}
```

---

## 6. Comment ca marche maintenant ?

| Etape | Avant (V1) | Apres (V2) |
|---|---|---|
| **Texte** | Traduit a la volee (API a chaque clic) | Deja traduit dans les assets |
| **Audio** | Appel API TTS a chaque clic | Cache disque -> 1er appel API, puis offline |
| **Rate limit** | Risque de blocage | Aucun risque (texte pre-traduit, audio cache) |
| **Offline** | Non | Oui (apres le 1er play de chaque segment) |

---

## 7. Depannage

### `BytesSource` introuvable
Verifiez que `audioplayers` est bien en `^6.0.0` minimum.

### Cache audio trop gros
Supprimez-le via :
```dart
await AudioCacheService().clear();
```

### Script de traduction bloque en 429
Le script gere automatiquement le rate limit (attente 60s). Ne l'interrompez pas.

### Assets non trouves
Verifiez que `pubspec.yaml` contient bien les chemins `assets/data/.../` et
relancez `flutter pub get`.

---

## Resume des gains

- Textes : offline immediat (assets pre-traduits)
- Audio : offline progressif (cache disque)
- API : utilisee uniquement pour le TTS, jamais pour la traduction au runtime
- Rate limit : plus de risque de blocage
