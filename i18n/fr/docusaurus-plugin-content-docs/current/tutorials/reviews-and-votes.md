---
sidebar_position: 6
title: Collecter les votes et les avis
description: Activer les étoiles, les avis, la modération et les listes d'avis dans FLEXIcontent 5.5.
---

# Voter et gérer les avis sur les éléments

**Public** : responsables de contenu et administrateurs.
**Durée** : 10 minutes.
**Nouveau en 5.5** : le champ Voting accepte de véritables avis (texte, auteur, notation, modération, utilité) en plus du vote par étoiles.

Le champ **Voting** permet deux choses distinctes :

1. **voter** : attribuer une note par étoiles ;
2. **publier un avis** : titre, nom, e-mail, texte et note, soumis à modération.

Les avis sont affichés dans la vue détaillée d'un élément. Dans les listes de catégorie ou les modules, seules les étoiles et, si activé, le compteur d'avis sont affichés.

## 1. Activer les avis sur un champ Voting

1. Dans l'administration, ouvrez **Components > FLEXIcontent > Fields**.
2. Éditez (ou créez) un champ de type **Voting**.
3. Dans les réglages du vote/avis :
   - **Enable reviews** (`allow_reviews`) : `1` pour activer les avis ;
   - **Allow submit review by** (`allow_submit_review_by`) :
     - `Disabled` (`0`),
     - `Anyone` (`1`),
     - `Logged users` (`2`),
     - `Access level` (`3`, puis choisir `review_submit_access`) ;
   - **Approval** (`do_approval`) : `1` par défaut, les avis restent en attente de validation ;
   - **Review placement** (`reviews_placement`) : `Inline` (`0`) ou `Modal window` (`1`) ;
   - **Reviews per page** (`reviews_page_size`) : `5` par défaut ;
   - **Useful votes** (`reviews_useful`) : désactivé (`0`), réservé aux utilisateurs connectés (`1`) ou ouvert à tous (`2`) ;
   - **Store rating with review** (`reviews_store_rating`) : `0` par défaut, soumettre un avis n'ajoute **pas** automatiquement de vote ;
   - **Max review length** (`reviews_max_length`) : `500` caractères par défaut ;
   - **Counter in lists**, **Loader**, **Live update** (`reviews_counter_in_lists`, `reviews_loader`, `reviews_live_update`) : `1` par défaut.
4. Enregistrez le champ.

### Apparence des étoiles

Les réglages `stars_size` (24 px), `stars_tooltips` (1), `stars_color` (`#FFB400`) et `stars_color_empty` (`#CCCCCC`) contrôlent l'affichage des étoiles. La visibilité du formulaire de vote est donnée par `vote_submit_inview` et le niveau d'accès `submit_acclvl`.

Après 5.5, `stars_display` et `stars_display_list` ajoutent un mode **Compact** :

- **Vue contenu** : une seule étoile et la moyenne en nombre ; la rangée complète d’étoiles apparaît au survol/toucher pour permettre le vote.
- **Listes** : une seule étoile et la moyenne en nombre, sans vote.

Les étoiles sont désormais dessinées avec des masques CSS (`586e61dc3`), ce qui les garde nettes à la taille configurée.

### Avis multilingues

