#!/usr/bin/env dart
// ignore_for_file: avoid_print, dangling_library_doc_comments
/// Script de generation des assets JSON traduits — VERSION SELECTIVE.
///
/// Ne traduit QUE les champs textuels pertinents.
/// Les IDs, URLs, liens d'images, timestamps, etc. sont preserves.
///
/// A executer AVANT le build Flutter :
/// ```bash
/// dart run scripts/generate_translations.dart
/// ```
///
/// Options :
///   --skip-existing   : saute les fichiers deja traduits (existants dans le dossier cible)
///
/// Prerequis :
///   dart pub add http
///
/// **Rate limit** : 5 req/minute -> limite de 5 tentatives max en cas de 429.
/// **Optimisation batch** : tous les textes d'un fichier sont traduits en
/// UN SEUL appel API (envoi d'un tableau). Cela reduit drastiquement le
/// nombre de requetes (ex: 154 -> 1 par fichier et par langue cible).
/// Si l'API ne supporte pas le batch, un fallback automatique vers le mode
/// individuel est effectue.

import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;

// ---------------------------------------------------------------------------
// Configuration API
// ---------------------------------------------------------------------------
const String _apiBaseUrl = 'https://ronaldodev-api.hf.space';
final String _hfToken = Platform.environment['TTS_HF_TOKEN'] ?? '';
final String _apiKey = Platform.environment['TTS_API_KEY'] ?? '';

const String _sourceLang = 'fr';

/// Nombre maximal de tentatives en cas de rate limit (429).
const int _maxRetries = 5;

/// Langues cibles -> codes API de traduction.
const Map<String, String> _targetLanguages = {
  'fon': 'fon',
  'yoruba': 'yo',
};

// ---------------------------------------------------------------------------
// MAPPING DES CHAMPS A TRADUIRE
// ---------------------------------------------------------------------------
/// Pour chaque fichier JSON, liste les champs a traduire.
/// Les champs non listes sont COPIES TELS QUELS (pas de traduction).
///
/// Formats supportes :
///   - 'champ' : traduit ce champ s'il est une String
///   - 'champ.sousChamp' : traduit un sous-champ dans un objet
///   - '*' dans une liste : applique la regle a chaque element
///
/// Si un fichier n'est pas dans ce mapping, TOUT est traduit (comportement legacy).
const Map<String, List<String>> _fieldsToTranslate = {
  // Articles : titre, corps, resume. On ignore imageUrl, id, authorId, etc.
  'articles': [
    'title',
    'body',
    'summary',
    'excerpt',
  ],

  // Challenges : question, labels des options, indice, explication
  // On ignore id, correctOptionId, imageUrl, etc.
  'challenges': [
    'question',
    'indiceLabel',
    'explanation',
    'options.label',      // tradit le champ 'label' dans chaque objet de 'options'
    'options.description', // si vous avez des descriptions d'options
  ],

  // Tips : texte uniquement
  'tips': [
    'text',
    'title',
  ],

  // AnalysisResults : titre et description de chaque facet, conclusion
  'analysis_results': [
    'conclusion',
    'facets.title',       // tradit 'title' dans chaque objet de 'facets'
    'facets.description', // tradit 'description' dans chaque objet de 'facets'
  ],

  // Ajoutez ici vos autres fichiers...
  // 'users': ['bio', 'displayName'],
};

/// Champs a IGNORER globalement (jamais traduits, meme s'ils sont des String).
/// Utile pour les URLs, IDs, emails, etc. qui pourraient trainer dans des objets
/// imbriques non mappes.
const List<String> _globalIgnoreFields = [
  'id',
  '_id',
  'imageUrl',
  'thumbnailUrl',
  'coverUrl',
  'avatarUrl',
  'url',
  'link',
  'href',
  'email',
  'phone',
  'createdAt',
  'updatedAt',
  'publishedAt',
  'authorId',
  'categoryId',
  'correctOptionId',
  'difficulty',
  'points',
  'order',
  'type',
  'status',
  // Champs présents dans les JSON source mais non textuels
  'articleId',
  'readingTime',
  'illustrationAsset',
];

/// Extensions de fichiers a traiter (pour filtrer si vous avez des .json
/// annexes dans le dossier).
const List<String> _allowedExtensions = ['.json'];

// ---------------------------------------------------------------------------
// Headers API
// ---------------------------------------------------------------------------
Map<String, String> get _headers => {
      'Authorization': 'Bearer $_hfToken',
      'X-API-Key': _apiKey,
      'Content-Type': 'application/json',
    };

