---
sidebar_position: 3
title: Changements après FLEXIcontent 5.5
description: Commits après la 5.5 — avis multilingues, traduction automatique, Commentaires / Questions, article vitrine de catégorie, H1 personnalisé, actions sur l’élément et performances.
---

# Changements après FLEXIcontent 5.5

Cette page recense les commits fusionnés **après le tag `v5.5`** (`16f07964a`, *Bump to 5.5*, 4 décembre 2026) jusqu'à `1bbdea1b4` (17 décembre 2026). Cette plage contient **57 commits**.

:::note[Statut de la version]
Le manifeste de l’extension indique toujours la version **5.5**. Cette page documente donc du travail *post-5.5* sans inventer un numéro de version qui n’a pas été annoncé. Lorsqu’une nouvelle version sera taguée, les entrées concernées pourront être déplacées vers une page de version numérotée.
:::

## En un coup d’œil

| Domaine | Changement | Documentation |
| --- | --- | --- |
| Avis et traduction | Avis multilingues, notes partagées entre associations de langues, traduction automatique des avis et des éléments, notifications par e-mail | [Avis multilingues et traduction automatique](../tutorials/machine-translation.md), [Collecter les votes et les avis](../tutorials/reviews-and-votes.md) |
| Commentaires | Nouveau champ **Commentaires / Questions** avec fils de discussion, modération, mentions J’aime, réactions, import JComment et notifications | [Commentaires et questions](../tutorials/comments-and-questions.md), [Champ Commentaires / Questions](../fields/discussion.md) |
| Catégories | **Article vitrine** de catégorie et URLs courtes pour les contenus enfants | [Utiliser un article vitrine de catégorie](../tutorials/category-landing-page.md) |
| Titres | **H1 personnalisé** pour les éléments et catégories, plus un modèle de H1 par type de contenu | [Titres H1 personnalisés](../tutorials/custom-h1.md) |
| Champs | Nouveau champ **Actions sur l’élément** pour les boutons imprimer/e-mail/PDF/modifier/état/supprimer/approbation | [Champ Actions sur l’élément](../fields/item_actions.md) |
| Flexisyspro | Six fonctionnalités déplacées dans le cœur ; Flexisyspro conservé pour les shortcodes | [Fonctionnalités Flexisyspro désormais dans le cœur](../tutorials/flexisyspro-to-core.md), [Système — Flexisyspro](../plugins/system-flexisyspro.md) |
| Performances | Comptage des options de filtre plus rapide, comptages compatibles avec la publication planifiée, assets frontend non bloquants | [Comptage des filtres plus rapide](../tutorials/filter-counts.md), [Options](../configuration/options.md) |
| Compatibilité | Moins de jQuery côté site et administration, packs de langue installables, correctifs Joomla/PHP | [Options](../configuration/options.md) |

## Nouvelles fonctionnalités et options

### Avis multilingues, traduction automatique et notifications d’avis

