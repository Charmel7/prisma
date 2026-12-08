# PRISMA — Design Bible v1.0

*Document de référence pour le design du prototype UNESCO Youth Hackathon 2026.*

---

## 1. Vision & positionnement

PRISMA n'est pas un détecteur de fake news ni une autorité qui rend un verdict. C'est un **compagnon de confiance** qui aide la personne — seniors en priorité — à développer sa propre capacité à évaluer un contenu numérique.

La promesse n'est pas *« nous allons vous dire si c'est vrai »*, mais *« nous allons vous aider à comprendre et décider par vous-même »*.

**Théorie du changement** (reprise de la proposition) :
1. Vérifier un contenu douteux (IA + support humain)
2. Comprendre pourquoi il est douteux (explication en langage clair)
3. Pratiquer régulièrement (jeux, scénarios)
4. Développer des réflexes MIL internalisés
5. Dépendre de moins en moins de PRISMA

Le succès ne se mesure pas au nombre de contenus vérifiés, mais à la vitesse à laquelle l'utilisateur n'a plus besoin de vérifier.

**Règle produit** : PRISMA n'analyse jamais pour répondre. Il analyse pour expliquer. Cette règle tranche toute ambiguïté future entre "détecter", "vérifier" et "accompagner" — ce sont trois mots pour la même chose tant que la sortie reste une explication, jamais un verdict fermé.

---

## 1bis. Récit de marque — la métaphore du prisme

Un prisme ne crée pas la lumière. Il la révèle. Il montre qu'une même lumière contient plusieurs couleurs.

Autrement dit : une information n'a pas qu'une seule facette. Il faut apprendre à l'observer sous plusieurs angles. C'est la métaphore de la Media and Information Literacy.

**Signature narrative** : PRISMA ne vérifie pas, il révèle les perspectives.

À réserver au récit et au pitch (jury, présentation, storytelling) — l'interface elle-même reste au verbe simple et concret ("Vérifier quelque chose", pas "Révéler") pour rester immédiatement compréhensible par un public senior. Le seul endroit où la métaphore s'incarne visuellement dans l'interface, c'est l'écran Résultat (voir 7.4).

---

## 2. Personnalité

**Archétype** : le bibliothécaire moderne — calme, patient, cultivé, jamais autoritaire, toujours prêt à expliquer sans juger.

**Valeurs** : clarté, bienveillance, curiosité, confiance en soi, autonomie.

**Émotions recherchées** : calme, réassurance, curiosité, fierté d'apprendre.

**À éviter absolument** : peur, urgence artificielle, culpabilisation, paternalisme, dépendance à l'IA.

---

## 3. Voix & ton

- Toujours expliquer avant de recommander.
- Valoriser la tentative et la progression plutôt que la seule bonne réponse.
- Langage simple, précis, jamais technique.
- Jamais de vocabulaire anxiogène ("Danger", "Alerte", "Erreur critique").
- L'IA n'est jamais présentée comme infaillible.

**Lexique — dire au lieu de** :

| Au lieu de | Dire |
|---|---|
| Analyse terminée | Nous avons terminé notre vérification |
| Image suspecte | Certains éléments méritent d'être examinés de plus près |
| Erreur | Ce n'est pas encore tout à fait ça |
| Contenu faux | Nous avons trouvé plusieurs éléments à considérer |
| Chargement... | Nous regardons la source... |
| Réessayer | Essayer autrement |

---

## 4. Direction artistique

- Univers lumineux, aéré, humain — pas un outil de cybersécurité.
- Espaces blancs généreux, formes arrondies.
- Illustrations centrées sur les personnes et les relations intergénérationnelles.
- **À éviter** : boucliers, cadenas, radars, alertes rouges, esthétique "dashboard de sécurité".

---

## 4bis. Philosophie d'interaction

PRISMA accompagne un raisonnement, il ne délivre pas une vérité. L'utilisateur participe toujours au processus — jamais une expérience où il attend passivement un résultat.