// ---------------------------------------------------------------------------
// Traduction d'un texte (mode individuel)
// ---------------------------------------------------------------------------
Future<String> translateText(
  String text,
  String toLang, {
  int retryCount = 0,
}) async {
  final body = jsonEncode({
    'text': text,
    'from_lang': _sourceLang,
    'to_lang': toLang,
    'save_to_cache': true,
  });

  late final http.Response response;
  try {
    response = await http.post(
      Uri.parse('$_apiBaseUrl/api/v1/translate'),
      headers: _headers,
      body: body,
    );
  } on SocketException catch (e) {
    // Erreur réseau (DNS, connexion) : possibilité que le Space soit en veille
    print('    ! Erreur reseau : $e');
    if (retryCount >= _maxRetries) {
      throw Exception('Erreur reseau persiste apres $_maxRetries tentatives pour : "$text"');
    }
    print('    -> Nouvelle tentative dans 10s...');
    await Future.delayed(const Duration(seconds: 10));
    return translateText(text, toLang, retryCount: retryCount + 1);
  } catch (e) {
    print('    ! Erreur inconnue : $e');
    if (retryCount >= _maxRetries) {
      throw Exception('Erreur persistante apres $_maxRetries tentatives pour : "$text"');
    }
    print('    -> Nouvelle tentative dans 10s...');
    await Future.delayed(const Duration(seconds: 10));
    return translateText(text, toLang, retryCount: retryCount + 1);
  }

  if (response.statusCode == 429) {
    print('    ! Rate limit. Attente 60s...');
    await Future.delayed(const Duration(seconds: 60));
    // Retry avec limite pour eviter les recursions infinies
    if (retryCount >= _maxRetries) {
      throw Exception('Rate limit persiste apres $_maxRetries tentatives pour : "$text"');
    }
    return translateText(text, toLang, retryCount: retryCount + 1);
  }

  if (response.statusCode != 200) {
    throw Exception('HTTP ${response.statusCode} : ${response.body}');
  }

  final jsonBody = jsonDecode(response.body) as Map<String, dynamic>;
  if (jsonBody['success'] != true) {
    throw Exception('API error : ${jsonBody['error']}');
  }

  final data = jsonBody['data'] as Map<String, dynamic>;
  return data['text'] as String;
}

// ---------------------------------------------------------------------------
// Traduction par lots (BATCH) — OPTIMISATION PRINCIPALE
// ---------------------------------------------------------------------------

/// Envoie UNE liste de textes dans un SEUL appel API.
///
/// La plupart des APIs de traduction supportent l'envoi d'un tableau
/// dans le champ `text`. Si votre API ne supporte que les chaînes simples,
/// cette fonction bascule automatiquement en mode individuel.
Future<List<String>> translateBatch(
  List<String> texts,
  String toLang, {
  int retryCount = 0,
}) async {
  if (texts.isEmpty) return [];

  final body = jsonEncode({
    'text': texts,
    'from_lang': _sourceLang,
    'to_lang': toLang,
    'save_to_cache': true,
  });

  late final http.Response response;
  try {
    response = await http.post(
      Uri.parse('$_apiBaseUrl/api/v1/translate'),
      headers: _headers,
      body: body,
    );
  } on SocketException catch (e) {
    // Erreur réseau (DNS, connexion, etc.) : on tente le fallback individuel
    print('    ! Erreur reseau : $e');
    print('    ! Tentative de fallback en mode individuel...');
    return _fallbackIndividualTranslation(texts, toLang);
  } catch (e) {
    // Toute autre erreur : on tente le fallback individuel
    print('    ! Erreur batch : $e');
    print('    ! Tentative de fallback en mode individuel...');
    return _fallbackIndividualTranslation(texts, toLang);
  }

  if (response.statusCode == 429) {
    print('    ! Rate limit. Attente 60s...');
    await Future.delayed(const Duration(seconds: 60));
    if (retryCount >= _maxRetries) {
      throw Exception('Rate limit persiste apres $_maxRetries tentatives.');
    }
    return translateBatch(texts, toLang, retryCount: retryCount + 1);
  }

  if (response.statusCode != 200) {
    // Si l'erreur est un rate limit (429), on gère au dessus.
    // Pour TOUTE AUTRE erreur (500, etc.), on suppose que le mode batch
    // n'est pas supporté ou qu'il y a un problème temporaire, et on
    // bascule en mode individuel (qui fonctionne normalement).
    print('    ! Erreur batch (HTTP ${response.statusCode}). Passage en mode individuel...');
    return _fallbackIndividualTranslation(texts, toLang);
  }

  final jsonBody = jsonDecode(response.body) as Map<String, dynamic>;
  if (jsonBody['success'] != true) {
    throw Exception('API error : ${jsonBody['error']}');
  }

  final data = jsonBody['data'] as Map<String, dynamic>;
  final translatedTexts = data['text'];

  // L'API peut renvoyer soit une liste, soit une chaîne unique (fallback)
  if (translatedTexts is List) {
    return translatedTexts.cast<String>();
  } else if (translatedTexts is String) {
    // L'API n'a pas traduit le tableau — on recommence en mode individuel
    print('    ! Batch non supporte par l\'API. Passage en mode individuel...');
    return _fallbackIndividualTranslation(texts, toLang);
  }
  throw Exception('Format de reponse inattendu : ${translatedTexts.runtimeType}');
}

