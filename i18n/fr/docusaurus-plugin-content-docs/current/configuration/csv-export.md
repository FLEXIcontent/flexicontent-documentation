---
sidebar_position: 11
---

# Export CSV

Colonnes et format utilisés lors de l’export des contenus au format CSV.

:::info[Source]
Cette page est générée depuis `admin/config.xml` et les fichiers de langue officiels `en-GB.com_flexicontent.ini` / `fr-FR.com_flexicontent.ini` de FLEXIcontent 5.x.
:::

### Chargement automatique dans la partie publique

| Option | Description | Valeurs | Défaut |
| --- | --- | --- | --- |
| **Export CSV**<br />`show_csvbutton` | Activer l'export CSV | — | `0` |

### Administration

| Option | Description | Valeurs | Défaut |
| --- | --- | --- | --- |
| **Export CSV**<br />`show_csvbutton_be` | Activer l'export CSV | — | `0` |

### Options

| Option | Description | Valeurs | Défaut |
| --- | --- | --- | --- |
| **En-têtes de colonnes**<br />`csv_export_header` | — | — | `1` |

### Format du fichier CSV

| Option | Description | Valeurs | Défaut |
| --- | --- | --- | --- |
| **Séparateur de champs (colonnes)**<br />`csv_export_field_sep` | — | — | `,` |
| **Séparateur de contenu**<br />`csv_export_item_record_sep` | Caractères multiples recommandés ex : \n~~ for un saut de ligne, indiquez: \n | — | `\n` |
| **Champs exportés**<br />`__exported_fields` | — | — | `0` |

#### Champs multi-valeurs

| Option | Description | Valeurs | Défaut |
| --- | --- | --- | --- |
| **Séparateur des valeurs multiples**<br />`csv_export_field_multivalue_sep` | Par défaut %% | — | `%%` |
| **Séparateurs Multi-proriété**<br />`csv_export_field_mprop_sep` | Champs multi propriétés par valeur | — | `!!` |

## Évolutions après 5.5

- L’export CSV filtré s’exécute désormais par lots via le modèle Items. Les filtres de liste courants, l’ordre et la pagination sont conservés entre les lots, y compris le filtre de titre des contenus lorsqu’aucun périmètre de recherche n’est sélectionné (PR [#1554](https://github.com/FLEXIcontent/flexicontent-cck/pull/1554), [#1532](https://github.com/FLEXIcontent/flexicontent-cck/pull/1532)).
- Les paramètres des vues de catégorie sont aussi appliqués aux exports CSV et aux profils d’auteur (PR [#1553](https://github.com/FLEXIcontent/flexicontent-cck/pull/1553)).
- Lorsqu’aucun champ n’est configuré pour l’export, l’interface explique maintenant pourquoi (PR [#1526](https://github.com/FLEXIcontent/flexicontent-cck/pull/1526)).
- Les correspondances d’import et les valeurs automatiques fonctionnent dans le cœur ; Flexisyspro n’est plus requis. Voir [Fonctionnalités Flexisyspro désormais dans le cœur](../tutorials/flexisyspro-to-core.md) et [Importer et exporter des contenus](../tutorials/import-export.md).
