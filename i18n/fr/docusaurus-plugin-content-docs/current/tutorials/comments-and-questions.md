---
sidebar_position: 10
title: Commentaires et questions
description: Ajouter des commentaires ou questions en fil aux éléments, les modérer, activer les réactions et importer les commentaires JComment.
---

# Commentaires et questions

**Public** : éditeurs du site et modérateurs.  
**Durée** : 15 minutes.  
**Ajouté après la 5.5** par la PR [#1512](https://github.com/FLEXIcontent/flexicontent-cck/pull/1512).

Le champ **Commentaires / Questions** (`discussion`) ajoute des commentaires de visiteurs ou des questions produit à un élément. Il prend en charge les réponses en fil, les contributions d’invités, la modération, les likes/dislikes, les réactions emoji, la citation, les commentaires multilingues et les notifications par e-mail. Voir la [référence du champ](../fields/discussion.md) pour toutes les options.

## 1. Créer le champ

1. Allez dans **Composants → FLEXIcontent → Champs → Nouveau** et choisissez le type **Commentaires / Questions**.
2. Réglez les options principales :

| Option | Valeur recommandée | Signification |
| --- | --- | --- |
| `dc_mode` | `Commentaires` ou `Questions` | Les questions n’ont qu’un niveau de réponses. Les réponses du propriétaire de l’élément et des groupes officiels sont affichées en premier avec un badge. |
| `dc_placement` | `Inline` | Inline affiche la liste et le formulaire à l’endroit où le champ est placé. Les autres choix sont *Fenêtre modale* et *Compteur + template*. |
| `dc_submit_by` | `Utilisateurs connectés` ou `Tout le monde` | Les invités fournissent un nom et, si requis, une adresse e-mail. |
| `dc_approval` | `Des invités` | Aucun, invités seulement, ou tous les commentaires. Le propriétaire de l’élément et les modérateurs ne sont jamais modérés. |
| `dc_max_length` | `1000` | `0` signifie aucune limite. Le HTML est supprimé ; le BBCode comme `[b]`, `[i]`, `[quote]`, `[code]` et `[url]` est autorisé. |
| `dc_reply_levels` | `2` | Profondeur des réponses indentées en mode commentaires. |
| `dc_page_size` | `10` | Commentaires de premier niveau chargés à la fois ; le reste utilise **Afficher plus**. |
| `dc_official_groups` | Votre groupe support/vendeur | Les membres reçoivent un badge officiel ; leurs réponses passent en premier en mode questions. |

3. Assignez le champ aux types de contenu concernés et placez-le dans une position de champ de l’élément. Le placement inline ne nécessite aucun changement de template.

### Placement compteur + template

Avec `dc_placement = 2`, le bouton avec le nombre de commentaires est affiché à la position du champ et la liste est affichée par le template de l’élément. Les templates FLEXIcontent par défaut l’affichent après les avis. Dans un template personnalisé, ajoutez l’endroit où la liste doit apparaître :

```php
<?php echo $item->fields['comments']->display_list; ?>
```

Remplacez `comments` par le nom du champ. Le champ doit être dans une position de champ du template ou dans la position `renderonly`.

## 2. Likes, réactions et citation

- **Likes** (`dc_likes`) : désactivés, utilisateurs connectés ou tout le monde. Les utilisateurs ne peuvent pas liker leurs propres commentaires ; les invités sont reconnus par IP. Choisissez les icônes ou les textes *J’aime*/*Je n’aime pas* avec `dc_likes_style`.
- **Dislikes** (`dc_dislikes`) : activé par défaut quand les likes sont activés.
- **Réactions** (`dc_reactions`) : réactions emoji avec les jeux d’icônes `flat` (défaut), `color`, `3d`, `noto`, `hc` ou `system` (la police emoji du visiteur). Choisissez les réactions proposées dans `dc_reactions_set`. Un utilisateur peut donner une réaction par commentaire ; redonner la même la retire.
- **Citation** : utilisez *Citer* sur un commentaire pour insérer un fragment sélectionné dans une réponse. Les badges modérateur et officiel sont affichés à côté du nom de l’auteur.

## 3. Notifier les modérateurs et les commentateurs

### E-mails aux modérateurs

1. Allez dans **Options → Workflow → Notifications → Notifications de commentaires et questions**.
2. Activez **Activer les notifications de discussion** (`enable_discussion_notifications`).
3. Choisissez **Nouveaux commentaires et questions** (`dc_notify_new`) et **Réponses** (`dc_notify_replies`). Les réponses écrites par les gestionnaires dans le backend ne sont pas envoyées.
4. Sélectionnez des **Groupes d’utilisateurs** (`usergrps_notify_discussion`) ou une **Liste d’IDs/noms d’utilisateurs** (`userlist_notify_discussion`).
5. Utilisez **Envoyer les e-mails en CCI** (`dc_nf_send_as_bcc`) pour masquer les adresses.

Les modèles sont **Commentaire ou question soumis** et **Réponse soumise**, modifiables dans **Système → Modèles d’e-mail** (filtre FLEXIcontent). Ils acceptent des balises comme `{ITEM_TITLE}`, `{ITEM_URL}`, `{COMMENT_URL}`, `{COMMENT_KIND}`, `{COMMENT_TEXT}`, `{COMMENT_STATUS}`, `{AUTHOR_NAME}`, `{COMMENT_URL_BE}` et `{NOTIFY_TEXT}`, ainsi que des blocs `{if ...}` avec des variables comme `approved`, `guest`, `reply`, `questions` et `official`.

### E-mails aux abonnés

Réglez **Notifier les commentateurs** (`dc_subscribe`) sur `Oui` ou `Oui, coché par défaut`. Un commentateur reçoit alors un e-mail quand quelqu’un répond à son commentaire et quand de nouveaux commentaires sont postés sur l’élément. Chaque e-mail contient un lien de désinscription. Ces e-mails utilisent aussi les modèles d’e-mail Joomla.

## 4. Modérer les commentaires

Ouvrez **Composants → FLEXIcontent → Commentaires / Questions**. Le gestionnaire propose des vues en fil et à plat, des filtres par état/type/élément, l’approbation, l’édition en ligne et la traduction par lot. Le tableau de bord FLEXIcontent inclut un bouton et une liste des commentaires en attente de modération.

Côté site, un modérateur ou un auteur officiel peut autoriser ou désactiver les liens externes pour un commentaire précis ; les liens vers votre propre site restent toujours cliquables. L’option **Liens cliquables** du champ (`dc_links`) contrôle qui peut publier des URLs cliquables : tout le monde, utilisateurs connectés, modérateurs/auteurs officiels ou personne.

## 5. Commentaires multilingues et import

- **Multilingue** (`dc_multilang`) affiche ensemble les commentaires de toutes les traductions linguistiques de l’élément. Chaque commentaire conserve sa langue.
- **Afficher les commentaires non traduits** (`dc_show_untranslated`) = `Oui` affiche les commentaires qui n’ont pas de traduction dans la langue de la page.
- **Traduction automatique** (`dc_auto_translate`) traduit les commentaires approuvés dans les langues publiées avec le moteur configuré dans [la traduction automatique](./machine-translation.md).
- **Importer depuis JComment** : utilisez le bouton **Importer** dans le gestionnaire de commentaires. Les likes et réactions JComment existants sont affichés.

## Bon à savoir

- Le champ est masqué du formulaire d’élément et du backend (`frontend_hidden` et `backend_hidden` valent `1`) : il ne s’affiche qu’en frontend.
- Le compteur par défaut dans les vues catégorie et les modules est contrôlé par `dc_counter_in_lists`.
- La lightbox, le script de vote et les styles de discussion sont chargés sans bloquer le premier affichage. Les scripts personnalisés qui appellent `GLightbox()` au chargement de la page doivent attendre `DOMContentLoaded`.

## Voir aussi

- [Référence du champ Commentaires / Questions](../fields/discussion.md)
- [Avis multilingues et traduction automatique](./machine-translation.md)
- [Personnaliser le tableau de bord](./dashboard.md)
