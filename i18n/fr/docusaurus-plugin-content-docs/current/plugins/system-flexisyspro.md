---
sidebar_position: 17
---

# Système — Flexisyspro

Shortcodes FLEXIcontent : afficher des champs, des éléments et des liens n’importe où dans le contenu.

:::info[Source]
Cette page reflète le plugin système `flexisyspro` après la PR [#1554](https://github.com/FLEXIcontent/flexicontent-cck/pull/1554). Les fonctionnalités qui nécessitaient auparavant le plugin pour l’export CSV, les imports, la collaboration par e-mail et les e-mails d’expiration sont maintenant dans le cœur ; voir [Fonctionnalités Flexisyspro désormais dans le cœur](../tutorials/flexisyspro-to-core.md).
:::

## Installation et état

Le plugin est inclus dans le package FLEXIcontent mais est **désactivé par défaut** sur les nouvelles installations et n’est pas activé automatiquement lors d’une mise à jour. Activez-le depuis **Extensions → Plugins** uniquement si votre contenu utilise des shortcodes. Joomla conserve son état lors des mises à jour suivantes.

La description du plugin renvoie vers ses exemples de shortcodes fournis (`plugins/system/flexisyspro/docs/description.html`).

## Options

| Option | Description | Valeurs | Défaut |
| --- | --- | --- | --- |
| **Remplacer les FIELDs partout**<br />`replace_fields` | Remplacer les shortcodes de champ dans le contenu. | `0` = Non<br />`1` = Oui | `1` (Oui) |
| **Remplacer les ITEMs partout**<br />`replace_items` | Remplacer les shortcodes d’élément dans le contenu. | `0` = Non<br />`1` = Oui | `1` (Oui) |
| **Remplacer les LINKs partout**<br />`replace_links` | Remplacer les shortcodes de lien dans le contenu. | `0` = Non<br />`1` = Oui | `1` (Oui) |
| **Déboguer les remplacements**<br />`debug_replacements` | Afficher des messages quand un nom/id de champ ou un id d’élément n’est pas trouvé. | `0` = Non<br />`1` = Oui | `0` (Non) |

Laissez **Déboguer les remplacements** désactivé en production : c’est prévu pour trouver des noms de shortcodes incorrects.

## Référence des shortcodes

Les shortcodes sont remplacés partout dans la sortie HTML du site (composant et modules). Le traitement se fait en deux passes : pendant `onBeforeCompileHead`, les champs/éléments/liens sont rendus (un champ peut donc encore ajouter du CSS/JS à l’en-tête de la page), puis pendant `onAfterRender`, le texte du shortcode est remplacé par le HTML généré.

:::note[Périmètre]
Les remplacements s’exécutent uniquement sur le **site**, pour les documents HTML. Ils sont ignorés dans l’administration, pour les documents non HTML (flux, JSON, raw, etc.) et sur le formulaire d’édition d’élément. Les shortcodes de champ ou d’élément contenus dans un shortcode déjà rendu ne sont pas remplacés récursivement.
:::

### `{flexi_field:…}` — afficher un champ

```text
{flexi_field:%nom ou id du champ%  item:%id_element | current%  method:%methode%}
```

| Propriété | Obligatoire | Signification |
| --- | --- | --- |
| cible (après `:`) | oui | **Nom** du champ (ex. `field29`) ou **ID** numérique (ex. `29`). Les ID sont résolus via `#__flexicontent_fields`. |
| `item` | oui | ID de l’élément, ou `current`. Avec `current`, l’élément est pris depuis le paramètre `id` de la requête en vue élément, depuis `authorid` en vue catégorie ; aucun élément n’est utilisé ailleurs. |
| `method` | non | Méthode d’affichage transmise à `FlexicontentFields::renderFields()`. Défaut : `display`. La valeur est filtrée au format CMD (lettres, chiffres, `-`, `_`). |

```text
{flexi_field:field29  item:117}
{flexi_field:field29  item:117  method:display}
{flexi_field:29       item:117  method:display}
{flexi_field:29       item:current  method:display}
```

### `{flexi_item:…}` — rendre un élément

```text
{flexi_item:%id_element%  ilayout:%nom_modele%}
{flexi_item:profile  user:%id_utilisateur%  ilayout:%nom_modele%}
{flexi_item:profile  author_of:%id_element% | current%  ilayout:%nom_modele%}
```

| Forme | Signification |
| --- | --- |
| `{flexi_item:4444 ilayout:mydefault}` | Rendre l’**élément 4444** avec le layout `mydefault` (identique à `flexicontent_html::renderItem()`). `ilayout` est facultatif et filtré au format CMD ; sans lui, le layout par défaut est utilisé. |
| `{flexi_item:profile user:137 ilayout:mydefault}` | Rendre **l’élément de profil** de l’utilisateur 137. L’ID de l’élément provient du réglage `authordescr_itemid` de l’utilisateur dans `#__flexicontent_authors_ext`. |
| `{flexi_item:profile author_of:441 ilayout:mydefault}` | Rendre l’élément de profil de l’**auteur de l’élément 441**. |
| `{flexi_item:profile author_of:current}` | Rendre l’élément de profil de l’auteur de l’élément en cours de consultation (utile uniquement en vue élément). |

### `{flexi_link:…}` — lien vers un élément ou une catégorie

```text
{flexi_link:[item | cat]  [id | alias | title]:valeur  linktext:[_title_ | _noclose_ | "texte personnalisé"]}
```

| Propriété | Signification |
| --- | --- |
| cible (après `:`) | `item` pour un lien vers un élément, `cat` pour un lien vers une catégorie. |
| `id` | ID numérique de l’élément ou de la catégorie. |
| `alias` | Alias de l’élément ou de la catégorie, ex. `alias:mon-article`. |
| `title` | Titre exact de l’élément ou de la catégorie ; utilisez des guillemets s’il contient des espaces, ex. `title:"Mon article"`. |
| `linktext` | `_title_` ou omission : utiliser le titre de la cible. `_noclose_` : ne pas écrire `</a>` ; fournissez votre propre HTML et fermez avec `{/flexi_link}`. Toute autre chaîne entre guillemets devient le texte du lien. |

L’URL est construite avec `FlexicontentHelperRoute::getItemRoute()` / `getCategoryRoute()` : les réglages SEF et les éléments de menu propres à la langue sont donc respectés.

```text
{flexi_link:cat   id:38   linktext:_title_}
{flexi_link:item  id:577  linktext:_title_}
{flexi_link:item  alias:mon-article  linktext:_title_}
{flexi_link:item  id:577  linktext:_noclose_} Du HTML {/flexi_link}
{flexi_link:item  id:577  linktext:"Du texte personnalisé"}
{flexi_link:item  title:"Titre de l'élément 577"}
{flexi_link:cat   title:"Titre de la catégorie 38"}
```

### Dépannage des remplacements

- Activez temporairement **Déboguer les remplacements** : un shortcode non résolu est remplacé par `REPLACEMENT NOT FOUND: …` au lieu d’être supprimé silencieusement.
- Vérifiez que le commutateur **Remplacer les FIELDs / ITEMs / LINKs** correspondant est activé.
- Pour `item:current` et `author_of:current`, assurez-vous que le shortcode est affiché sur une page d’élément (ou en vue catégorie avec `authorid` pour `item:current`).
- Un shortcode `profile` nécessite que l’auteur ait un élément de profil défini (`authordescr_itemid` dans les paramètres de l’auteur).
- Les titres dans `{flexi_link:… title:…}` doivent correspondre exactement au titre enregistré, y compris casse et accents.

## Note de migration

Si vous utilisiez Flexisyspro uniquement pour les fonctionnalités CSV, les mappings d’import, *Collaborer (e-mail)* ou les e-mails d’expiration, vous pouvez laisser le plugin désactivé. Configurez ces fonctionnalités dans FLEXIcontent :

- [Export CSV](../configuration/csv-export.md)
- [Importer et exporter les contenus](../tutorials/import-export.md)
- [Workflow](../configuration/workflow.md)

## Voir aussi

- [Fonctionnalités Flexisyspro désormais dans le cœur](../tutorials/flexisyspro-to-core.md)
- [Plugins](./index.md)
