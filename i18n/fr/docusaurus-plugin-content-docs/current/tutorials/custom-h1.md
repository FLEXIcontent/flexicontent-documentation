---
sidebar_position: 12
title: Titres H1 personnalisés
description: Remplacer le H1 d’un élément ou d’une catégorie par un texte personnalisé, une clé de langue ou un modèle basé sur des champs.
---

# Titres H1 personnalisés

**Public** : éditeurs et concepteurs de templates.  
**Durée** : 5–10 minutes.  
**Ajouté après la 5.5** par la PR [#1518](https://github.com/FLEXIcontent/flexicontent-cck/pull/1518).

Un **H1 personnalisé** remplace le titre utilisé dans le `<h1>` d’une page d’élément ou de catégorie. Quand il est vide, la page se comporte exactement comme avant. Les types de contenu peuvent aussi définir un **modèle de H1** utilisé par tous leurs éléments.

## 1. H1 personnalisé d’un élément

1. Ouvrez un élément dans le formulaire d’administration ou frontend.
2. Dans la section **Métadonnées**, remplissez **H1 personnalisé** (`custom_h1`).
3. Enregistrez. La valeur est utilisée à la place du titre dans le H1.

La valeur de l’élément accepte :

- du texte brut ;
- une **clé de chaîne de langue**, par exemple `COM_MYSITE_DOWNLOAD_HEADING` ;
- des placeholders `{field_name}`, remplacés par la valeur de ce champ, par ex. `{title}`, `{price}` ;
- du balisage `<span class="…">` pour le style.

Les valeurs multiples sont jointes par des virgules. Exemple :

```text
Download LANG_STRING {title}
```

:::note[Priorité]
Le **H1 personnalisé** propre à l’élément l’emporte sur le **modèle de H1** du type de contenu. Si les deux sont vides, le titre de l’élément est utilisé.
:::

## 2. Modèle de H1 du type de contenu

1. Allez dans **Composants → FLEXIcontent → Types de contenu** et modifiez un type.
2. Définissez **Modèle de H1** (`h1_template`) avec le même type de valeur que le H1 personnalisé d’un élément.
3. Enregistrez. Les éléments de ce type qui n’ont pas de H1 personnalisé utilisent maintenant ce modèle.

C’est utile pour un préfixe ou un suffixe cohérent, par exemple `Produit : {title}` sur chaque page produit.

## 3. H1 personnalisé de catégorie

1. Ouvrez **Composants → FLEXIcontent → Catégories** et modifiez la catégorie.
2. Dans les options de métadonnées, remplissez **H1 personnalisé** (`custom_h1`).
3. Utilisez éventuellement aussi une clé de langue dans **Titre de page alternatif**, afin que le titre de page puisse aussi être traduit.

Les catégories acceptent du texte brut et des clés de langue. Les placeholders de champs ne sont pas disponibles pour les catégories.

## 4. Balisage autorisé et niveaux de titres

Pour des raisons de sécurité, seul `<span class="…">` est autorisé dans un H1 personnalisé. Tout autre balisage est échappé. Les clés de langue sont résolues dans la langue courante du site.

Lorsqu’un H1 personnalisé est affiché, le titre de page existant est rendu comme un **H2** au lieu d’un H1, afin que la page conserve un seul H1.

## 5. Surcharges de template

Les layouts FLEXIcontent fournis affichent déjà `$item->custom_h1` / `$category->custom_h1` et basculent le titre de page en H2.

Si votre template fournit son propre `item.php` ou `category_category.php`, il doit faire de même. Utilisez la valeur déjà construite et sécurisée :

```php
<?php if (!empty($item->custom_h1)) : ?>
    <?php echo $item->custom_h1; ?>
<?php endif; ?>
```

Pour une catégorie :

```php
<?php if (!empty($this->category->custom_h1)) : ?>
    <?php echo $this->category->custom_h1; ?>
<?php endif; ?>
```

N’effectuez pas vous-même la résolution de clé de langue ou la substitution de champ dans le template : `FlexicontentCustomH1::build()` l’a déjà fait. Les fichiers de layout SEO dans `seo/item/layouts/title.php` et `seo/category/layouts/title.php` peuvent modifier la valeur avant l’affichage.

## Voir aussi

- [Types de contenu — options](../content-types/options.md)
- [Catégories — options](../categories/options.md)
- [Templates — structure](../templates/structure.md)
