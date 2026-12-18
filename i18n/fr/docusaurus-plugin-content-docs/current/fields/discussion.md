---
sidebar_position: 39
---

# Commentaires / Questions

Commentaires ou questions/réponses sur les éléments, avec fils de discussion, modération, likes, réactions emoji et traduction automatique.

:::info[Source]
Cette page documente le plugin de champ `discussion` ajouté après FLEXIcontent 5.5. Voir le [guide pas à pas](../tutorials/comments-and-questions.md) pour des exemples de configuration.
:::

## Discussion

### Basique

| Option | Description | Type | Valeurs | Défaut |
| --- | --- | --- | --- | --- |
| **Mode**<br />`dc_mode` | Commentaires : les visiteurs commentent et répondent. Questions : un niveau de réponses, avec les réponses du vendeur/auteur en premier et mises en avant. | `multilist` | `comments` = Commentaires<br />`questions` = Questions | `comments` |
| **Placement**<br />`dc_placement` | Où apparaissent la liste et le formulaire. *Compteur + template* affiche le bouton à la position du champ et la liste depuis le template de l’élément. | `multilist` | `0` = Inline<br />`1` = Fenêtre modale<br />`2` = Compteur + template | `0` (Inline) |
| **Préchargement modale**<br />`dc_modal_preload` | Charger le contenu de la modale avant l’ouverture de la fenêtre. | `radio` | `0` = Non<br />`1` = Oui | `1` (Oui) |
| **Commentaires masqués**<br />`dc_page_hidden` | Seuil de pourcentage pour charger les commentaires par pages. | `number` | 0–100 | `20` |
| **Bouton avec le nombre au-dessus de la liste**<br />`dc_counter_top` | Afficher un bouton avec le nombre de commentaires au-dessus de la liste ; un clic fait défiler jusqu’au formulaire. | `radio` | `0` = Non<br />`1` = Oui | `1` (Oui) |
| **Nombre dans les vues catégorie et modules**<br />`dc_counter_in_lists` | Afficher le nombre de commentaires à côté de chaque élément dans les listes. | `radio` | `0` = Non<br />`1` = Oui | `1` (Oui) |

### Publication

| Option | Description | Type | Valeurs | Défaut |
| --- | --- | --- | --- | --- |
| **Qui peut écrire**<br />`dc_submit_by` | Les invités fournissent un nom et, si requis, une adresse e-mail. | `multilist` | `0` = Personne<br />`1` = Tout le monde<br />`2` = Utilisateurs connectés<br />`3` = Niveau d’accès | `2` |
| **Niveau d’accès**<br />`dc_submit_access` | Niveau d’accès Joomla utilisé quand *Niveau d’accès* est sélectionné. | `accesslevel` | — | `1` |
| **E-mail invité**<br />`dc_guest_email` | Exiger une adresse e-mail des invités. | `radio` | `0` = Non<br />`1` = Oui | `1` (Oui) |
| **Approbation**<br />`dc_approval` | Quels nouveaux commentaires attendent un modérateur. Le propriétaire de l’élément, les groupes officiels et les utilisateurs pouvant publier l’élément ne sont jamais modérés. | `radio` | `0` = Aucune<br />`1` = Des invités<br />`2` = Tous | `1` |
| **Liens cliquables**<br />`dc_links` | Dont les liens externes sont cliquables. Les liens vers votre propre site le sont toujours. | `list` | `all`, `registered`, `trusted`, `none` | `registered` |
| **Longueur maximale**<br />`dc_max_length` | 0 = pas de limite. Le HTML est supprimé ; le BBCode comme `[b]`, `[i]`, `[quote]`, `[code]`, `[url]` est autorisé. | `number` | 0–60000 | `1000` |
| **Notifier les commentateurs**<br />`dc_subscribe` | Proposer une case pour que les commentateurs reçoivent les réponses et nouveaux commentaires par e-mail, avec un lien de désinscription. | `radio` | `0` = Non<br />`1` = Oui<br />`2` = Oui, coché par défaut | `1` |
| **Niveaux de réponse**<br />`dc_reply_levels` | Profondeur d’indentation des réponses. Les réponses plus profondes indiquent à qui elles répondent. | `list` | `0`–`5` | `2` |

### Vendeur / auteur