- **Observer avant d'agir** : quand c'est pertinent, solliciter le regard de l'utilisateur avant l'intervention de l'IA.
- **Expliquer avant de conclure** : montrer les indices observés avant leur signification. On ne commence jamais par "c'est faux", mais par "nous avons remarqué...".
- **Donner plusieurs perspectives** : une information n'est jamais évaluée sur un seul critère.
- **Toujours laisser une action utile** : aucun écran n'est une impasse — approfondir, demander un avis, apprendre pourquoi, réessayer.
- **Valoriser la progression** : récompenser la régularité et la curiosité, pas seulement la performance.

**Règle signature** : *l'IA parle en dernier.* L'utilisateur observe, réfléchit, répond éventuellement — puis PRISMA apporte son analyse. Ça matérialise concrètement la philosophie MIL : on apprend à réfléchir avant de consulter l'IA.

---

## 5. Les 7 principes de design

| Principe | Ce que ça veut dire concrètement |
|---|---|
| **Teach, don't tell** | Chaque écran enseigne quelque chose, même quand il répond à un doute ponctuel |
| **Calm before action** | Aucune urgence artificielle, même face à un contenu potentiellement dangereux |
| **People before AI** | L'humain (l'utilisateur, un proche via Trust Circle) reste décisionnaire — l'IA informe, ne décide pas |
| **Accessible by default** | Pensé pour un public senior dès la conception, pas en correction a posteriori |
| **Every interaction teaches** | Même un écran de résultat négatif est une occasion d'apprentissage |
| **Simplicity creates confidence** | Un écran surchargé produit de l'anxiété, pas de la clarté |
| **Trust through transparency** | On montre les indices avant la conclusion — jamais un verdict brut sans justification |

---

## 6. Architecture de navigation (validée pour ce prototype)

Le document de brainstorm proposait une navigation à 5 piliers (Vérifier / Apprendre / Ensemble / Mon parcours / Plus). **Ce n'est pas le scope du prototype hackathon.** La proposition officielle ne couvre que 2 piliers, et c'est ce qui est retenu ici :

**Home = un hub, pas un dashboard.** Aucune statistique, aucun widget. Message d'accueil court : *« Un doute ? Regardons cela ensemble »*. Deux branches en sortent :