Ajouté après 5.5 par la PR [#1506](https://github.com/FLEXIcontent/flexicontent-cck/pull/1506) :

| Option | Description | Défaut |
| --- | --- | --- |
| **Avis multilingues**<br />`reviews_multilang` | Partage les avis et notes entre les associations de langue du contenu. Un visiteur qui a déjà voté sur une autre traduction modifie ce vote au lieu d’en ajouter un autre. | `0` (No) |
| **Afficher les avis non traduits**<br />`reviews_show_untranslated` | Affiche les avis rédigés dans une autre langue lorsqu’aucune traduction n’existe. | `0` (No) |
| **Traduction automatique à la publication**<br />`reviews_auto_translate` | Traduit les avis approuvés dans les langues publiées avec le moteur configuré. | `0` (No) |

Les traductions d’avis sont stockées dans `#__flexicontent_reviews_translations`. Le gestionnaire des avis propose un filtre de langue et une vue rapide ; un formulaire d’édition permet de traduire le titre/le texte avant enregistrement, et la liste propose une traduction par lot. Un avis traduit sur le site dispose d’un bouton pour revenir à l’original.

Voir [Avis multilingues et traduction automatique](./machine-translation.md) pour le moteur de traduction et les e-mails de notification d’avis.

:::warning[Statut]
La fonctionnalité d’avis est encore marquée **ALPHA** dans les fichiers de langue. Le réglage « Verify email ownership » est affiché mais désactivé : la propriété de l’adresse e-mail n’est pas vérifiée.
:::

---

## 2. Déposer un avis sur le site

Sur la page d'un élément contenant le champ Voting :

1. Cliquez sur **Review this item**.
2. Renseignez **A short title**, **Your name**, **Your email** et **Your text**.
3. Choisissez votre note dans **Your rating** (les étoiles).
4. Cliquez sur **Submit**.

Si la modération est active, l'auteur voit **Awaiting approval, visible only to you** ; les autres visiteurs ne voient pas l'avis tant qu'il n'est pas approuvé.

La liste des avis affiche :

- **No reviews, be first** s'il n'y a aucun avis ;
- **1 Review** / **%d Reviews** comme compteur ;
- **All reviews (%d)** et **Show all** pour afficher la liste complète ;
- un filtre par nombre d'étoiles ;
- **Was this helpful ?** avec les réponses **Yes** / **No** si le vote d'utilité est activé ;
- les actions **Edit** et **Delete** pour l'auteur autorisé.

---

## 3. Modérer les avis dans l'administration

Ouvrez **Components > FLEXIcontent > Reviews**. Le tableau propose les colonnes : `Title`, `Status`, `Item`, `Reviews`, `Rating`, `Reviewer`, `Email`, `Helpful`, `Approved`, `Verified`, `Created`, `Modified`, `ID`.

Les actions disponibles sont **Approve** (publier) et **Trash** (mettre à la corbeille) ; les lignes en attente portent la mention **Awaiting approval**.

La carte **Reviews** du tableau de bord ouvre directement ce gestionnaire, à condition que les avis soient activés et qu'un champ Voting avec `allow_reviews > 0` existe. Voir le tutoriel [Personnaliser le tableau de bord](./dashboard.md).

Les avis sont stockés dans `#__flexicontent_reviews`, les votes d'utilité dans `#__flexicontent_reviews_useful`. Le vote global et le compteur d'avis sont indépendants.

---

## 4. Microdonnées et référencement

Dans la vue **item** uniquement, une note positive produit des microdonnées `aggregateRating` :

- `bestRating` = `100` ;
- `ratingValue` = note convertie en pourcentage, arrondie ;
- `ratingCount` = nombre de votes.

Ces microdonnées ne sont générées que pour l'identifiant principal de l'élément et pour un type `item_microdata_itemtype` autorisé. En 5.5, la propriété `itemReviewed` a été retirée des microdonnées de note (PR #1457) et une erreur fatale sur les éléments ayant des votes supplémentaires sans ligne de note a été corrigée (PR #1397).

---

## À savoir

- En vote **composite** (notes sur plusieurs critères), le rafraîchissement AJAX de la liste des avis est refusé avec l'erreur `Composite voting` : rechargez la page.
- `reviews_store_rating = 0` signifie qu'un avis avec 5 étoiles n'augmente pas la note globale : ce sont deux données distinctes.
- Ne surchargez pas le template `plugins/flexicontent_fields/core/tmpl/voting/value_default.php` : il porte l'avertissement « DO NOT OVERRIDE THIS FILE YET !! » car son API doit encore évoluer.
- Le nombre d'avis et le vote moyen sont calculés côté serveur ; le filtre par étoiles et la pagination sont gérés par le composant.

---

## Voir aussi

- [Personnaliser le tableau de bord](./dashboard.md)
- [Personnaliser les listes et les colonnes](./lists-and-columns.md)
- [Avis multilingues et traduction automatique](./machine-translation.md)