La PR [#1506](https://github.com/FLEXIcontent/flexicontent-cck/pull/1506) ajoute un service de traduction commun avec quatre moteurs : **DeepL**, **Google Translate v2**, **OpenAI** (Responses API) et **Anthropic** (Messages API). Elle rend aussi les avis sensibles à la langue et ajoute des e-mails de notification.

- Les avis sont partagés entre les associations de langues Joomla : un vote donné sur une traduction n’est pas compté deux fois sur une autre. Les traductions d’avis sont stockées dans `#__flexicontent_reviews_translations`.
- Le champ Voting gagne `reviews_multilang`, `reviews_show_untranslated` et `reviews_auto_translate`, ainsi qu’un affichage compact optionnel des étoiles.
- Les éléments peuvent être traduits en lot depuis le gestionnaire d’éléments avec **Traduire les éléments sélectionnés**, en choisissant les parties (titre, description, SEO, alias et champs texte), le moteur/modèle et les langues cibles.
- Les traductions d’avis et d’éléments utilisent le même moteur configuré, avec rotation des clés et traduction préservant le HTML.
- **Options → Workflow → Notifications** gagne *Notifications d’avis* avec deux modèles d’e-mail Joomla : *Avis soumis* et *Avis modifié*.

Voir [Avis multilingues et traduction automatique](../tutorials/machine-translation.md) et la mise à jour de [Collecter les votes et les avis](../tutorials/reviews-and-votes.md).

### Champ Commentaires / Questions

La PR [#1512](https://github.com/FLEXIcontent/flexicontent-cck/pull/1512) introduit le type de champ `discussion`. Il prend en charge les commentaires ou questions, les réponses en fil, les contributions d’invités, la modération, les likes/dislikes, les réactions emoji, la citation, les commentaires multilingues avec traduction automatique et un importeur JComment. Un nouveau gestionnaire liste les commentaires en attente de modération, et deux modèles d’e-mail Joomla supplémentaires préviennent les modérateurs.

Voir [Commentaires et questions](../tutorials/comments-and-questions.md) et la [référence du champ](../fields/discussion.md). La même PR rend les CSS/JS de la lightbox, du vote et des discussions non bloquants en frontend (`FLEXI_DEFER_FRONTEND_ASSETS`).

### Article vitrine de catégorie et URLs courtes

La PR [#1508](https://github.com/FLEXIcontent/flexicontent-cck/pull/1508) ajoute deux paramètres de catégorie :

- `landing_item_id` — afficher un élément à l’adresse de la catégorie au lieu de la liste de catégorie ;
- `short_child_urls` — utiliser des URLs comme `/news/school-reopens` pour les éléments dont la catégorie principale est cette catégorie.

Voir [Utiliser un article vitrine de catégorie](../tutorials/category-landing-page.md).

### Titres H1 personnalisés

La PR [#1518](https://github.com/FLEXIcontent/flexicontent-cck/pull/1518) ajoute un champ de métadonnées **H1 personnalisé** aux éléments et catégories, ainsi qu’un **modèle de H1** aux types de contenu. Les éléments acceptent les clés de langue et les placeholders `{field_name}` ; seul le balisage `<span class="…">` est autorisé. Lorsqu’un H1 personnalisé est affiché, le titre de page devient un H2.

Voir [Titres H1 personnalisés](../tutorials/custom-h1.md).

### Champ Actions sur l’élément

Le commit `1bbdea1b4` ajoute le plugin de champ `item_actions`. Il affiche les boutons standard imprimer, e-mail, PDF, modifier, état, supprimer et approbation sous forme de champ, afin qu’un template puisse les placer n’importe où. L’option *Empêcher le doublon legacy* marque l’élément pour que les anciens templates corrigés n’affichent pas aussi leurs boutons codés en dur.

Voir le [champ Actions sur l’élément](../fields/item_actions.md).

### Fonctionnalités Flexisyspro déplacées dans le cœur

La PR [#1554](https://github.com/FLEXIcontent/flexicontent-cck/pull/1554) déplace dans le cœur de FLEXIcontent l’export CSV filtré par lots, les mappings d’import et valeurs automatiques, le bouton administrateur *Collaborer par e-mail* et les e-mails d’expiration optionnels. Flexisyspro est désormais optionnel et reste utile pour les shortcodes. Le plugin est ajouté au package mais installé désactivé par défaut (`27cc79ecc`).

Voir [Fonctionnalités Flexisyspro désormais dans le cœur](../tutorials/flexisyspro-to-core.md).

### Comptage des filtres plus rapide

La PR [#1561](https://github.com/FLEXIcontent/flexicontent-cck/pull/1561) étend le chemin rapide de comptage des options de filtre à **32 options** avec des codes imprimables jusqu’à 64 octets, conserve les comptages des valeurs résiduelles (options renommées/supprimées) et expire les comptages stockés aux bornes de publication planifiée. La table optionnelle de comptages précalculés et l’index de recherche restent optionnels et utilisent toujours six codes simples.

Voir [Comptage des filtres plus rapide](../tutorials/filter-counts.md).

### Autres améliorations visibles

- **Vote** : les lignes d’étoiles sont dessinées avec des masques CSS et un affichage compact est disponible dans la vue élément et dans les listes (`586e61dc3`, `51d76adbb`).
- **Modules de recherche** : les modules de filtre et de recherche avancée ne chargent plus jQuery ; l’accordéon, le défilement vers l’ancre et le scroller CSS utilisent du JavaScript natif (`51d76adbb`).
- **Administration** : les pages d’administration démarrent sans le chargeur jQuery partagé (`48fdd704b`), la boîte de dialogue Nouvel élément fonctionne sans jQuery (`27a3f2343`).
- **Export CSV** : les paramètres de vue catégorie et les filtres/tri/pagination courants sont conservés dans les liens CSV (`92a60892c`, `2917547d3`).
- **Packs de langue** : des fichiers de traduction manquants ont été ajoutés et les packs peuvent être installés (`2b500e783`).
- **Fichiers et médias** : le gestionnaire de fichiers, la recherche texte et les listes de modules ont été accélérés sur les gros sites (`522081742`), la mémoire du sélecteur d’images est limitée (`23a82118a`) et la zone d’aperçu vide est masquée quand aucun fichier n’est sélectionné (`8bb3c67d9`).
- **Téléversements** : quand un téléverseur n’est pas disponible, le formulaire d’élément explique pourquoi au lieu d’afficher un téléverseur cassé (`231ba2f05`).
- **Routage et liens** : les redirections SEF strictes, les liens d’impression des éléments embarqués et les IDs numériques nus ont été corrigés (`67cdfbdc4`, `f2f757cb9`).

## Index des changements

| Commit | Résumé | Impact doc |
| --- | --- | --- |
| [`7c9b1a618`](https://github.com/FLEXIcontent/flexicontent-cck/commit/7c9b1a618) | Avis multilingues, traduction automatique des avis et éléments, notifications d’avis | Nouveau tutoriel, guide avis et options mis à jour |
| [`f769679ed`](https://github.com/FLEXIcontent/flexicontent-cck/commit/f769679ed) | Article vitrine de catégorie et URLs courtes | Nouveau tutoriel, options de catégorie |
| [`da007b8ee`](https://github.com/FLEXIcontent/flexicontent-cck/commit/da007b8ee) | Champ Commentaires / Questions, améliorations des avis, assets frontend non bloquants | Nouveau tutoriel et page de champ, options mises à jour |
| [`51d76adbb`](https://github.com/FLEXIcontent/flexicontent-cck/commit/51d76adbb) | H1 personnalisé, pas de jQuery dans les modules de recherche | Nouveau tutoriel, options type de contenu/catégorie |
| [`dd727b8b2`](https://github.com/FLEXIcontent/flexicontent-cck/commit/dd727b8b2) | Six fonctionnalités Flexisyspro déplacées dans le cœur | Nouveau tutoriel et page plugin, options workflow/CSV |
| [`95420cc1c`](https://github.com/FLEXIcontent/flexicontent-cck/commit/95420cc1c) | Comptage des filtres plus rapide, expiration selon publication planifiée | Nouveau tutoriel |
| [`1bbdea1b4`](https://github.com/FLEXIcontent/flexicontent-cck/commit/1bbdea1b4) | Plugin de champ `item_actions` | Nouvelle page de champ |
| [`586e61dc3`](https://github.com/FLEXIcontent/flexicontent-cck/commit/586e61dc3) | Étoiles de vote dessinées avec des masques CSS | Guide avis mis à jour |
| [`92a60892c`](https://github.com/FLEXIcontent/flexicontent-cck/commit/92a60892c) | Paramètres de vue catégorie appliqués aux exports CSV et profils auteurs | Guide CSV mis à jour |
| [`48fdd704b`](https://github.com/FLEXIcontent/flexicontent-cck/commit/48fdd704b) | Pages d’administration sans chargeur jQuery partagé | Note de compatibilité |
| [`2b500e783`](https://github.com/FLEXIcontent/flexicontent-cck/commit/2b500e783) | Fichiers de traduction manquants, packs de langue installables | Note de packaging |
| Commits restants | Correctifs, durcissement sécurité et maintenance interne | Pas de page dédiée |

Les commits restants corrigent le routage, les liens SEF/impression, les téléversements, les imports, les formulaires FaLang, les filtres, les reconstructions de cache, l’ordre, les permissions et les listes des gestionnaires. Ils font partie de la même ligne de code post-5.5 mais n’ajoutent pas d’options ou de workflows nécessitant une page dédiée.