- **Vérifier** (j'ai un doute) → Partager/Importer → Analyse → Résultat
- **Apprendre** (je veux progresser) → Jouer

Le Résultat peut proposer, en sortie occasionnelle et non systématique, un lien vers Jouer — jamais l'inverse.

**Règles de navigation retenues** (issues du brainstorm, toujours valables à cette échelle réduite) :
- Retour toujours possible, aucun écran "sans issue".
- Pas plus de deux niveaux de profondeur (Accueil → Section → Détail).
- Un seul bouton d'action principal par écran.

---

## 7. Les écrans du prototype

### 7.1 Home
Porte d'entrée. Pas de dashboard, pas d'avatar, pas de statistique, pas de menu hamburger, pas de barre de navigation en bas (écran autonome).

**Structure** (version finale — cartes à illustrations humaines, pas de hero séparé) :
- Message d'accueil court : *« Un doute ? Regardons cela ensemble »*
- **Carte principale, fond plein turquoise** — **Vérifier une information** : illustration d'une vraie scène humaine intégrée (ex. deux personnes qui regardent un téléphone ensemble), texte clair en surimpression, bouton blanc/clair avec icône loupe ou coche (jamais un "+"). Occupe naturellement le plus de place.
- **Grille 2 colonnes, fonds pastel teintés** (pas blanc, pas saturé) : **Explorer** (fond doré très clair, illustration d'une personne en train de lire, détendue → mène vers Ressources MIL) / **Défis** (fond violet très clair, illustration d'une personne qui interagit brièvement avec son téléphone, un petit indice d'horloge → mène vers la session de 2 minutes) — jamais de médaille, trophée ou symbole de classement
- **Citation en bas, fond neutre calme** : *« Le saviez-vous ? »* + un conseil pratique qui change régulièrement (ex. *« Une image impressionnante n'est pas toujours une preuve »*) + lien discret **« Découvrir pourquoi »**

**Fond de page** : teal très pâle `#EFF6F5`, jamais blanc pur — c'est le contraste entre les cartes colorées et ce fond qui donne le "punch" recherché, pas une teinte supplémentaire sur les cartes. Toutes les combinaisons texte/fond doivent respecter WCAG AA, y compris sur les fonds colorés.

Chaque illustration doit représenter une **personne**, jamais seulement un objet ou une icône — cohérent avec "les gens sont le sujet, pas l'outil". Pas d'effet verre/flou (glassmorphism) : l'élévation se fait par ombre douce uniquement, pour préserver le contraste nécessaire à un public senior.

Deux variantes seulement (pas de système complexe) :
- **Premier lancement** : accueil neutre
- **Retour utilisateur** : salutation qui reconnaît le retour, ton uniquement — sans statistiques ni score affiché

### 7.2 Partager / Importer — chemin manuel natif

**Structure simplifiée** (un champ unique intelligent plutôt que 3 cartes empilées) :
- Un seul grand champ de saisie : *« Collez un lien ou un texte ici »* — détection automatique du type (lien si le contenu commence par "http", texte sinon), pas de choix à faire par l'utilisateur
- Un bouton secondaire distinct en dessous : **« Ou importer une image »**

États : vide → rempli (vignette simple, pas de métadonnées) → erreur (message calme, non bloquant, jamais technique, affiché uniquement quand une erreur survient réellement — jamais par défaut).

**Formats acceptés pour ce prototype** : image (jpg/png), lien web, texte collé. Vidéo, audio et PDF sont explicitement hors scope — à traiter comme un message d'erreur calme s'ils sont soumis, pas comme une fonctionnalité à construire.

Sortie : un bouton unique vers Analyse, visuellement désactivé (gris/atténué) tant qu'aucun contenu n'est présent, actif (turquoise plein) une fois rempli.

Icônes : Material Symbols Rounded uniquement, cohérentes entre elles — pas d'icônes gestuelles/tutoriel, pas de clipart, pas d'emoji, aucune fioriture décorative.

### 7.2 bis. Canal séparé — forward WhatsApp

**Statut explicite** : ce canal fait officiellement partie du prototype présenté au jury (pas juste une slide), mais reste une **maquette simulée** — aucune intégration WhatsApp réelle pour ce prototype.

Chemin distinct, à traiter comme un fil de conversation WhatsApp simulé, pas comme un écran natif. L'utilisateur reste dans WhatsApp : il transfère un message douteux vers un numéro PRISMA dédié, et reçoit la réponse dans la même conversation. À maquetter séparément du parcours natif.

### 7.3 Analyse

Version intermédiaire (rapidité + règle signature préservée) : pas de question obligatoire avant le traitement — l'analyse démarre immédiatement après soumission. L'écran reste néanmoins narratif, pas un simple spinner.

**1. État de traitement (démarre automatiquement)**
- Succession de 3-4 messages courts qui narrent ce qui est examiné : "Nous regardons la source...", "Nous examinons les visages...", "Nous vérifions le contexte..."
- Indicateur de progression discret, pas de pourcentage précis affiché

**2. Cas long délai**
- Si le traitement dépasse quelques secondes : message rassurant, jamais anxiogène — "Cela demande un peu plus de temps, merci de patienter"

**3. Cas d'erreur**
- Retour à Partager/Importer avec message calme, non technique

**Sortie** : transition automatique vers Résultat une fois le traitement terminé — aucune action requise de l'utilisateur.

### 7.4 Résultat

**Ordre définitivement verrouillé** — facettes avant conclusion (ne plus rouvrir ce point) :
1. Les facettes, présentées comme des cartes successives, toujours le même ordre — chacune : icône + titre + explication de deux lignes maximum :
   - Source
   - Image / contenu
   - Contexte
   - Ce que PRISMA a observé (parle en dernier, cohérent avec la règle signature)
2. Conclusion en langage clair, une seule phrase, très visible — jamais de pourcentage, jamais de jargon (ex. *« Cette information mérite d'être vérifiée avec prudence »*)
3. Actions : Primary **« Partager à un proche »** (Trust Circle) · Secondary **« Comprendre davantage »** · Tertiary **« Essayer un exercice similaire »** · **« Fermer »**

Les facettes sont présentées comme des **cartes distinctes d'une même carte-mère** plutôt qu'une liste plate — incarnation visuelle directe de la métaphore du prisme, sans ajouter de jargon. La décision finale reste toujours à la personne.

**États** : confiance élevée (conclusion affirmative) / incertitude (*« Nous ne sommes pas certains. Voici les éléments qui nous font hésiter »*, ton identique, jamais forcé).

**Trust Circle** (action de sortie, pas un écran séparé) : si l'analyse ne suffit pas à convaincre, l'utilisateur partage le contenu original **+ l'analyse IA** à un proche sur un réseau social pour avoir un second avis.

### 7.5 Jouer

Une seule mécanique — Real or Fake, reformulée en session guidée courte plutôt qu'un jeu à parties indéfinies. **Pas de système de progression persistant** ("Prisme" ou équivalent) pour ce prototype — trop lourd à construire en un mois, hors scope volontairement.

- Accroche : **« Entraînons-nous pendant deux minutes »** → bouton « Commencer »
- 3-4 défis courts, chacun ciblant un seul indice MIL (ombres, source, incohérence, manipulation émotionnelle)
- Contenu varié selon le défi (image, vidéo, publication, article, message) — les réponses proposées s'adaptent au type de contenu plutôt qu'un binaire unique forcé (ex. *Fiable / À vérifier* ou *Authentique / Généré par IA*)
- Feedback pédagogique immédiat après chaque défi : jamais "Erreur", toujours l'indice principal qui permettait d'analyser le contenu, avec un lien discret optionnel **« Pourquoi est-ce un bon indice ? »** ouvrant une fiche concise (ce qu'il faut observer, pourquoi c'est utile, un exemple, une astuce) sans quitter la session
- Fin de session : compétences pratiquées, pas de score/pourcentage/étoiles/classement — ex. "✓ Vérifier une source · ✓ Observer une image"
- Une seule carte additionnelle sur le hub : **Découvrir** (une ressource éducative statique)

Scope volontairement réduit : deux éléments seulement sur le hub (session + Découvrir), plus léger à construire et à comprendre.

### 7.6 Ressources MIL (nouveau)

Écran léger, pas une bibliothèque avec catégories ou recherche : une liste statique de **4 à 6 cartes-articles**, chacune avec un titre, un résumé de deux lignes maximum, et un temps de lecture indicatif.

**Tous les points d'entrée "En apprendre plus" / "Comprendre davantage" mènent ici** plutôt que vers des ressources isolées et différentes : le lien "Comprendre davantage" en Résultat, le bouton "En apprendre plus" de la carte Découvrir en Jouer, et le lien "Pourquoi est-ce un bon indice ?" en session d'entraînement peuvent tous pointer vers cet écran (ou vers un article précis de la liste selon le contexte).

Contenu 100% statique pour ce prototype — pas de CMS, pas de mise à jour dynamique.

---

## 8. Design system (bases pour Stitch / Flutter)

### Couleurs — version confiante, validée

Même trio que le brainstorm original (turquoise / jaune / violet), mais saturation assumée plutôt qu'adoucie, sur fond teinté plutôt que blanc pur — pour un rendu plus proche d'Apple, RadioFrance ou MiniPay que d'une palette pastel.

| Rôle | Couleur | Hex |
|---|---|---|
| Primaire | Turquoise confiant | `#0F9E96` |
| Secondaire | Jaune doré (apprentissage, découverte) | `#F4A93B` |
| Accent | Violet (clin d'œil au prisme) | `#7C6FE0` |
| Fond neutre | Teal très pâle, pas blanc pur (light mode uniquement pour ce prototype) | `#EFF6F5` |

**États** (WCAG AA, jamais dominants) : succès = vert, attention = orange, erreur = rouge — utilisés uniquement quand réellement nécessaire, jamais comme couleur de fond principale.

**Clin d'œil UNESCO** : bleu officiel `#0077D4` (Pantone 285), réservé à un usage ponctuel et volontaire — badge ou mention de crédit ("Proposé pour le UNESCO Youth Hackathon 2026"), par exemple sur le splash ou l'écran de pitch. Jamais mélangé dans la palette principale des cartes ou boutons — la marque PRISMA reste turquoise/or/violet.

### Typographie
- **Police principale** : Atkinson Hyperlegible — conçue pour la lisibilité des personnes malvoyantes/seniors, formes de lettres très distinctes.
- **Fallback** : Inter, si l'intégration Flutter pose problème.
- Taille de base 16px minimum, interligne généreux (1.5–1.7), un seul poids gras.

### Structure & composants
- Grille 8 px.
- Rayons : petits composants 12px, cartes 20px, bottom sheets 28px — accueillant sans tomber dans le "cartoon".
- Boutons : une seule hiérarchie (Primary plein / Secondary contour / Tertiary texte), un seul bouton Primary par écran.
- Composant central : la carte — chaque carte répond à une seule question, jamais deux.
- Icônes : Material Symbols Rounded.
- Illustrations : vectorielles simples, personnages réalistes, diversité intergénérationnelle — jamais de robot, de puce IA ou de cerveau numérique. Proportions naturalistes plutôt que très arrondies/cartoon — le public est adulte, le ton doit rester chaleureux sans devenir enfantin. Éviter les combinaisons de couleurs trop nombreuses et trop vives en simultané sur un même écran (fond pâle + une seule carte franchement colorée, pas plusieurs zones saturées en même temps).
- Motion : lent, fluide, discret, 300ms maximum — le mouvement explique, il n'impressionne pas.

### Composants de référence ("Core Components")
Liste à formaliser avant le développement Flutter (pas de passage par Figma — aucun membre de l'équipe ne l'utilise) : Bouton, Carte, Champ de saisie (Input), Alerte, Bottom Sheet, Chip, Tag, Illustration.

### Production des illustrations — comment obtenir un set cohérent

Le vrai problème rencontré jusqu'ici n'était pas le style choisi, mais l'absence d'ancrage entre deux générations : chaque prompt était réinterprété différemment par l'outil (police qui change, couleurs qui dérivent, proportions qui varient). Deux façons de le résoudre, à choisir selon le temps disponible :

**Option A — rester sur Stitch/Gemini, mais ancrer chaque génération sur une image de référence.** Une fois une illustration validée (ex. celle de Home), la joindre en pièce jointe à chaque nouveau prompt avec l'instruction explicite "match this exact illustration style, line weight, and color treatment". C'est gratuit et ne demande pas de nouvel outil, mais reste approximatif — chaque outil réinterprète la référence à sa manière.

**Option B — utiliser une bibliothèque d'illustrations personnalisables, type Blush (blush.design).** Pas un générateur par prompt : on choisit un style de personnage déjà dessiné par un illustrateur, puis on personnalise directement (couleurs, vêtements, pose) via des menus, pas du texte à deviner. Toutes les illustrations viennent du même style de base, donc la cohérence est garantie par construction. Téléchargements illimités en PNG sur le plan gratuit (le SVG modifiable est réservé au plan payant, mais le PNG suffit pour ce prototype). Aucune courbe d'apprentissage.

*(Recraft envisagé initialement, écarté : prise en main difficile et limite de 3 images/jour en gratuit trop contraignante pour un usage réel.)*

Dans les deux cas : générer d'abord 2-3 illustrations "modèles" (une scène à deux personnages, une personne seule en lecture, une personne avec son téléphone) et les valider avant de décliner sur les 6 écrans — pas l'inverse.

### Transitions & responsive
- Transitions entre écrans : fondu/glissement léger, toujours sous 300ms (le splash reste la seule exception, voir 8bis).
- Cible : mobile uniquement pour ce prototype. Pas de comportement tablette à prévoir.

---

## 8bis. Logo & splash

**Logo** : un triangle (prisme) traversé par un rayon neutre, qui ressort divisé en trois rayons colorés (turquoise, jaune, violet — les couleurs de marque). Monogramme géométrique abstrait, pas un personnage ni une icône figurative — cohérent avec le principe "l'utilisateur est le héros" et l'interdiction de personnifier l'IA. Se décline facilement en petit format (favicon, icône d'app).

**Pas de mascotte** — contredirait directement le positionnement du produit (l'IA reste discrète, jamais un personnage).

**Splash screen** : fond `#EFF6F5` (cohérent avec le reste de l'app), le triangle apparaît d'abord vide (contour seul), puis les trois rayons colorés se dessinent l'un après l'autre — le prisme "révèle" plutôt que de simplement s'afficher. Durée courte, 1 à 1,2 seconde maximum, puis transition vers Home. Volontairement plus long que la règle des 300ms du design system : c'est un moment de marque, pas une micro-interaction UI.

*Version de départ — à affiner lors du passage en maquette (proportions, épaisseur des rayons).*

---

## 9. Checklist qualité — un écran est réussi si :

- il est compris en moins de 3 secondes ;
- il répond à une seule question utilisateur ;
- il comporte une seule action principale ;
- il réduit la charge cognitive plutôt que de l'augmenter ;
- il enseigne quelque chose, même minime ;
- il renforce la confiance plutôt que l'inquiétude ;
- il respecte WCAG AA ;
- il est réalisable en Flutter sans complexité excessive.

**La question unique de chaque écran** (pour vérifier ce critère concrètement) :

| Écran | Question à laquelle il répond |
|---|---|
| Home | Que voulez-vous faire ? |
| Partager / Importer | Que voulez-vous vérifier ? |
| Analyse | Que regardons-nous ? |
| Résultat | Qu'avons-nous trouvé ? |
| Jouer | Que voulez-vous apprendre ? |

---

## 10. Ce qui a été volontairement retiré du brainstorm original

Pour éviter toute confusion future, voici ce qui existait dans le document de brainstorm mais n'est **pas** repris ici, avec la raison :

- **Navigation à 5 piliers** (Vérifier/Apprendre/Ensemble/Mon parcours/Plus) — dépasse le scope du prototype hackathon (6 écrans validés : Home, Partager/Importer, Analyse, Résultat, Jouer, Ressources MIL — plus le canal WhatsApp en maquette simulée).
- **Écran "Observer" séparé** — n'existe pas dans la proposition ; l'observation reste une micro-interaction possible dans Analyse, pas un écran à part.
- **Trust Circle comme écran dédié** — c'est une action de sortie depuis Résultat, pas une destination de navigation.

---

## 11. Frontières de scope — Simulé / MVP / Roadmap

Pour éviter toute dérive de scope pendant la construction :

| Élément | Statut pour ce prototype |
|---|---|
| Home, Import manuel, Analyse, Résultat, Real or Fake | **MVP réel** — à construire entièrement |
| Fil WhatsApp | **Maquette simulée**, présentée dans la démo, aucune intégration réelle |
| Détection IA | **Simulée** dans le prototype (réponses préparées), pas de vraie détection deepfake à ce stade |
| Trust Circle | **Simulé** — le partage déclenche l'action visuelle, pas un vrai envoi |
| Scam of the Day, Weekly Explainers | **Roadmap** — visibles comme "à venir", non construits |
| Progression utilisateur / Mon parcours / "Prisme" | **Roadmap** — non prévu dans ce prototype |
| Contenu éducatif (Ressources MIL) | **MVP allégé** — 4-6 articles statiques, pas de CMS, pas de bibliothèque avec catégories/recherche |

---

## 12. Journal des décisions

Historique court, du plus récent au plus ancien — pour voir en un coup d'œil ce qui est tranché sans relire tout le document.

- **Fond de page** : teal très pâle `#EFF6F5` fixé en hex précis (l'instruction "neutre chaud" était ignorée par les générateurs, qui retombaient sur du blanc).
- **Palette "Éditorial vif" (marine primaire)** : testée, écartée — on garde le trio turquoise `#0F9E96` / or `#F4A93B` / violet `#7C6FE0`.
- **Home, version finale** : cartes à illustrations humaines (carte "Vérifier" fond turquoise plein + grille Explorer/Défis en pastel + citation), plus de hero séparé. Aucun glassmorphism/flou — élévation par ombre douce uniquement.
- **Écran Ressources MIL** ajouté : 4-6 articles statiques, point d'arrivée commun de tous les liens "En apprendre plus" / "Comprendre davantage".
- **"Le Prisme" (système de progression à 6 facettes)** proposé puis écarté — trop lourd pour un prototype d'un mois.
- **Ordre de l'écran Résultat** verrouillé définitivement : facettes avant conclusion (jamais l'inverse).
- **Nom du projet** : PRISMA, verrouillé après exploration de nombreuses alternatives (TrueLens, Milview, Éclat, Facette, Lucide, Reflets, Clarté, Boussole, Milo/Milc/Mila, MILViews) — Lucide reste en discussion côté équipe mais n'est pas adopté dans les documents.
- **Clin d'œil bleu UNESCO** (`#0077D4`) confirmé — usage ponctuel (badge/crédit) uniquement, jamais dans la palette principale.
- **Style d'illustration** confirmé plus adulte/naturaliste — proportions moins "cartoon rond", pour corriger l'effet infantilisant observé sur les premiers rendus Gemini.
- **Pas de Figma** — l'équipe n'en utilise pas, passage direct des maquettes Gemini validées + ces documents vers le développement Flutter.
- **Production des illustrations** : méthode ajoutée (référence visuelle jointe à chaque prompt, ou outil dédié type Recraft pour un set cohérent) pour corriger la dérive de style entre générations.
- Cohérence générale relue et corrigée : nombre d'écrans (6, plus WhatsApp), fond de page (`#EFF6F5` partout y compris splash), formulation Home alignée sur le texte réel.
- **Partager/Importer devient une fenêtre (bottom sheet) par-dessus Home** au lieu d'un écran séparé, pour une sensation plus instantanée — même contenu, transition différente.
- **Illustrations** : Recraft écarté (prise en main difficile, 3 images/jour trop limité) au profit de **Blush** (blush.design) — personnalisation de style déjà dessiné plutôt que génération par prompt.
- **Blush écarté également** (ne fonctionne pas pour l'utilisateur) — retour à la méthode sans nouvel outil : image de référence jointe à chaque prompt Gemini.
- **Partager/Importer restructuré** : un champ unique intelligent (détection lien/texte automatique) + un bouton secondaire "Ou importer une image", remplace les 3 cartes empilées — plus simple, moins de décisions au premier regard.
- **Barre de navigation basse + logo à rubans entrelacés** vus sur des rendus Gemini : les deux étaient des inventions de l'outil, non demandées — écartés. Pas de barre de nav persistante, logo inchangé (triangle + 3 rayons).
- **Direction artistique affinée** : viser plus d'aération (espacement généreux entre les blocs, moins de densité visuelle) et des couleurs un peu plus chaudes et vivantes en production, tout en gardant la palette de marque (turquoise/or/violet) et le fond `#EFF6F5`.