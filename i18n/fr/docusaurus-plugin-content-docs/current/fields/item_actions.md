---
sidebar_position: 40
---

# Actions sur l’élément

Boutons imprimer, e-mail, PDF, modifier, état, supprimer et approbation affichés comme un champ, afin de pouvoir les placer n’importe où dans un template d’élément.

:::info[Source]
Cette page documente le plugin de champ `item_actions` ajouté après FLEXIcontent 5.5 (commit `1bbdea1b4`).
:::

## Affichage

| Option | Description | Type | Valeurs | Défaut |
| --- | --- | --- | --- | --- |
| `frontend_hidden` | Masqué du formulaire d’élément frontend. | `hidden` | — | `1` |
| `backend_hidden` | Masqué du formulaire d’élément backend. | `hidden` | — | `1` |

### Affichage

| Option | Description | Type | Valeurs | Défaut |
| --- | --- | --- | --- | --- |
| **Afficher pour les clients**<br />`show_in_clients` | Bureau, tablette, mobile. | `fccheckbox` | — | tous |
| **Afficher dans les vues**<br />`show_in_views` | Élément, listes de catégorie, module, backend. | `fccheckbox` | — | toutes |

### Libellé et accès

| Option | Description | Type | Valeurs | Défaut |
| --- | --- | --- | --- | --- |
| **Afficher le libellé**<br />`display_label` | Afficher le libellé du champ. | `radio` | `0` = Non<br />`1` = Oui | `0` (Non) |
| **Afficher le message d’absence d’accès**<br />`show_acc_msg` | Afficher un message quand l’accès est refusé. | `multilist` | `0` = Non<br />`1` = Oui | `0` (Non) |
| **Message d’absence d’accès**<br />`no_acc_msg` | Message personnalisé d’absence d’accès. | `text` | — | — |

### Export

| Option | Description | Type | Valeurs | Défaut |
| --- | --- | --- | --- | --- |
| **Inclure dans l’export CSV**<br />`include_in_csv_export` | Exporter les valeurs brutes ou affichées. | `multilist` | `0` = Non<br />`1` = Valeurs brutes<br />`2` = Valeurs affichées | `0` (Non) |

## Mise en page

| Option | Description | Type | Valeurs | Défaut |
| --- | --- | --- | --- | --- |
| **Layout des valeurs**<br />`viewlayout` | Layout utilisé pour afficher les boutons. | `fclayout` | `value_default` | `value_default` |

### Options d’affichage

| Option | Description | Type | Valeurs | Défaut |
| --- | --- | --- | --- | --- |
| **Mode d’affichage**<br />`display_mode` | *Auto* respecte le paramètre composant/menu `btn_grp_dropdown`. Les autres modes forcent un menu déroulant ou une ligne. | `multilist` | `0` = Auto<br />`1` = Forcer menu déroulant<br />`2` = Forcer ligne | `0` (Auto) |
| **Classe d’icône du menu déroulant**<br />`btn_grp_dropdown_class` | Classe d’icône pour le bouton du menu déroulant. Vide utilise le paramètre existant ou `icon-options`. | `text` | — | vide |
| **Classe CSS du conteneur**<br />`container_class` | Classe supplémentaire ajoutée au conteneur des boutons, en plus de `buttons`. | `text` | — | vide |

### Boutons à inclure

Chaque commutateur vaut **Oui** par défaut. Les permissions FLEXIcontent normales s’appliquent toujours ; les anciens réglages `show_*_icon` sont activés quand le commutateur correspondant est activé.

| Option | Description | Type | Défaut |
| --- | --- | --- | --- |
| **Bouton imprimer**<br />`show_print` | Afficher le bouton imprimer. | `radio` | `1` (Oui) |
| **Bouton e-mail**<br />`show_email` | Afficher le bouton e-mail. | `radio` | `1` (Oui) |
| **Bouton PDF**<br />`show_pdf` | Afficher le bouton PDF. | `radio` | `1` (Oui) |
| **Bouton modifier**<br />`show_edit` | Afficher le bouton modifier. | `radio` | `1` (Oui) |
| **Bouton état**<br />`show_state` | Afficher le bouton publier/état. | `radio` | `1` (Oui) |
| **Bouton supprimer**<br />`show_delete` | Afficher le bouton supprimer. | `radio` | `1` (Oui) |
| **Bouton approbation**<br />`show_approval` | Afficher le bouton d’approbation (contrôlé par l’état et les ACL). | `radio` | `1` (Oui) |

### Compatibilité

| Option | Description | Type | Valeurs | Défaut |
| --- | --- | --- | --- | --- |
| **Empêcher le doublon legacy**<br />`use_legacy_guard` | Marquer l’élément quand ce champ affiche des boutons, afin que les anciens templates corrigés n’affichent pas aussi leurs boutons codés en dur. | `radio` | `0` = Non<br />`1` = Oui | `1` (Oui) |

## Bon à savoir

- En mode menu déroulant, les libellés sont affichés à côté des icônes (`show_icons = 2`).
- Un lien de secours PDF ou e-mail est généré quand le helper du cœur ne renvoie pas de bouton et que la page n’est pas déjà en mode impression.
- Retirez le champ d’un type de contenu (ou désactivez tous les boutons) si votre template affiche déjà les boutons codés en dur et n’est pas corrigé.

## Voir aussi

- [Créer un champ](./create-a-field.md)
- [Templates — élément](../templates/item.md)
- [Boutons](../configuration/buttons.md)