/// Fallback : traduit chaque texte individuellement (si l'API ne supporte pas le batch).
Future<List<String>> _fallbackIndividualTranslation(
  List<String> texts,
  String toLang,
) async {
  final results = <String>[];
  for (final text in texts) {
    final preview = text.length > 50 ? '${text.substring(0, 50)}...' : text;
    print('    -> "$preview"');
    final translated = await translateText(text, toLang);
    await Future.delayed(const Duration(seconds: 13)); // Rate limit legacy
    results.add(translated);
  }
  return results;
}

// ---------------------------------------------------------------------------
// Collecte et reconstruction des textes traduisibles
// ---------------------------------------------------------------------------

/// Parcourt l'objet JSON et **collecte** tous les textes traduisibles
/// dans l'ordre d'apparition (comme un parcours en profondeur).
///
/// Le résultat est une liste ordonnée qui pourra être traduite en lot
/// et réinjectée via [reconstructTranslatedJson].
List<String> collectTranslatableStrings(
  dynamic value, {
  List<String>? allowedFields,
}) {
  if (value is String) {
    // Une chaîne non vide est toujours traduisible : la décision de
    // traduire ou non est prise au niveau du Map (champs autorisés / ignorés).
    if (value.trim().isEmpty) return [];
    return [value];
  }

  if (value is List) {
    final result = <String>[];
    for (final item in value) {
      result.addAll(collectTranslatableStrings(item, allowedFields: allowedFields));
    }
    return result;
  }

  if (value is Map) {
    final result = <String>[];
    final map = value as Map<String, dynamic>;

    for (final entry in map.entries) {
      final key = entry.key;
      final childValue = entry.value;

      if (_globalIgnoreFields.contains(key)) continue;

      if (allowedFields != null) {
        final directMatch = allowedFields.contains(key);
        final listSubField = allowedFields.any((f) => f.startsWith('$key.'));

        if (!directMatch && !listSubField) continue;

        if (directMatch) {
          result.addAll(collectTranslatableStrings(childValue, allowedFields: null));
        } else if (listSubField) {
          final prefix = '$key.';
          final subFields = allowedFields
              .where((f) => f.startsWith(prefix))
              .map((f) => f.substring(prefix.length))
              .toList();

          if (childValue is List) {
            for (final item in childValue) {
              if (item is Map<String, dynamic>) {
                result.addAll(collectTranslatableStrings(item, allowedFields: subFields));
              }
            }
          } else {
            result.addAll(collectTranslatableStrings(childValue, allowedFields: subFields));
          }
        }
      } else {
        result.addAll(collectTranslatableStrings(childValue, allowedFields: allowedFields));
      }
    }
    return result;
  }

  return [];
}