| Option | Description | Type | Valeurs | Défaut |
| --- | --- | --- | --- | --- |
| **Groupes**<br />`dc_official_groups` | Les membres répondent au nom de la boutique/du site et reçoivent un badge officiel. | `usergrouplist` | — | — |
| **Badge**<br />`dc_official_label` | Texte du badge ; une clé de chaîne de langue peut être utilisée. Vide : *Auteur* traduit. | `text` | — | — |

### Likes et réactions

| Option | Description | Type | Valeurs | Défaut |
| --- | --- | --- | --- | --- |
| **Qui peut liker**<br />`dc_likes` | Les utilisateurs ne peuvent pas liker leurs propres commentaires ; les invités sont reconnus par IP. | `multilist` | `0` = Désactivé<br />`1` = Utilisateurs connectés<br />`2` = Tout le monde | `1` |
| **Boutons**<br />`dc_likes_style` | Icônes pouces ou textes J’aime/Je n’aime pas. | `radio` | `icons`, `text` | `icons` |
| **Dislikes**<br />`dc_dislikes` | Autoriser les dislikes quand les likes sont activés. | `radio` | `0` = Non<br />`1` = Oui | `1` (Oui) |
| **Qui peut réagir**<br />`dc_reactions` | Réactions emoji à côté des likes. | `multilist` | `0` = Désactivé<br />`1` = Utilisateurs connectés<br />`2` = Tout le monde | `1` |
| **Jeu d’icônes**<br />`dc_reactions_icons` | Style d’icônes fourni, ou les emoji système du visiteur. | `list` | `flat`, `color`, `3d`, `noto`, `hc`, `system` | `flat` |
| **Réactions proposées**<br />`dc_reactions_set` | Réactions que les visiteurs peuvent choisir. Vide : jeu par défaut. | `fcdcreactions` | like, love, haha, wow, sad, angry, fire, clap, think | love, haha, wow, sad, fire, clap |

### Liste

| Option | Description | Type | Valeurs | Défaut |
| --- | --- | --- | --- | --- |
| **Tri par défaut**<br />`dc_sort` | Les visiteurs peuvent changer l’ordre ; les réponses restent chronologiques. | `list` | `newest`, `oldest`, `popular` | `newest` |
| **Commentaires par page**<br />`dc_page_size` | Commentaires de premier niveau chargés à la fois. | `number` | 1–50 | `10` |
| **Réponses affichées**<br />`dc_replies_shown` | Réponses visibles avant *Afficher plus de réponses*. | `number` | 0–50 | `3` |

### Langues

| Option | Description | Type | Valeurs | Défaut |
| --- | --- | --- | --- | --- |
| **Multilingue**<br />`dc_multilang` | Afficher ensemble les commentaires de toutes les traductions linguistiques de l’élément. | `multilist` | `0` = Non<br />`1` = Oui | `0` (Non) |
| **Afficher les commentaires non traduits**<br />`dc_show_untranslated` | Afficher un commentaire dans sa langue d’origine quand aucune traduction n’existe. | `radio` | `0` = Non<br />`1` = Oui | `0` (Non) |
| **Traduction automatique**<br />`dc_auto_translate` | Traduire les commentaires approuvés dans les langues publiées avec le moteur configuré. | `radio` | `0` = Non<br />`1` = Oui | `0` (Non) |
| **Note de traduction**<br />`dc_translation_note` | Afficher une note sur les commentaires traduits automatiquement. | `radio` | `0` = Non<br />`1` = Oui | `1` (Oui) |

## Affichage

Le champ est masqué dans le formulaire d’élément et dans le backend (`frontend_hidden = 1`, `backend_hidden = 1`).

| Option | Description | Type | Valeurs | Défaut |
| --- | --- | --- | --- | --- |
| **Afficher pour les clients**<br />`show_in_clients` | Bureau, tablette, mobile. | `fccheckbox` | — | tous |
| **Afficher dans les vues**<br />`show_in_views` | Élément, listes de catégorie, module. | `fccheckbox` | — | toutes |
| **Afficher le libellé**<br />`display_label` | Afficher le libellé du champ. | `radio` | `0` = Non<br />`1` = Oui | `0` (Non) |
| **Afficher le message d’absence d’accès**<br />`show_acc_msg` | Afficher un message quand l’accès est refusé. | `multilist` | `0` = Non<br />`1` = Oui | `0` (Non) |
| **Message d’absence d’accès**<br />`no_acc_msg` | Message personnalisé d’absence d’accès. | `text` | — | — |

## Voir aussi

- [Commentaires et questions](../tutorials/comments-and-questions.md)
- [Avis multilingues et traduction automatique](../tutorials/machine-translation.md)
