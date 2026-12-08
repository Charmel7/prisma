# FRONTEND_SPEC.md

## PRISMA — Specification Frontend Flutter

**Version** : 1.0  
**Date** : 2026-08-03  
**Scope** : Prototype MVP — UNESCO Youth Hackathon 2026  
**Plateforme** : Mobile uniquement (iOS / Android)  
**Framework** : Flutter 3.x — Material 3  
**Langage** : Dart  

---

## Table des matieres

1. [Vision du frontend](#1-vision-du-frontend)
2. [Architecture Flutter](#2-architecture-flutter)
3. [Theme](#3-theme)
4. [Design System](#4-design-system)
5. [Screen Specifications](#5-screen-specifications)
6. [Navigation](#6-navigation)
7. [Assets](#7-assets)
8. [Motion System](#8-motion-system)
9. [Accessibilite](#9-accessibilite)
10. [Fake Backend](#10-fake-backend)
11. [Conventions Flutter](#11-conventions-flutter)
12. [Roadmap technique](#12-roadmap-technique)

---

## 1. Vision du frontend

### 1.1 Objectifs techniques

- Livrer un prototype Flutter stable, fluide et fidèle au Design Bible en **4 semaines**.
- Prioriser la **lisibilite senior** : contrastes forts, typographie hyper-lisible, touch targets genereux, zero jargon technique.
- Garantir une **architecture extensible** : le prototype doit pouvoir accueillir un backend reel et de nouveaux ecrans sans reecriture.
- Maintenir une **coherence absolue** : chaque ecran, composant et transition doit etre previsible et reutilisable.
- Assurer une **experience offline-first** pour le MVP : tout le contenu pedagogique et les mock d'analyse sont embarques.

### 1.2 Contraintes

| Contrainte | Impact technique |
|---|---|
| Pas de Figma — maquettes validees via images generees | Le DS est la source de verite visuelle absolue. Aucune approximation toleree. |
| Equipe de 5 etudiants, 1 developpeur mobile | Scope fige, zero feature creep, documentation auto-suffisante. |
| Public senior 60+ | WCAG AA obligatoire, pas d'animations rapides, pas de micro-texte. |
| Prototype hackathon | Pas de backend reel, pas d'integration WhatsApp reelle, pas de CMS. |
| Mobile uniquement | Pas de responsive tablette/desktop. Cible : 360–414 dp de large. |
| Pas de dark mode | Light mode uniquement. Theme sommeil exclu du scope. |
| Pas de navigation persistante | Pas de BottomNavigationBar, pas de Drawer, pas de AppBar globale. |

### 1.3 Principes d'implementation

1. **Composant d'abord** : Aucun widget ne doit etre ecrit deux fois. Si un pattern visuel apparait deux fois, il devient un composant du Design System.
2. **Ecran = assemblage** : Un ecran ne contient que de la composition de composants et de la logique de navigation. Zero style inline.
3. **Donnees injectees** : Tout le contenu textuel, les couleurs de carte, les illustrations et les scenarios de jeu proviennent de modeles Dart + JSON local. Aucun texte en dur dans les widgets (sauf labels UI universels definis dans le Theme).
4. **Simuler honnetement** : Les ecrans simules (Analyse, Resultat, WhatsApp) doivent etre indiscernables de la version reelle à l'oeil du jury. La simulation est une feature, pas un hack.
5. **Retour sans perte** : Aucun ecran ne bloque l'utilisateur. Tout ecran dispose d'un chemin de sortie visible (bouton retour, fermeture, ou action secondaire).

### 1.4 Criteres qualite

- **Lighthouse-like interne** : chaque ecran doit etre compris en < 3 secondes, avec une seule action principale visible.
- **Zero exception visuelle** : pas de debordement (`overflow`), pas de texte tronque abusivement, pas de bouton coupe sur petit ecran.
- **Const-correctness** : 100 % des widgets stateless doivent utiliser `const` constructors.
- **Accessibilite auditee** : chaque composant passe le test de contraste WCAG AA avant merge.

---

## 2. Architecture Flutter

### 2.1 Arborescence complete

```
lib/
├── main.dart
├── app.dart
├── config/
│   ├── app_config.dart
│   └── routes.dart
├── core/
│   ├── constants/
│   │   ├── app_colors.dart
│   │   ├── app_typography.dart
│   │   ├── app_dimensions.dart
│   │   └── app_strings.dart
│   ├── extensions/
│   │   ├── context_extensions.dart
│   │   └── string_extensions.dart
│   └── utils/
│       ├── debouncer.dart
│       └── logger.dart
├── data/
│   ├── models/
│   │   ├── analysis_result.dart
│   │   ├── challenge.dart
│   │   ├── article.dart
│   │   ├── facet.dart
│   │   ├── tip.dart
│   │   └── user_progress.dart
│   ├── repositories/
│   │   ├── analysis_repository.dart
│   │   ├── challenge_repository.dart
│   │   ├── article_repository.dart
│   │   └── tip_repository.dart
│   └── services/
│       ├── mock_delay_service.dart
│       └── local_json_loader.dart
├── presentation/
│   ├── screens/
│   │   ├── splash_screen.dart
│   │   ├── home_screen.dart
│   │   ├── import_sheet.dart
│   │   ├── analysis_screen.dart
│   │   ├── result_screen.dart
│   │   ├── play_hub_screen.dart
│   │   ├── challenge_session_screen.dart
│   │   ├── challenge_feedback_screen.dart
│   │   ├── resources_screen.dart
│   │   ├── article_detail_screen.dart
│   │   └── whatsapp_mock_screen.dart
│   ├── widgets/
│   │   ├── design_system/
│   │   │   ├── prisma_button.dart
│   │   │   ├── prisma_card.dart
│   │   │   ├── prisma_input.dart
│   │   │   ├── prisma_bottom_sheet.dart
│   │   │   ├── verify_card.dart
│   │   │   ├── challenge_card.dart
│   │   │   ├── article_card.dart
│   │   │   ├── facet_card.dart
│   │   │   ├── tip_card.dart
│   │   │   ├── loading_card.dart
│   │   │   ├── illustration_container.dart
│   │   │   ├── section_header.dart
│   │   │   ├── empty_state.dart
│   │   │   ├── error_state.dart
│   │   │   ├── prisma_dialog.dart
│   │   │   └── prisma_snackbar.dart
│   │   └── screen_specific/
│   │       ├── analysis_narrative_step.dart
│   │       ├── result_action_bar.dart
│   │       ├── challenge_option_button.dart
│   │       ├── trust_circle_share_sheet.dart
│   │       └── splash_logo.dart
│   └── providers/
│       ├── analysis_provider.dart
│       ├── challenge_provider.dart
│       ├── home_provider.dart
│       └── navigation_provider.dart
├── theme/
│   ├── app_theme.dart
│   └── component_themes.dart
└── assets/
    ├── fonts/
    │   ├── atkinson_hyperlegible/
    │   └── inter/
    ├── illustrations/
    ├── icons/
    ├── json/
    │   ├── challenges.json
    │   ├── articles.json
    │   ├── analysis_results.json
    │   └── tips.json
    └── lottie/
```

### 2.2 Responsabilites par dossier

| Dossier | Responsabilite | Regle d'or |
|---|---|---|
| `config/` | Configuration statique, routes, feature flags. | Aucune dependance sur `presentation/` ou `data/`. |
| `core/` | Constantes, extensions, utilitaires purs. | Importe uniquement `package:flutter/material.dart`. |
| `data/models/` | Classes de donnees immutables. | Zero logique UI, zero `BuildContext`. |
| `data/repositories/` | Source de verite des donnees. | Retournent toujours `Future<T>` ou `Stream<T>`. |
| `data/services/` | Helpers techniques (fichier, delai, parsing). | Stateless, pas de cache metier. |
| `presentation/screens/` | Un fichier = un ecran = une `Route`. | Max 150 lignes. Si plus, extraire un widget prive. |
| `presentation/widgets/design_system/` | Composants reutilisables, thematises. | 100 % couverts par le Theme, zero valeur hardcodee. |
| `presentation/widgets/screen_specific/` | Widgets propres a un ecran, extraits pour lisibilite. | Nommes `[Screen][Role]`. |
| `presentation/providers/` | Etat metier partage. | Un provider = un domaine metier. |
| `theme/` | Theme Material 3 et surcharges. | Unique source de verite visuelle. |

### 2.3 Conventions de nommage

- **Fichiers** : `snake_case.dart`.
- **Classes** : `PascalCase` prefixees par le domaine (`PrismaButton`, `AnalysisScreen`).
- **Widgets prives** : `_PascalCase` si dans le meme fichier ; publics si extraits.
- **Providers** : `[Domain]Provider` etendant `ChangeNotifier`.
- **Repositories** : `[Domain]Repository`, pattern interface + implementation optionnelle si mock necessaire.
- **Constantes** : `kConstantName` dans `core/constants/`.
- **Routes** : `/`, `/home`, `/import`, `/analysis`, `/result`, `/play`, `/challenge`, `/challenge_feedback`, `/session_end`, `/resources`, `/article/:id`, `/whatsapp_mock`.

### 2.4 Gestion des assets

- Declares dans `pubspec.yaml` avec des chemins explicites par type.
- Illustrations : format PNG avec transparence, resolution 2x (et 3x si taille acceptable), placees sous `assets/illustrations/`.
- JSON : charges via `rootBundle.loadString()` au demarrage de l'app ou à la demande via `LocalJsonLoader`.
- Fonts : `Atkinson Hyperlegible` prioritaire. `Inter` en fallback declare dans `pubspec.yaml` avec `fontFamilyFallback`.

---

## 3. Theme

### 3.1 Palette complete

Toutes les couleurs sont definies comme `Color` constants dans `app_colors.dart`.

| Token | Hex | Usage |
|---|---|---|
| `kPrismaPrimary` | `#0F9E96` | Boutons primary, carte Verifier, indicateurs actifs, liens. |
| `kPrismaSecondary` | `#F4A93B` | Apprentissage, decouverte, carte Explorer, accents chaleureux. |
| `kPrismaAccent` | `#7C6FE0` | Clin d'oeil prisme, carte Defis, elements ponctuels. |
| `kPrismaBackground` | `#EFF6F5` | Fond de tous les ecrans, y compris splash. Jamais blanc pur. |
| `kPrismaSurface` | `#FFFFFF` | Fond des cartes, bottom sheets, dialogs. |
| `kPrismaOnPrimary` | `#FFFFFF` | Texte sur fond turquoise. |
| `kPrismaOnSecondary` | `#1A1A1A` | Texte sur fond jaune dore (contraste fort). |
| `kPrismaOnAccent` | `#FFFFFF` | Texte sur fond violet. |
| `kPrismaTextPrimary` | `#1A1A1A` | Titres, corps de texte principal. |
| `kPrismaTextSecondary` | `#5C5C5C` | Sous-titres, meta-informations. |
| `kPrismaTextTertiary` | `#8A8A8A` | Placeholders, hints, textes desactives. |
| `kPrismaDivider` | `#D4E2E0` | Separateurs subtils sur fond `kPrismaBackground`. |
| `kPrismaError` | `#C0392B` | Etats d'erreur uniquement, jamais fond. Usage discret. |
| `kPrismaSuccess` | `#27AE60` | Confirmation discrete, jamais dominant. |
| `kPrismaWarning` | `#E67E22` | Attention ponctuelle, jamais fond. |
| `kUnescoBlue` | `#0077D4` | Badge/mention UNESCO uniquement. Jamais dans la palette fonctionnelle. |

**Derives pastel (fonds de cartes)** :

| Token | Hex | Usage |
|---|---|---|
| `kPrismaPrimaryLight` | `#E6F5F4` | Hover/fond secondaire turquoise (rare). |
| `kPrismaSecondaryLight` | `#FDF5E6` | Fond carte Explorer. |
| `kPrismaAccentLight` | `#F0EEFC` | Fond carte Defis. |

### 3.2 Typographie

Police principale : **Atkinson Hyperlegible** (Regular 400, Bold 700).  
Fallback : **Inter** (Regular 400, Medium 500, Bold 700).

Definie dans `ThemeData.textTheme` avec les styles Material 3 surcharges :

| Token | Taille | Hauteur de ligne | Poids | Usage |
|---|---|---|---|---|
| `displayLarge` | 32 | 1.2 | Bold | Jamais utilise dans ce prototype. |
| `displayMedium` | 28 | 1.2 | Bold | Titre ecran majeur (rare). |
| `headlineLarge` | 24 | 1.3 | Bold | Titre de section, conclusion Resultat. |
| `headlineMedium` | 20 | 1.3 | Bold | Titre de carte principale. |
| `titleLarge` | 18 | 1.4 | Bold | Titres de cartes secondaires, boutons. |
| `titleMedium` | 16 | 1.5 | Bold | Labels, chips, tags. |
| `bodyLarge` | 16 | 1.6 | Regular | Corps de texte principal, paragraphes. |
| `bodyMedium` | 14 | 1.6 | Regular | Descriptions, explications facettes. |
| `labelLarge` | 16 | 1.4 | Medium | Texte de bouton Primary/Secondary. |
| `labelMedium` | 14 | 1.4 | Medium | Texte de bouton Tertiary, liens. |

**Regles** :
- Taille minimale de texte lisible : **14 sp** (sauf meta-informations 12 sp avec `kPrismaTextTertiary`).
- Taille de base (body) : **16 sp**.
- Interligne : **1.5–1.7** selon la densite du bloc.
- Un seul poids gras (`Bold`) dans l'interface. `Medium` utilise uniquement pour les labels de bouton.
- `letterSpacing` : 0 (par defaut) ; legerement negatif (-0.25) sur les headlines si rendu trop aere.

### 3.3 Espacements — Grille 8 dp

Base unitaire : `8.0`. Tous les paddings, margins et gaps sont des multiples de 4 ou 8.

| Token | Valeur | Usage |
|---|---|---|
| `kSpace4` | 4 | Separation interne minimale (icone + texte dans chip). |
| `kSpace8` | 8 | Padding interne compact (boutons small). |
| `kSpace12` | 12 | Gap entre elements lies. |
| `kSpace16` | 16 | Padding standard carte, gap colonnes. |
| `kSpace20` | 20 | Padding genereux carte, marge interne ecran. |
| `kSpace24` | 24 | Gap entre sections majeures. |
| `kSpace32` | 32 | Marge verticale entre blocs d'un ecran. |
| `kSpace48` | 48 | Marge haute/basse ecran (hors SafeArea). |

**Padding d'ecran** : `EdgeInsets.symmetric(horizontal: 20, vertical: 16)` par defaut.  
**Padding de carte** : `EdgeInsets.all(20)` pour les cartes majeures ; `EdgeInsets.all(16)` pour les cartes secondaires.

### 3.4 Radius

| Token | Valeur | Usage |
|---|---|---|
| `kRadiusSmall` | 12 | Boutons, champs de saisie, chips. |
| `kRadiusMedium` | 20 | Cartes, panneaux. |
| `kRadiusLarge` | 28 | Bottom sheets, dialogs. |
| `kRadiusFull` | 999 | Pills, tags (si utilises). |

### 3.5 Elevation & Ombres

**Pas de glassmorphism.** Pas de `BackdropFilter`. L'elevation se fait par ombre douce uniquement.

| Token | Ombre | Usage |
|---|---|---|
| `kElevationNone` | `BoxShadow(offset: 0, blurRadius: 0, color: transparent)` | Cartes sur fond colore (VerifyCard sur turquoise). |
| `kElevationLow` | `BoxShadow(offset: 0, 2, blurRadius: 8, color: rgba(0,0,0,0.06))` | Cartes secondaires, inputs. |
| `kElevationMedium` | `BoxShadow(offset: 0, 4, blurRadius: 16, color: rgba(0,0,0,0.08))` | Cartes principales, bottom sheets. |
| `kElevationHigh` | `BoxShadow(offset: 0, 8, blurRadius: 24, color: rgba(0,0,0,0.10))` | Dialogs, modales. |

### 3.6 Icones

- **Source** : Material Symbols Rounded (variable font ou SVG statiques).
- **Taille par defaut** : 24 dp.
- **Taille contextuelle** : 20 dp dans les chips ; 28 dp dans les cartes majeures.
- **Couleur** : herite du `IconTheme` (par defaut `kPrismaTextPrimary` ou `kPrismaOnPrimary` selon le fond).
- **Rotation/animation** : interdite sauf pour les indicateurs de chargement (spinner).

### 3.7 Responsive

- **Cible unique** : smartphone portrait, largeur logique 360–414 dp.
- **Layout** : `Column` + `SingleChildScrollView` par defaut. `GridView` uniquement pour la grille 2 colonnes de Home.
- **Largeur des colonnes** : `crossAxisCount: 2`, `childAspectRatio: 0.85`, `mainAxisSpacing: 16`, `crossAxisSpacing: 16`.
- **Texte** : utilise `MediaQuery.textScalerOf(context)` clampé entre 1.0 et 1.3 pour eviter les debordements si l'utilisateur a augmente la taille de police systeme.
- **Images** : `BoxFit.contain` ou `BoxFit.cover` selon le conteneur, jamais de deformation.

### 3.8 Dark mode

**Hors scope.** Le `ThemeData` ne definit qu'un `brightness: Brightness.light`.  
Tous les composants supposent un fond clair. Si un dark mode est ajoute post-hackathon, il necessitera une passe complete de revue des contrastes.

---

## 4. Design System

Chaque composant ci-dessous est un widget Flutter reutilisable, parametrable via son constructeur, et 100 % thematise.

---

### 4.1 PrismaButton

**Role** : Action principale, secondaire ou tertiaire de l'interface. Unique bouton Primary par ecran.

**Responsabilite** : Declencher une action au tap. Gerer les etats enabled/disabled/loading.

**Variantes** :

| Variante | Visuel |
|---|---|
| `primary` | Fond `kPrismaPrimary`, texte `kPrismaOnPrimary`, plein, radius 12. |
| `secondary` | Fond transparent, bordure 1.5 dp `kPrismaPrimary`, texte `kPrismaPrimary`. |
| `tertiary` | Fond transparent, texte `kPrismaPrimary`, sans bordure. |

**Proprietes** :
- `String label` (obligatoire)
- `PrismaButtonVariant variant` (defaut: `primary`)
- `VoidCallback? onPressed`
- `bool isLoading` (defaut: false) — affiche un `CircularProgressIndicator` blanc a la place du texte
- `bool isFullWidth` (defaut: true) — occupe `double.infinity` ou `WrapContent`
- `IconData? icon` — place a gauche du texte, espace de 8 dp
- `double height` (defaut: 56 dp)

**Etats** :
- **Enabled** : opacite 1.0, ombre `kElevationLow` si primary.
- **Disabled** : opacite 0.4, `onPressed: null`, fond grise (pas de couleur d'erreur).
- **Loading** : desactive, spinner centre, pas de texte ni d'icone.
- **Pressed** : scale 0.98 ou opacite 0.9 selon la plateforme (via `InkWell`).

**Regles d'utilisation** :
- Un seul `primary` par ecran.
- `secondary` et `tertiary` peuvent coexister, mais max 3 boutons visibles simultanement.
- Hauteur fixe 56 dp pour garantir un touch target confortable (WCAG : 48×48 min).

---

### 4.2 PrismaCard

**Role** : Conteneur semantique pour une unite d'information ou d'action.

**Responsabilite** : Fournir un fond, un radius, une ombre et un padding coherents. Ne gere pas le contenu interne (passe via `child`).

**Variantes** :

| Variante | Fond | Ombre | Usage |
|---|---|---|---|
| `surface` | `kPrismaSurface` | `kElevationLow` | Carte standard (facettes, articles). |
| `primary` | `kPrismaPrimary` | `kElevationNone` | Carte Verifier (Home). |
| `secondary` | `kPrismaSecondaryLight` | `kElevationLow` | Carte Explorer. |
| `accent` | `kPrismaAccentLight` | `kElevationLow` | Carte Defis. |
| `flat` | `kPrismaBackground` | `kElevationNone` | Regroupement sans elevation. |

**Proprietes** :
- `Widget child` (obligatoire)
- `PrismaCardVariant variant` (defaut: `surface`)
- `EdgeInsets padding` (defaut: `kSpace16`)
- `double? width`, `double? height`
- `VoidCallback? onTap` — si defini, ajoute un `Material` + `InkWell` avec ripple subtile
- `BorderRadius? borderRadius` (override, defaut selon variante)

**Regles d'utilisation** :
- Une carte = une question ou une action. Pas de carte a double sujet.
- Si `onTap` est defini, le curseur visuel (ripple) doit etre visible.
- Pas de `margin` interne — la carte est un conteneur, le parent gere l'espacement.

---

### 4.3 PrismaInput

**Role** : Saisie unique intelligente pour lien, texte ou contexte.

**Responsabilite** : Capturer du texte, detecter automatiquement la nature du contenu (lien vs texte), afficher un etat visuel de remplissage.

**Proprietes** :
- `TextEditingController controller`
- `String hint` (defaut: `"Collez un lien ou un texte ici"`)
- `ValueChanged<String>? onChanged`
- `VoidCallback? onClear` — icone croix a droite si texte non vide
- `bool isValid` (defaut: true) — bordure verte subtile si contenu detecte comme valide
- `int maxLines` (defaut: 4 min, 8 max) — champ multiligne

**Etats** :
- **Vide** : hint gris, icone collage a gauche (optionnel).
- **Rempli** : texte noir, icone croix claire a droite.
- **Erreur** : bordure `kPrismaError` 1.5 dp, message d'erreur calme sous le champ (texte 14 sp, couleur erreur).
- **Focus** : bordure `kPrismaPrimary` 2 dp.

**Comportement** :
- Detection auto : si le texte commence par `http`, c'est un lien. Sinon, texte.
- Pas de validation bloquante stricte — l'erreur s'affiche uniquement si un format explicitement rejete est soumis (ex: PDF, video).
- Le bouton d'action associe (Analyser) est desactive tant que le champ est vide.

**Regles d'utilisation** :
- Jamais de label flottant (Material 3 `filled` input sans label flottant, ou `outline` avec label statique au-dessus).
- Taille de police 16 sp minimum dans le champ.

---

### 4.4 PrismaBottomSheet

**Role** : Presentation modale pour le parcours Importer (et futurs usages).

**Responsabilite** : Afficher du contenu par-dessus l'ecran courant avec une transition glissante depuis le bas.

**Proprietes** :
- `Widget child`
- `double? initialChildSize` (defaut: 0.6 pour Importer)
- `double minChildSize` (defaut: 0.4)
- `double maxChildSize` (defaut: 0.9)
- `bool isDismissible` (defaut: true)
- `bool enableDrag` (defaut: true)

**Comportement** :
- Fond grise `Colors.black.withOpacity(0.3)`.
- Handle de prehension centre en haut (barre 32×4 dp, radius 2, couleur `kPrismaTextTertiary`).
- Radius superieur 28 dp (`kRadiusLarge`).
- Fond `kPrismaSurface`.
- Pas de AppBar interne. Un `SectionHeader` avec bouton fermeture (icone croix) en haut a droite.

**Regles d'utilisation** :
- Utilise pour Importer (remplace l'ecran separe).
- Peut etre utilise pour Trust Circle (partage) si le contenu est court.

---

### 4.5 VerifyCard

**Role** : Carte d'accroche principale sur Home. Point d'entree du parcours Verifier.

**Responsabilite** : Attirer l'attention sur l'action principale sans creer d'urgence.

**Structure interne** (compose de `PrismaCard` variant `primary`) :
- `IllustrationContainer` en haut (image scene humaine, proportions ~16:10).
- Titre : `"Verifier une information"` (style `headlineMedium`, blanc).
- Sous-titre optionnel : `"Un doute ? Regardons cela ensemble"` (style `bodyLarge`, blanc 80 %).
- `PrismaButton` variant `primary` (fond blanc, texte `kPrismaPrimary`) avec icone loupe.

**Proprietes** :
- `String title`
- `String? subtitle`
- `String buttonLabel`
- `String illustrationAsset`
- `VoidCallback onVerify`

**Regles d'utilisation** :
- Occupe 40–50 % de la hauteur visible de Home.
- Illustration centree sur les personnes, jamais seulement un objet.
- Pas de badge, pas de notification rouge, pas d'alerte.

---

### 4.6 ChallengeCard

**Role** : Point d'entree vers la session d'entrainement (Defis) ou la carte Decouvrir.

**Responsabilite** : Presenter une activite d'apprentissage de maniere legere et invitante.

**Variantes** :
- `play` : fond `kPrismaAccentLight`, icone horloge ou etoile discrete, titre `"Defis"`, sous-titre `"Entrainons-nous pendant deux minutes"`.
- `discover` : fond `kPrismaSecondaryLight`, icone livre, titre `"Explorer"`, sous-titre `"Decouvrir des ressources"`.

**Structure** :
- `PrismaCard` variant `secondary` ou `accent`.
- `IllustrationContainer` compact (hauteur 80–100 dp).
- Titre `titleLarge`.
- Sous-titre `bodyMedium` en `kPrismaTextSecondary`.

**Regles d'utilisation** :
- Disposees en grille 2 colonnes sur Home.
- Pas de medaille, trophee, score, classement.

---

### 4.7 ArticleCard

**Role** : Presentation d'une ressource MIL dans la liste statique.

**Responsabilite** : Afficher titre, resume et temps de lecture de maniere scannable.

**Structure** :
- `PrismaCard` variant `surface`.
- Titre : `titleLarge`, max 2 lignes, overflow ellipsis.
- Resume : `bodyMedium`, `kPrismaTextSecondary`, max 2 lignes.
- Footer : icone horloge (16 dp) + temps de lecture `labelMedium`, `kPrismaTextTertiary`.

**Proprietes** :
- `Article article`
- `VoidCallback onTap`

**Regles d'utilisation** :
- Liste verticale scrollable, separee par `kSpace16`.
- Pas d'image de couverture (garde la densite faible).

---

### 4.8 FacetCard

**Role** : Affichage d'une facette d'analyse dans l'ecran Resultat.

**Responsabilite** : Presenter un indice observe (Source, Image, Contexte, Observation) de maniere autonome et comprehensible.

**Structure** :
- `PrismaCard` variant `surface`, padding 20.
- Ligne superieure : icone (28 dp, `kPrismaPrimary`) + titre `titleLarge`.
- Corps : explication `bodyMedium`, `kPrismaTextSecondary`, max 2 lignes.

**Proprietes** :
- `Facet facet`
- `bool isLast` (pour espacement inferieur eventuel)

**Regles d'utilisation** :
- Ordre strict et immuable : Source -> Image/Contenu -> Contexte -> Observation PRISMA.
- Presentees comme des cartes distinctes d'une meme carte-mere visuelle (espacement reduit entre elles, 8 dp, pour suggerer l'unite).
- Jamais de pourcentage, jamais de jargon technique.

---

### 4.9 TipCard

**Role** : Bandeau pedagogique en bas de Home.

**Responsabilite** : Afficher un conseil rotatif de maniere calme et non intrusive.

**Structure** :
- Fond `kPrismaBackground` (plat, sans elevation).
- Label `"Le saviez-vous ?"` en `labelMedium`, `kPrismaPrimary`.
- Conseil `bodyMedium`, `kPrismaTextPrimary`.
- Lien discret `"Decouvrir pourquoi"` en `labelMedium`, `kPrismaPrimary`, sous-ligne.

**Proprietes** :
- `Tip tip`
- `VoidCallback? onLearnMore`

**Regles d'utilisation** :
- Rotation automatique toutes les 24h (ou a chaque cold start).
- Pas d'animation de defilement continue (trop distrayant).

---

### 4.10 LoadingCard

**Role** : Affichage narratif pendant l'analyse simulee.

**Responsabilite** : Rassurer l'utilisateur en racontant l'avancement du traitement.

**Structure** :
- `PrismaCard` variant `surface`, centree dans l'ecran.
- Succession de messages texte `bodyLarge`, centres.
- Indicateur de progression : `LinearProgressIndicator` discrete (minHeight 4 dp, `kPrismaPrimary`), sans pourcentage affiche.
- Pas de spinner circulaire seul — le texte est primordial.

**Proprietes** :
- `List<String> steps`
- `int currentStep`
- `String? reassuringMessage` (affiche si delai > 5s)

**Comportement** :
- Les messages se succedent avec un fondu croise (cross-fade) de 300 ms.
- L'indicateur avance de maniere lineaire, sans a-coups.

---

### 4.11 IllustrationContainer

**Role** : Conteneur standardise pour toutes les illustrations vectorielles.

**Responsabilite** : Afficher une image PNG avec un rendu net et des proportions controlees.

**Proprietes** :
- `String assetPath`
- `double? height`
- `BoxFit fit` (defaut: `BoxFit.contain`)
- `BorderRadius? borderRadius`

**Regles d'utilisation** :
- Illustrations centrees sur des personnes realistes, proportions naturalistes.
- Jamais de robot, puce IA, cerveau numerique, bouclier, cadenas.
- Fond transparent ou harmonise avec la carte parente.

---

### 4.12 SectionHeader

**Role** : Titre de section avec option de bouton d'action lateral.

**Structure** :
- Titre `headlineLarge` ou `titleLarge` aligne a gauche.
- Bouton/action optionnelle a droite (icone ou texte `labelMedium`).

**Proprietes** :
- `String title`
- `String? actionLabel`
- `VoidCallback? onAction`

---

### 4.13 EmptyState

**Role** : Ecran ou section sans contenu disponible.

**Structure** :
- Illustration calme (personnage pensif, pas d'erreur technique).
- Titre `titleLarge` : `"Rien pour le moment"`.
- Sous-titre `bodyMedium` : `"Revenez un peu plus tard."`.
- Bouton `PrismaButton` tertiary `"Retour"` si applicable.

**Regles d'utilisation** :
- Jamais un ecran bloque. Toujours une action de sortie.

---

### 4.14 ErrorState

**Role** : Affichage d'une erreur de maniere non anxiogene.

**Structure** :
- Icone subtile (pas de croix rouge massive), 48 dp, couleur `kPrismaWarning`.
- Titre `titleLarge` : `"Ce n'est pas encore tout a fait ca"`.
- Message `bodyMedium` : texte calme, jamais technique (ex: `"Nous n'avons pas pu regarder ce contenu. Verifiez qu'il s'agit bien d'une image, d'un lien ou d'un texte."`).
- Bouton `PrismaButton` secondary `"Essayer autrement"`.

**Regles d'utilisation** :
- Pas de code d'erreur, pas de stack trace, pas de terminologie technique.
- Couleur dominante reste neutre ; l'orange d'avertissement est discret.

---

### 4.15 PrismaDialog

**Role** : Confirmation ou information modale ponctuelle.

**Structure** :
- Fond `kPrismaSurface`, radius 28 dp, padding 24 dp.
- Titre `headlineLarge` centre.
- Corps `bodyLarge` centre.
- Actions : `PrismaButton` primary + tertiary alignes verticalement (primary en haut).

**Regles d'utilisation** :
- Reserves aux confirmations bloquantes (ex: abandon d'une session en cours).
- Preferer le Bottom Sheet pour les choix non bloquants.

---

### 4.16 PrismaSnackbar

**Role** : Feedback temporaire non bloquant.

**Structure** :
- Fond `kPrismaTextPrimary` (presque noir), texte blanc.
- Radius 12 dp, margin 16 dp.
- Duree 3–4 secondes.
- Action optionnelle (texte blanc souligne).

**Regles d'utilisation** :
- Messages calmes : `"Nous avons termine notre verification"`, `"C'est note"`.
- Jamais `"Alerte"`, `"Danger"`, `"Erreur critique"`.

---

## 5. Screen Specifications

Pour chaque ecran : hierarchie des widgets, composants utilises, structure, scroll, responsive, etats.

---

### 5.1 SplashScreen

**Hierarchie** :
```
Scaffold
└── Center
    └── AnimatedBuilder (ou CustomPaint)
        └── SplashLogo (triangle vide -> rayons colores)
```

**Composants** : `SplashLogo` (screen_specific).

**Structure** :
- Fond `kPrismaBackground`.
- Logo centre : triangle (prisme) en contour gris, puis animation sequentielle des 3 rayons (turquoise, jaune, violet) qui se dessinent.
- Pas de texte, pas de loader, pas de bouton.

**Scroll** : non scrollable.

**Responsive** : logo taille fixe 120×120 dp, centre.

**Etats** :
- **Initial** : triangle contour seul.
- **Animating** : rayons apparaissent un par un (duree totale 1.0–1.2s).
- **Completed** : transition automatique vers `HomeScreen`.

---

### 5.2 HomeScreen

**Hierarchie** :
```
Scaffold
└── SafeArea
    └── SingleChildScrollView
        └── Padding (horizontal: 20, vertical: 16)
            └── Column
                ├── Text (accueil) — bodyLarge
                ├── SizedBox (24)
                ├── VerifyCard
                ├── SizedBox (24)
                ├── GridView.count (2 colonnes)
                │   ├── ChallengeCard (discover)
                │   └── ChallengeCard (play)
                ├── SizedBox (32)
                └── TipCard
```

**Composants** : `VerifyCard`, `ChallengeCard` ×2, `TipCard`.

**Structure** :
- Pas d'AppBar, pas de drawer, pas de bottom nav.
- Message d'accueil court : `"Un doute ? Regardons cela ensemble"` (variante retour utilisateur : `"Bon retour ! Pret a regarder cela ensemble ?"`).
- `VerifyCard` occupe toute la largeur, hauteur ~240–280 dp.
- Grille 2 colonnes en dessous, hauteurs egales.
- `TipCard` en bas, separe par un espace genereux.

**Scroll** : `SingleChildScrollView`, toujours actif (meme si le contenu tient en un ecran, pour coherence).

**Responsive** : `GridView` avec `crossAxisCount: 2`, `childAspectRatio: 0.9`.

**Etats** :
- **Premier lancement** : message neutre.
- **Retour utilisateur** : salutation personnalisee (ton uniquement, pas de nom ni de stats).

---

### 5.3 ImportSheet (Bottom Sheet)

**Hierarchie** :
```
PrismaBottomSheet
└── Padding (20)
    └── Column (crossAxisAlignment: start)
        ├── SectionHeader (title: "Que voulez-vous verifier ?", action: close)
        ├── SizedBox (24)
        ├── PrismaInput
        ├── SizedBox (16)
        ├── PrismaButton (secondary, icon: image, label: "Ou importer une image")
        ├── Spacer
        └── PrismaButton (primary, label: "Analyser", disabled si input vide)
```

**Composants** : `PrismaBottomSheet`, `SectionHeader`, `PrismaInput`, `PrismaButton` ×2.

**Structure** :
- Apparait par-dessus `HomeScreen` via `showModalBottomSheet` avec `isScrollControlled: true`.
- Champ unique multiligne (4 lignes visibles).
- Bouton image secondaire, distinct, en dessous.
- Bouton Analyse en bas, pleine largeur, desactive tant que `controller.text.isEmpty`.

**Scroll** : le contenu du bottom sheet est court ; scroll interne si clavier ouvert via `SingleChildScrollView` + `MediaQuery.viewInsets`.

**Responsive** : s'adapte a la hauteur du clavier.

**Etats** :
- **Vide** : bouton Analyse disabled.
- **Rempli** : bouton Analyse enabled, couleur `kPrismaPrimary`.
- **Erreur format** : message calme sous le champ si format rejete (PDF, video, audio).
- **Image importee** : vignette miniature (64×64 dp, radius 8) apparait au-dessus du bouton Analyse.

---

### 5.4 AnalysisScreen

**Hierarchie** :
```
Scaffold
└── Center
    └── LoadingCard
```

**Composants** : `LoadingCard`.

**Structure** :
- Fond `kPrismaBackground`.
- Contenu centre verticalement et horizontalement.
- Succession de 3–4 messages narratifs :
  1. `"Nous regardons la source..."`
  2. `"Nous examinons les visages..."`
  3. `"Nous verifions le contexte..."`
  4. `"Nous preparons ce que nous avons observe..."`
- `LinearProgressIndicator` sous les messages.

**Scroll** : non scrollable.

**Responsive** : contenu centre, largeur max 320 dp pour eviter les lignes trop longues.

**Etats** :
- **En cours** : messages qui se succedent toutes les 1.5–2.5s.
- **Long delai** (> 5s) : message rassurant `"Cela demande un peu plus de temps, merci de patienter"`.
- **Erreur** : transition vers `ErrorState` avec bouton `"Essayer autrement"` redirigeant vers `ImportSheet`.
- **Succes** : transition automatique vers `ResultScreen`.

---

### 5.5 ResultScreen

**Hierarchie** :
```
Scaffold
└── SafeArea
    └── SingleChildScrollView
        └── Padding (20)
            └── Column
                ├── SectionHeader (title: "Qu'avons-nous trouve ?")
                ├── SizedBox (16)
                ├── FacetCard (Source)
                ├── FacetCard (Image/Contenu)
                ├── FacetCard (Contexte)
                ├── FacetCard (Observation PRISMA)
                ├── SizedBox (24)
                ├── Container (conclusion)
                │   └── Text (headlineLarge, centre)
                ├── SizedBox (32)
                └── ResultActionBar
                    ├── PrismaButton (primary, icon: share, label: "Partager a un proche")
                    ├── PrismaButton (secondary, label: "Comprendre davantage")
                    ├── PrismaButton (tertiary, label: "Essayer un exercice similaire")
                    └── PrismaButton (tertiary, label: "Fermer")
```

**Composants** : `SectionHeader`, `FacetCard` ×4, `ResultActionBar`.

**Structure** :
- Les 4 facettes sont visuellement groupees (espacement 8 dp entre elles, 16 dp avec le reste).
- Conclusion en langage clair, une phrase, tres visible : `"Cette information merite d'etre verifiee avec prudence"` (ou variante affirmative).
- Actions empilees verticalement, espacees de 12 dp.
- `"Fermer"` renvoie a `HomeScreen` (pop jusqu'a la racine).

**Scroll** : `SingleChildScrollView`, obligatoire (le contenu depasse souvent la hauteur d'ecran).

**Responsive** : largeur pleine, texte centre pour la conclusion.

**Etats** :
- **Incertitude** : ton identique, conclusion `"Nous ne sommes pas certains. Voici les elements qui nous font hesiter."`.
- **Confiance elevee** : conclusion affirmative, mais jamais de pourcentage ni de verdict absolu.

---

### 5.6 PlayHubScreen

**Hierarchie** :
```
Scaffold
└── SafeArea
    └── SingleChildScrollView
        └── Padding (20)
            └── Column
                ├── SectionHeader (title: "Que voulez-vous apprendre ?")
                ├── SizedBox (24)
                ├── ChallengeCard (play — version hub, pleine largeur)
                ├── SizedBox (16)
                └── ChallengeCard (discover — version hub, pleine largeur)
```

**Composants** : `SectionHeader`, `ChallengeCard` ×2.

**Structure** :
- Hub leger, 2 cartes seulement.
- Carte Defis : accroche `"Entrainons-nous pendant deux minutes"` + bouton `"Commencer"`.
- Carte Decouvrir : lien vers `ResourcesScreen`.

**Scroll** : `SingleChildScrollView`.

**Responsive** : cartes pleine largeur, hauteur ~160 dp chacune.

**Etats** : unique.

---

### 5.7 ChallengeSessionScreen

**Hierarchie** :
```
Scaffold
└── SafeArea
    └── Column
        ├── LinearProgressIndicator (progression session)
        ├── Expanded
        │   └── SingleChildScrollView
        │       └── Padding (20)
        │           └── Column
        │               ├── Text (indice du defi, bodyMedium)
        │               ├── SizedBox (24)
        │               ├── IllustrationContainer (contenu du defi)
        │               ├── SizedBox (24)
        │               ├── ChallengeOptionButton (option 1)
        │               ├── ChallengeOptionButton (option 2)
        │               └── ChallengeOptionButton (option 3 — si applicable)
        └── Padding (16)
            └── Text ("Defi X sur Y", labelMedium, centre)
```

**Composants** : `ChallengeOptionButton`, `IllustrationContainer`.

**Structure** :
- 3–4 defis par session.
- Un seul indice MIL cible par defi.
- Options de reponse adaptees au type de contenu (pas de binaire force).
- Pas de timer pression, pas de score affiche en cours.

**Scroll** : `SingleChildScrollView` dans le corps, barre de progression fixe en haut.

**Responsive** : options pleine largeur, hauteur min 56 dp.

**Etats** :
- **En cours** : options tappables.
- **Repondu** : transition immediate vers `ChallengeFeedbackScreen`.

---

### 5.8 ChallengeFeedbackScreen

**Hierarchie** :
```
Scaffold
└── SafeArea
    └── SingleChildScrollView
        └── Padding (20)
            └── Column
                ├── Icon (check ou info, 48 dp)
                ├── SizedBox (16)
                ├── Text (indice principal, headlineLarge)
                ├── SizedBox (16)
                ├── Text (explication, bodyLarge)
                ├── SizedBox (24)
                ├── PrismaButton (tertiary, label: "Pourquoi est-ce un bon indice ?")
                ├── Spacer
                └── PrismaButton (primary, label: "Continuer")
```

**Composants** : `PrismaButton`.

**Structure** :
- Feedback immediat, jamais `"Erreur"`.
- Indice principal explique en langage clair.
- Lien optionnel vers fiche concise (Bottom Sheet ou navigation vers `ArticleDetailScreen`).

**Scroll** : `SingleChildScrollView`.

**Etats** :
- **Dernier defi** : bouton `"Terminer"` redirigeant vers l'ecran de fin de session.

---

### 5.9 SessionEndScreen (implicite dans PlayHub)

**Hierarchie** :
```
Scaffold
└── SafeArea
    └── Center
        └── Column (centree)
            ├── Text ("Competences pratiquees", headlineLarge)
            ├── SizedBox (24)
            ├── Column (liste de checkmarks)
            │   ├── Row (icon check + "Verifier une source")
            │   └── Row (icon check + "Observer une image")
            └── SizedBox (32)
            └── PrismaButton (primary, label: "Retour", onPressed: pop to PlayHub)
```

**Composants** : `PrismaButton`.

**Structure** :
- Pas de score, pas d'etoiles, pas de pourcentage.
- Liste des competences pratiquees durant la session.

**Scroll** : non scrollable si contenu court ; sinon `SingleChildScrollView`.

---

### 5.10 ResourcesScreen

**Hierarchie** :
```
Scaffold
└── SafeArea
    └── SingleChildScrollView
        └── Padding (20)
            └── Column
                ├── SectionHeader (title: "Ressources")
                ├── SizedBox (24)
                └── Column (List.generate)
                    └── ArticleCard (×4 a 6)
```

**Composants** : `SectionHeader`, `ArticleCard`.

**Structure** :
- Liste verticale de 4 a 6 cartes.
- Pas de recherche, pas de categories, pas de filtres.
- Toutes les cartes sont visibles immediatement.

**Scroll** : `SingleChildScrollView`.

**Responsive** : cartes pleine largeur.

**Etats** : unique (contenu statique).

---

### 5.11 ArticleDetailScreen

**Hierarchie** :
```
Scaffold
└── SafeArea
    └── SingleChildScrollView
        └── Padding (20)
            └── Column
                ├── Text (titre, headlineLarge)
                ├── SizedBox (8)
                ├── Text (temps de lecture, labelMedium, tertiary)
                ├── SizedBox (24)
                └── Text (corps, bodyLarge)
```

**Composants** : aucun DS specifique (texte brut).

**Structure** :
- Titre en haut, temps de lecture, puis corps de l'article.
- Pas d'image d'en-tete (coherence avec la densite reduite).

**Scroll** : `SingleChildScrollView`.

**Responsive** : texte justifie ou aligne gauche, interligne 1.7.

---

### 5.12 WhatsAppMockScreen

**Hierarchie** :
```
Scaffold
└── Column
    ├── Container (header WhatsApp-like)
    └── Expanded
        └── ListView
            └── Column (bulles de conversation simulees)
```

**Composants** : aucun DS (style natif WhatsApp imite visuellement).

**Structure** :
- Ecran separe, accessible via une route dediee (`/whatsapp_mock`).
- Fond blanc casse, bulles vertes (utilisateur) et blanches (PRISMA).
- Messages pre-enregistres : transfert d'un message douteux, reponse PRISMA avec resume d'analyse.
- Pas de saisie reelle, pas d'envoi reel.

**Scroll** : `ListView`.

**Responsive** : bulles max 80 % de largeur.

---

## 6. Navigation

### 6.1 Routes nommees

| Route | Ecran | Arguments |
|---|---|---|
| `/` | `SplashScreen` | Aucun |
| `/home` | `HomeScreen` | Aucun |
| `/import` | `ImportSheet` (bottom sheet) | Aucun |
| `/analysis` | `AnalysisScreen` | `content: String`, `type: ContentType` |
| `/result` | `ResultScreen` | `resultId: String` (pour recuperer le mock correspondant) |
| `/play` | `PlayHubScreen` | Aucun |
| `/challenge` | `ChallengeSessionScreen` | `sessionId: String` |
| `/challenge_feedback` | `ChallengeFeedbackScreen` | `challengeId: String`, `isLast: bool` |
| `/session_end` | `SessionEndScreen` | `skills: List<String>` |
| `/resources` | `ResourcesScreen` | Aucun |
| `/article/:id` | `ArticleDetailScreen` | `articleId: String` |
| `/whatsapp_mock` | `WhatsAppMockScreen` | Aucun |

### 6.2 Transitions

- **Defaut** : `MaterialPageRoute` avec theme Material 3 (fondu natif Android/iOS).
- **Bottom Sheet** : `showModalBottomSheet` avec animation de glissement depuis le bas, duree 300 ms.
- **Splash -> Home** : fondu (`FadeTransition`) de 400 ms apres la fin de l'animation du logo.
- **Home -> Analysis** : glissement horizontal (`SlideTransition`) de droite a gauche, 300 ms.
- **Analysis -> Result** : fondu croise (`FadeTransition`), 300 ms.
- **Result -> Home** : `Navigator.popUntil(context, ModalRoute.withName('/home'))` avec fondu.
- **PlayHub -> Challenge** : glissement horizontal, 300 ms.
- **Challenge -> Feedback** : fondu, 200 ms (rapide pour ne pas briser le rythme).

### 6.3 Gestion du retour

- **Bouton retour systeme (Android)** : desactive sur `SplashScreen` et `AnalysisScreen` (pour eviter l'interruption). Active ailleurs.
- **Bouton retour visuel** : aucun AppBar global. Chaque ecran gere son propre bouton de fermeture si necessaire (croix en haut a droite, ou bouton `"Fermer"`/`"Retour"` en bas).
- **Regle** : aucun ecran sans issue. Le retour amene toujours a un etat stable.

### 6.4 Bottom Sheets

- `ImportSheet` : affiche depuis `HomeScreen` via `showModalBottomSheet(isScrollControlled: true, backgroundColor: Colors.transparent)`.
- `TrustCircleShareSheet` : bottom sheet de partage simule, affiche depuis `ResultScreen`. Contient des icones de reseaux sociaux (WhatsApp, Facebook, SMS) et un message pre-rempli. Le tap declenche un `PrismaSnackbar` `"C'est note"` sans envoi reel.

### 6.5 Dialogs

- Utilises uniquement pour les confirmations bloquantes (abandon de session en cours, fermeture d'analyse).
- `PrismaDialog` avec deux actions maximum.

### 6.6 Navigation future (roadmap)

- Integration `go_router` ou `auto_route` si le nombre de routes depasse 15.
- Deep linking pour les partages Trust Circle (`prisma://result?id=xxx`).
- Navigation conditionnelle post-onboarding (non prevu dans ce prototype).

---

## 7. Assets

### 7.1 Organisation

```
assets/
├── fonts/
│   ├── atkinson_hyperlegible/
│   │   ├── AtkinsonHyperlegible-Regular.ttf
│   │   └── AtkinsonHyperlegible-Bold.ttf
│   └── inter/
│       ├── Inter-Regular.ttf
│       ├── Inter-Medium.ttf
│       └── Inter-Bold.ttf
├── illustrations/
│   ├── home_verify.png
│   ├── home_explore.png
│   ├── home_play.png
│   ├── empty_state.png
│   ├── error_state.png
│   └── challenge_placeholder.png
├── icons/
│   └── material_symbols_rounded/     # si font statique
├── json/
│   ├── challenges.json
│   ├── articles.json
│   ├── analysis_results.json
│   └── tips.json
└── lottie/
    └── splash_animation.json           # optionnel
```

### 7.2 Illustrations

- **Format** : PNG avec canal alpha (transparence), 2x et 3x.
- **Style** : vectoriel simple, personnages realistes, proportions naturalistes, diversite intergenerationnelle.
- **Interdictions** : robot, puce IA, cerveau numerique, bouclier, cadenas, radar, alerte rouge.
- **Set minimum requis** (6 ecrans) :
  1. `home_verify` : deux personnes regardent un telephone ensemble.
  2. `home_explore` : personne detendue en train de lire.
  3. `home_play` : personne interagit brievement avec son telephone, indice d'horloge.
  4. `empty_state` : personnage pensif, calme.
  5. `error_state` : personnage perplexe mais non stresse.
  6. `challenge_placeholder` : contexte generique pour les defis (modifiable selon le contenu).

### 7.3 Images

- Vignettes d'import : 64×64 dp, radius 8, affichees dans `ImportSheet`.
- Pas d'images de couverture pour les articles (densite reduite).

### 7.4 Icones

- **Material Symbols Rounded** : variable font `MaterialSymbolsRounded.ttf` ou package `material_symbols_icons`.
- Taille standard 24 dp, couleur heritee du theme.
- Icones utilisees frequemment :
  - Loupe (search) — bouton Verifier
  - Image (image) — import image
  - Partage (share) — Trust Circle
  - Fermer (close) — fermeture bottom sheet/dialog
  - Livre (book) — Explorer
  - Horloge (schedule) — Defis
  - Check (check_circle) — feedback positif
  - Info (info) — feedback neutre
  - Fleche retour (arrow_back) — navigation

### 7.5 Lottie

- **Usage** : optionnel pour le splash si l'animation vectorielle est trop complexe en `CustomPaint`.
- **Fichier** : `splash_animation.json` dans `assets/lottie/`.
- **Fallback** : si Lottie n'est pas integre (poids du package), utiliser `AnimatedBuilder` + `CustomPaint` pour le triangle et les rayons.

### 7.6 Fonts

- **Atkinson Hyperlegible** : chargee depuis `assets/fonts/atkinson_hyperlegible/`.
- **Inter** : chargee depuis `assets/fonts/inter/` en fallback.
- **Declaration pubspec** :
```yaml
fonts:
  - family: AtkinsonHyperlegible
    fonts:
      - asset: assets/fonts/atkinson_hyperlegible/AtkinsonHyperlegible-Regular.ttf
        weight: 400
      - asset: assets/fonts/atkinson_hyperlegible/AtkinsonHyperlegible-Bold.ttf
        weight: 700
  - family: Inter
    fonts:
      - asset: assets/fonts/inter/Inter-Regular.ttf
        weight: 400
      - asset: assets/fonts/inter/Inter-Medium.ttf
        weight: 500
      - asset: assets/fonts/inter/Inter-Bold.ttf
        weight: 700
```
- **ThemeData** : `fontFamily: 'AtkinsonHyperlegible'`, `fontFamilyFallback: ['Inter']`.

---

## 8. Motion System

### 8.1 Animations

- **Philosophie** : lent, fluide, discret. Le mouvement explique, il n'impressionne pas.
- **Type privilegie** : translations legeres, opacites, changements de hauteur. Pas de rotations, pas de zooms agressifs, pas de parallaxe.

### 8.2 Durees

| Contexte | Duree | Notes |
|---|---|---|
| Micro-interaction (ripple, hover) | 150 ms | Instantane mais perceptible. |
| Transition d'ecran standard | 300 ms | Maximum absolu pour toute transition. |
| Cross-fade texte (LoadingCard) | 300 ms | Fondu entre etapes narratifs. |
| Apparition carte (staggered) | 200 ms + 50 ms stagger | Home uniquement, tres discret. |
| Splash logo | 1000–1200 ms | Exception : moment de marque. |
| Snackbar | 3000–4000 ms | Temps de lecture minimal. |

### 8.3 Courbes

- **Standard** : `Curves.easeInOutCubic` (ou `Curves.fastEaseInToSlowEaseOut` si disponible).
- **Entree** : `Curves.easeOutCubic` — elements qui apparaissent.
- **Sortie** : `Curves.easeInCubic` — elements qui disparaissent.
- **Bounce/Elastic** : **interdits**. Trop agressifs pour un public senior.

### 8.4 Transitions

- **PageRouteBuilder** personnalise pour les transitions non standard (splash, analyse).
- **FadeTransition** : entre ecrans de meme niveau semantique (Analysis -> Result).
- **SlideTransition** : entre ecrans de niveaux differents (Home -> Analysis, PlayHub -> Challenge).
- **SharedAxisTransition** (Material 3) : optionnel si le package `animations` est integre, mais pas obligatoire.

### 8.5 Loading

- **AnalysisScreen** : pas de spinner circulaire isole. Texte narratif + `LinearProgressIndicator`.
- **Boutons** : `CircularProgressIndicator` blanc dans le bouton primary lors de `isLoading`.
- **Pull-to-refresh** : non utilise (pas de contenu dynamique a rafraichir).

### 8.6 Hero

- **Pas de Hero animations** dans ce prototype. Trop complexe a calibrer avec les illustrations, et non essentiel a l'experience.

### 8.7 Bottom Sheets

- **Entree** : glissement depuis le bas, `Curves.easeOutCubic`, 300 ms.
- **Fond** : fondu du scrim (gris) en parallele, 300 ms.
- **Fermeture** : glissement vers le bas ou tap sur le scrim, `Curves.easeInCubic`, 200 ms.
- **Handle** : barre de prehension visible des l'ouverture, sans animation specifique.

---

## 9. Accessibilite

### 9.1 WCAG 2.1 AA

- **Contrastes** : tous les rapports de contraste texte/fond doivent etre >= 4.5:1 pour le texte normal, >= 3:1 pour le texte 18 sp+ ou gras 14 sp+.
- **Verifications obligatoires** :
  - `kPrismaPrimary` (#0F9E96) sur blanc : ~3.7:1 — **non conforme pour texte petit**. Utiliser `kPrismaPrimary` uniquement pour les fonds de boutons avec texte blanc, ou texte blanc sur fond turquoise. Ne jamais utiliser #0F9E96 comme couleur de texte sur fond blanc.
  - `kPrismaTextPrimary` (#1A1A1A) sur `kPrismaBackground` (#EFF6F5) : ~15:1 — conforme.
  - `kPrismaTextSecondary` (#5C5C5C) sur `kPrismaBackground` : ~7:1 — conforme.
  - `kPrismaOnSecondary` (#1A1A1A) sur `kPrismaSecondaryLight` (#FDF5E6) : ~14:1 — conforme.

### 9.2 Tailles

- **Texte minimum lisible** : 14 sp.
- **Texte de base** : 16 sp.
- **Titres** : 18–24 sp.
- **Hint/placeholder** : 14 sp minimum, couleur `kPrismaTextTertiary`.

### 9.3 Touch Targets

- **Minimum** : 48×48 dp conformement WCAG 2.5.5 (Target Size).
- **Boutons** : hauteur 56 dp, pleine largeur ou min 200 dp.
- **Cartes tappables** : padding interne genereux (20 dp) pour agrandir la zone reactive.
- **Icones actionnables** : min 48×48 dp, meme si l'icone visuelle fait 24 dp.

### 9.4 Screen Readers

- **Semantics** : chaque bouton, carte tappable et champ de saisie doit avoir un `semanticLabel` explicite.
- **Headings** : les titres d'ecran (`SectionHeader`, conclusion `ResultScreen`) sont marques `header: true` via `Semantics`.
- **Images** : toutes les illustrations ont un `semanticLabel` descriptif (ex: `"Deux personnes discutant en regardant un telephone"`).
- **Chargement** : `AnalysisScreen` annonce `"Analyse en cours"` via `SemanticsService.announce` a l'entree.
- **Resultat** : `ResultScreen` annonce la conclusion comme heading et la liste des facettes comme list.

### 9.5 Police

- **Atkinson Hyperlegible** : formes de lettres tres distinctes (ex: 'a' et 'o' differenciees, 'I' majuscule avec barres).
- **Fallback Inter** : si probleme d'integration Flutter, Inter reste une police hautement lisible.
- **Pas de serif** : police sans-serif uniquement, plus lisible a l'ecran.

### 9.6 Accessibilite technique Flutter

- **Tous les boutons** : utiliser `ElevatedButton`, `OutlinedButton`, `TextButton` de Material 3 (pas de `GestureDetector` seul sur un `Container` sans role semantique).
- **Champs de saisie** : `TextField` avec `decoration` contenant `labelText` ou `hintText` pour le lecteur d'ecran.
- **Cartes tappables** : envelopper dans `InkWell` + `Material` avec `semanticLabel`.
- **Animations** : respecter `MediaQuery.disableAnimations` ou `AnimationStatus.dismissed` si l'utilisateur a active la reduction des mouvements systeme.

---

## 10. Fake Backend

### 10.1 Architecture

Le prototype n'a pas de backend reel. L'architecture backend est simulee via un pattern Repository + Service local pour garantir que le remplacement par une vraie API se fasse sans refactoring majeur.

```
Presentation (Provider) -> Repository (Interface) -> Service (Mock/Local)
```

### 10.2 Repositories

Chaque repository definit un contrat (classe abstraite ou interface Dart) avec une implementation `Mock` ou `Local`.

| Repository | Methode | Retour | Description |
|---|---|---|---|
| `AnalysisRepository` | `analyzeContent(String content, ContentType type)` | `Future<AnalysisResult>` | Delai simule 1.5–3s, puis retourne un resultat predefini selon le type. |
| `ChallengeRepository` | `generateSession()` | `Future<ChallengeSession>` | Retourne 3–4 defis tires aleatoirement depuis `challenges.json`. |
| `ArticleRepository` | `getArticles()` | `Future<List<Article>>` | Charge `articles.json` via `LocalJsonLoader`. |
| `TipRepository` | `getDailyTip()` | `Future<Tip>` | Selectionne un conseil aleatoirement depuis `tips.json`. |

### 10.3 Services

- **MockDelayService** : simule un delai reseau avec `Future.delayed(Duration(milliseconds: randomBetween(1500, 3000)))`.
- **LocalJsonLoader** : charge un fichier JSON des assets via `rootBundle.loadString()`, parse avec `dart:convert`, map vers les modeles Dart.

### 10.4 JSON local

Fichiers embarques dans `assets/json/` :

- **analysis_results.json** : 6 a 10 resultats pre-enregistres (3 confiance elevee, 3 incertitude, 2 erreur). Chaque entree contient les 4 facettes + conclusion + actions.
- **challenges.json** : 12 defis minimum (4 par indice MIL : ombres, source, incoherence, manipulation emotionnelle). Chaque defi contient question, options, bonne reponse, explication, articleId lie.
- **articles.json** : 4 a 6 articles statiques. Chaque article : id, titre, resume, tempsLecture, corps.
- **tips.json** : 8 a 10 conseils rotatifs. Chaque conseil : id, texte, articleId lie.

### 10.5 Simulation des delais

- **Analyse** : delai variable 1.5s (lien court) a 3.0s (image complexe). Le `LoadingCard` affiche les etapes narratives en synchronisation avec la progression (0-30%, 30-60%, 60-90%, 90-100%).
- **Chargement initial** : aucun delai artificiel pour les ecrans statiques (Home, PlayHub, Resources). Les donnees sont chargees en memoire au demarrage de l'app.

### 10.6 Mock Data

- **Resultats d'analyse** : predefinis, pas d'IA reelle. Le contenu soumis par l'utilisateur n'est pas reellement analyse ; le systeme selectionne un mock en fonction du `ContentType` ou de maniere cyclique.
- **WhatsApp** : conversation entierement statique, hardcodee dans un widget dedie. Pas d'envoi, pas de reception dynamique.
- **Trust Circle** : le partage simule affiche un bottom sheet avec les icones de reseaux, mais le tap ne declenche que un Snackbar `"C'est note"`.

### 10.7 Preparation au backend reel

- **Points d'injection** : chaque repository a un constructeur nomme `fromApi({required ApiClient client})` ou une factory `RepositoryProvider` qui switch entre `Mock` et `Api` selon `AppConfig.isMock`.
- **Modeles** : utiliser `json_serializable` ou `freezed` pour generer les methodes `fromJson`/`toJson` automatiquement. Cela garantit la compatibilite future avec les payloads API.
- **Gestion d'erreur** : les repositories mock simulent deja des cas d'erreur (timeout, format invalide) pour valider que l'UI gere correctement les etats d'erreur avant l'arrivee du backend.

---

## 11. Conventions Flutter

### 11.1 Style Guide

- **Pas de `new`** : utiliser implicitement le constructeur (`MyClass()` pas `new MyClass()`).
- **Trailing commas** : obligatoires sur toutes les listes, maps et parametres multi-lignes pour un diff propre.
- **Guillemets simples** : pour toutes les chaines Dart (`'texte'`).
- **Noms explicites** : pas de `var` pour les types complexes ; `final` obligatoire pour toutes les variables non reassigenes.

### 11.2 Decoupage des widgets

- **Regle du 150** : un widget (ecran ou composant) ne doit pas depasser 150 lignes. Au-dela, extraire un sous-widget prive ou public.
- **Un widget = un fichier** : sauf pour les widgets prives tres petits (moins de 30 lignes) qui restent dans le fichier parent.
- **Separation data/UI** : aucun appel `rootBundle`, `http` ou `jsonDecode` dans un widget. Tout passe par le repository injecte dans le provider.

### 11.3 State Management recommande

**Decision d'ingenierie** : `Provider` + `ChangeNotifier` pour le prototype hackathon.  
**Raison** : courbe d'apprentissage faible, zero boilerplate excessif, suffisant pour 4 providers et 6 ecrans.  
**Alternative acceptee** : `Riverpod` si un membre de l'equipe est deja familiar ; sinon, rester sur Provider pour ne pas perdre de temps.

**Regles** :
- Un provider par domaine metier (`AnalysisProvider`, `ChallengeProvider`, `HomeProvider`).
- Pas de `setState` dans les ecrans sauf pour les interactions locales pures (animation, controller de texte).
- Les providers sont declares au niveau de `App` (au-dessus de `MaterialApp`) via `MultiProvider`.

### 11.4 Const

- **Obligatoire** : tout widget `StatelessWidget` doit avoir un constructeur `const` et etre appele avec `const` des que possible.
- **Exception** : les widgets qui recoivent des donnees dynamiques (texte d'un controller, contenu d'un JSON) ne peuvent pas etre `const`.
- **Performance** : `const` reduit les rebuilds inutiles et ameliore les performances sur les appareils bas de gamme (cible senior = anciens telephones potentiellement).

### 11.5 Performance

- **Pas de `ListView.builder` pour les listes courtes** : les listes statiques (4-6 articles, 4 facettes) utilisent `Column` ou `ListView` standard. `ListView.builder` est reserve aux listes potentiellement longues (roadmap).
- **Images** : utiliser `precacheImage` au demarrage pour les illustrations de Home afin d'eviter le flash blanc.
- **Animations** : utiliser `AnimationController` avec `vsync: this` uniquement dans les `StatefulWidget` qui en ont besoin. Disposer les controllers dans `dispose()`.
- **Pas de rebuilds inutiles** : les providers notifient uniquement quand l'etat change reellement (comparaison d'egalite avant `notifyListeners()`).

### 11.6 Organisation des fichiers

- **Import ordre** : `dart:` -> `package:flutter` -> `package:prisma` (relatifs) -> `package:externe`. Separes par une ligne vide.
- **Partie privee** : les widgets prives (`_MonWidget`) sont places en bas du fichier, apres le widget public.

### 11.7 Commentaires

- **Doc comments** (`///`) obligatoires sur tous les composants du Design System et sur les methodes publiques des repositories.
- **Pas de commentaires inutiles** : ne pas commenter ce qui est evident (`// incremente i`).
- **TODOs** : marques `// TODO(hackathon): description` pour tout ce qui est temporaire ou simule.

### 11.8 Tests

- **Scope hackathon** : les tests unitaires et widget sont souhaites mais non bloquants pour la livraison. Priorite au prototype fonctionnel.
- **Minimum viable** : un test de contraste par composant critique (boutons, cartes, inputs) via `flutter_test` + `golden_toolkit` si le temps le permet.
- **Tests d'integration** : un seul test end-to-end couvrant le parcours complet `Home -> Import -> Analysis -> Result -> Fermer`.

### 11.9 Lint

- **Fichier `analysis_options.yaml`** :
```yaml
include: package:flutter_lints/flutter.yaml

linter:
  rules:
    prefer_const_constructors: true
    prefer_const_literals_to_create_immutables: true
    avoid_print: true
    prefer_single_quotes: true
    always_use_package_imports: true
```
- **Zero warning** a la compilation. Tout warning est traite comme une erreur avant merge.

---

## 12. Roadmap technique

### 12.1 Ce qui est simule dans ce prototype

| Element | Simulation | Remplacement futur |
|---|---|---|
| Detection IA (deepfake, analyse image) | Reponse predefinie selon le type de contenu soumis | Integration API de detection (ex: Truepic, Sensity, ou API interne) |
| Delai d'analyse | `Future.delayed()` aleatoire | Vrai delai reseau + gestion de file d'attente |
| WhatsApp forward | Ecran statique imitant WhatsApp | Integration API WhatsApp Business / Meta Cloud |
| Trust Circle partage | Bottom sheet visuel sans envoi reel | Intent natif de partage + backend de notification push |
| Contenu educatif | JSON statique embarque | CMS headless (Strapi, Sanity) ou API interne |
| Progression utilisateur | Non persistante (en memoire) | Base de donnees locale (Hive/Isar) + backend utilisateur |

### 12.2 Ce qui est reel (MVP)

| Element | Statut | Notes |
|---|---|---|
| UI/UX complete des 6 ecrans | MVP reel | 100 % fonctionnel, navigable, fidèle au Design Bible. |
| Design System complet | MVP reel | Tous les composants DS sont codés et réutilisables. |
| Navigation & transitions | MVP reel | Routes, bottom sheets, dialogs, retours. |
| Session "Real or Fake" | MVP reel | 3-4 defis statiques avec feedback pedagogique. |
| Ressources MIL | MVP allégé | 4-6 articles statiques, pas de CMS. |
| Accessibilite WCAG AA | MVP reel | Contraste, tailles, touch targets, screen readers. |

### 12.3 Preparation du passage en production

- **Architecture** : separation claire `data/repositories` / `presentation` permet de remplacer les implementations `Mock` par des implementations `Api` sans toucher aux ecrans.
- **Modeles** : utiliser `freezed` + `json_serializable` pour generer automatiquement le parsing JSON. Les modeles actuels sont deja compatibles `fromJson`.
- **Configuration** : `AppConfig` centralise tous les flags (`isMock`, `apiBaseUrl`, `timeout`). Un seul fichier a modifier pour basculer en mode production.
- **CI/CD** : configurer Codemagic ou GitHub Actions pour le build automatique des APK/IPA des la fin du hackathon.
- **Telemetrie** : ajouter `firebase_analytics` (ou equivalent) post-hackathon pour mesurer les parcours utilisateurs reels sans effort de refactoring.

---

## Annexes

### A. Checklist pre-merge

- [ ] Aucun `print()` en production (remplace par `Logger`).
- [ ] Aucun `TODO(hackathon)` non resolu.
- [ ] Toutes les routes sont testees manuellement (navigation complete).
- [ ] Contrastes verifies sur les 6 ecrans (simulation daltonisme si possible).
- [ ] Texte scaler teste à 1.3x sans debordement.
- [ ] Splash teste sur Android et iOS (temps de 1.0–1.2s).
- [ ] Const-correctness verifiee (`prefer_const_constructors` passe).
- [ ] Aucun asset manquant (pubspec.yaml synchronise).

### B. Glossaire

- **DS** : Design System.
- **MIL** : Media and Information Literacy (EMI en francais).
- **MVP** : Minimum Viable Product.
- **WCAG** : Web Content Accessibility Guidelines.
- **dp** : density-independent pixels (logique Flutter).
- **sp** : scalable pixels (texte Flutter).

---

*Document genere le 2026-08-03. Version 1.0. Toute modification post-generation doit etre tracee dans le journal des decisions du projet.*