/// Reconstruit l'objet JSON en remplaçant chaque texte traduisible par
/// sa traduction provenant de [translations] (itérateur en ordre d'apparition).
///
/// Les champs non autorisés, les champs ignorés et les valeurs non-String
/// sont **preservés tels quels**.
dynamic reconstructTranslatedJson(
  dynamic value,
  Iterator<String> translations, {
  List<String>? allowedFields,
}) {
  if (value is String) {
    if (value.trim().isEmpty) return value;
    if (translations.moveNext()) return translations.current;
    return value;
  }

  if (value is List) {
    return value
        .map((item) => reconstructTranslatedJson(item, translations, allowedFields: allowedFields))
        .toList();
  }

  if (value is Map) {
    final result = <String, dynamic>{};
    final map = value as Map<String, dynamic>;

    for (final entry in map.entries) {
      final key = entry.key;
      final childValue = entry.value;

      if (_globalIgnoreFields.contains(key)) {
        result[key] = childValue;
        continue;
      }

      if (allowedFields != null) {
        final directMatch = allowedFields.contains(key);
        final listSubField = allowedFields.any((f) => f.startsWith('$key.'));

        if (!directMatch && !listSubField) {
          result[key] = childValue;
          continue;
        }

        if (directMatch) {
          result[key] = reconstructTranslatedJson(childValue, translations, allowedFields: null);
        } else if (listSubField) {
          final prefix = '$key.';
          final subFields = allowedFields
              .where((f) => f.startsWith(prefix))
              .map((f) => f.substring(prefix.length))
              .toList();

          if (childValue is List) {
            result[key] = childValue.map((item) {
              if (item is Map<String, dynamic>) {
                return reconstructTranslatedJson(item, translations, allowedFields: subFields);
              }
              return item;
            }).toList();
          } else {
            result[key] = reconstructTranslatedJson(childValue, translations, allowedFields: subFields);
          }
        }
      } else {
        result[key] = reconstructTranslatedJson(childValue, translations, allowedFields: allowedFields);
      }
    }
    return result;
  }

  return value;
}

// ---------------------------------------------------------------------------
// Traduction sélective par lots (BATCH)
// ---------------------------------------------------------------------------

/// Traduit un fichier JSON entier en UN SEUL appel API.
///
/// 1. Collecte tous les textes traduisibles
/// 2. Envoie le lot en une seule requête
/// 3. Reconstruit le JSON avec les traductions
dynamic translateFileBatch(
  dynamic sourceJson,
  String toLang, {
  List<String>? allowedFields,
}) async {
  // Étape 1 : collecte
  final stringsToTranslate = collectTranslatableStrings(
    sourceJson,
    allowedFields: allowedFields,
  );

  if (stringsToTranslate.isEmpty) {
    print('    Aucun texte a traduire.');
    return sourceJson;
  }

  print('    Textes a traduire : ${stringsToTranslate.length}');

  // Étape 2 : traduction en lot
  final translations = await translateBatch(stringsToTranslate, toLang);

  // Étape 3 : reconstruction
  final iterator = translations.iterator;
  return reconstructTranslatedJson(
    sourceJson,
    iterator,
    allowedFields: allowedFields,
  );
}

// ---------------------------------------------------------------------------
// Fonctions de traduction individuelle (legacy — gardées pour compatibilité)
// ---------------------------------------------------------------------------

/// Traduit un objet JSON en ne touchant que les champs autorisés.
dynamic translateObject(
  dynamic value,
  String toLang, {
  List<String>? allowedFields,
  String? parentKey,
}) async {
  // --- Cas 1 : String ---
  if (value is String) {
    return _translateString(value, toLang);
  }

  // --- Cas 2 : Liste ---
  if (value is List) {
    final result = <dynamic>[];
    for (final item in value) {
      result.add(await translateObject(item, toLang, allowedFields: allowedFields));
    }
    return result;
  }

  // --- Cas 3 : Objet (Map) ---
  if (value is Map) {
    final result = <String, dynamic>{};
    final map = value as Map<String, dynamic>;

    for (final entry in map.entries) {
      final key = entry.key;
      final childValue = entry.value;

      if (_globalIgnoreFields.contains(key)) {
        result[key] = childValue;
        continue;
      }

      if (allowedFields != null) {
        final directMatch = allowedFields.contains(key);
        final listSubField = allowedFields.any((f) => f.startsWith('$key.'));

        if (!directMatch && !listSubField) {
          result[key] = childValue;
          continue;
        }

        if (directMatch) {
          result[key] = await translateObject(childValue, toLang, allowedFields: null);
          continue;
        }

        if (listSubField) {
          final prefix = '$key.';
          final subFields = allowedFields
              .where((f) => f.startsWith(prefix))
              .map((f) => f.substring(prefix.length))
              .toList();

          if (childValue is List) {
            result[key] = await _translateListOfObjects(childValue, toLang, subFields);
          } else {
            result[key] = await translateObject(
              childValue,
              toLang,
              allowedFields: subFields,
            );
          }
          continue;
        }
      }

      result[key] = await translateObject(childValue, toLang, allowedFields: allowedFields);
    }
    return result;
  }

  // --- Cas 4 : Autre (int, bool, null...) ---
  return value;
}

/// Traduit une String si elle n'est pas vide.
Future<String> _translateString(String text, String toLang) async {
  if (text.trim().isEmpty) return text;
  final preview = text.length > 50 ? '${text.substring(0, 50)}...' : text;
  print('    -> "$preview"');
  final translated = await translateText(text, toLang);
  await Future.delayed(const Duration(seconds: 13)); // Rate limit
  return translated;
}

/// Traduit une liste d'objets en ne touchant que certains champs.
Future<List<dynamic>> _translateListOfObjects(
  List<dynamic> list,
  String toLang,
  List<String> subFields,
) async {
  final result = <dynamic>[];
  for (final item in list) {
    if (item is Map<String, dynamic>) {
      result.add(await translateObject(item, toLang, allowedFields: subFields));
    } else {
      result.add(item);
    }
  }
  return result;
}

// ---------------------------------------------------------------------------
// Main
// ---------------------------------------------------------------------------
Future<void> main(List<String> args) async {
  if (_hfToken.isEmpty || _apiKey.isEmpty) {
    stderr.writeln('Variables manquantes : TTS_HF_TOKEN et TTS_API_KEY (voir .env.example).');
    exit(64);
  }
  // --- Options de ligne de commande ---
  final skipExisting = args.contains('--skip-existing');
  if (skipExisting) {
    print('Mode : --skip-existing activé (fichiers existants sautés)');
    print('');
  }

  print('==============================================');
  print('  Generateur d\'assets traduits (SELECTIF)');
  print('==============================================');
  print('');
  print('Source  : assets/data/$_sourceLang/');
  print('Cibles  : ${_targetLanguages.keys.join(", ")}');
  print('');

  final sourceDir = Directory('assets/data/$_sourceLang');
  if (!sourceDir.existsSync()) {
    print('ERREUR : Dossier source introuvable : ${sourceDir.path}');
    print('         Creez-le et placez-y vos fichiers JSON.');
    exit(1);
  }

  // Liste les fichiers JSON dans le dossier source
  final files = sourceDir
      .listSync()
      .whereType<File>()
      .where((f) => _allowedExtensions.any((ext) => f.path.endsWith(ext)))
      .toList();

  if (files.isEmpty) {
    print('Aucun fichier JSON trouve dans ${sourceDir.path}');
    exit(1);
  }

  for (final sourceFile in files) {
    final fileName = sourceFile.uri.pathSegments.last;
    // Utilise une regex ancrée pour ne retirer QUE l'extension .json
    final baseName = fileName.replaceAll(RegExp(r'\.json$'), '');

    print('----------------------------------------------');
    print('Fichier : $fileName');

    // Determine les champs a traduire pour ce fichier
    final allowedFields = _fieldsToTranslate[baseName];
    if (allowedFields != null) {
      print('Champs traduits : ${allowedFields.join(", ")}');
    } else {
      print('AVERTISSEMENT : aucun mapping defini. TOUT sera traduit.');
      print('                Ajoutez "$baseName" dans _fieldsToTranslate.');
    }

    final sourceJson = jsonDecode(sourceFile.readAsStringSync());

    for (final entry in _targetLanguages.entries) {
      final targetLang = entry.key;
      final apiCode = entry.value;
      final targetDir = Directory('assets/data/$targetLang');
      targetDir.createSync(recursive: true);

      final targetFile = File('${targetDir.path}/$fileName');

      // Skip if file already exists and --skip-existing is set
      if (skipExisting && targetFile.existsSync()) {
        print('  ✓ Déjà traduit : ${targetFile.path} (sauté)');
        continue;
      }

      print('  Traduction en $targetLang (code API: $apiCode)...');
      final translatedJson = await translateFileBatch(
        sourceJson,
        apiCode,
        allowedFields: allowedFields,
      );

      targetFile.writeAsStringSync(
        const JsonEncoder.withIndent('  ').convert(translatedJson),
      );
      print('  Ecrit : ${targetFile.path}');
    }
    print('');
  }

  print('==============================================');
  print('Termine !');
  print('');
  print('N\'oubliez pas d\'ajouter dans pubspec.yaml :');
  print('');
  print('flutter:');
  print('  assets:');
  for (final lang in ['fr', ..._targetLanguages.keys]) {
    print('    - assets/data/$lang/');
  }
  print('');
  print('ASTUCE : Si un champ ne devrait pas etre traduit, ajoutez-le dans');
  print('         _globalIgnoreFields ou retirez-le du mapping.');
}
