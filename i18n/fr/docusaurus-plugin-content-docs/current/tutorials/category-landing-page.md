---
sidebar_position: 11
title: Utiliser un article vitrine de catégorie
description: Afficher un élément à l’adresse d’une catégorie et activer les URLs courtes comme /news/school-reopens.
---

# Utiliser un article vitrine de catégorie

**Public** : gestionnaires de catégories.  
**Durée** : 5 minutes.  
**Ajouté après la 5.5** par la PR [#1508](https://github.com/FLEXIcontent/flexicontent-cck/pull/1508).

Une catégorie FLEXIcontent peut afficher un **élément à l’adresse de la catégorie** au lieu de la liste de catégorie habituelle. Une seconde option produit des URLs courtes pour les éléments de cette catégorie.

## 1. Définir l’article vitrine

1. Allez dans **Composants → FLEXIcontent → Catégories** et modifiez la catégorie.
2. Dans les paramètres de base, réglez **Article vitrine** (`landing_item_id`) sur l’élément à afficher à l’URL de la catégorie.
3. Enregistrez puis visitez le lien de menu de la catégorie.

Contraintes et comportement :

- L’élément sélectionné doit avoir cette catégorie comme **catégorie principale**. Un élément qui n’a la catégorie qu’en catégorie secondaire n’est pas éligible.
- Pour une **catégorie partagée** (association de langues), FLEXIcontent utilise l’élément associé à la langue du visiteur.
- Videz la sélection pour revenir à la liste de catégorie normale.
- Les URLs des autres éléments de la catégorie continuent de fonctionner normalement ; l’article vitrine ne remplace que la page de catégorie elle-même.

:::tip[Cas d’usage]
Utilisez un article vitrine pour une catégorie « Actualités » dont l’entrée de menu doit afficher un article mis en avant, tandis que les autres articles restent accessibles depuis la liste et les modules de navigation.
:::

## 2. Activer les URLs courtes des contenus enfants

Dans la même catégorie, réglez **URLs courtes des contenus enfants** (`short_child_urls`) sur **Oui**.

Les articles dont la **catégorie principale** est cette catégorie utilisent alors l’adresse de menu de la catégorie suivie directement de leur alias :

```text
/news/school-reopens
```

Au lieu du chemin plus long qui inclut les slugs de catégorie et d’élément.

- L’option s’applique avec ou sans article vitrine.
- Elle ne modifie **pas** les éléments qui ont seulement la catégorie comme catégorie secondaire.
- Elle utilise les réglages SEF existants du site et les liens de menu spécifiques à la langue ; elle ne crée pas de nouvelles entrées de menu.

## 3. Vérifier le résultat

1. Videz le cache Joomla si le site utilise la mise en cache de page.
2. Ouvrez le lien de catégorie : l’article vitrine doit s’afficher, avec ses propres métadonnées et un fil d’Ariane résolu via la catégorie.
3. Ouvrez un lien d’article et confirmez que l’URL courte se résout et que les redirections impression/SEF fonctionnent toujours.
4. Sur un site multilingue, répétez dans chaque langue pour confirmer que l’article vitrine associé est utilisé.

## Dépannage

| Symptôme | Cause |
| --- | --- |
| La liste de catégorie s’affiche toujours | Aucun article vitrine sélectionné, ou la catégorie principale de l’élément sélectionné est différente. |
| Le mauvais élément linguistique apparaît | Les associations de langues sont manquantes ; associez l’article vitrine aux autres traductions. |
| Les URLs courtes ne s’appliquent pas | La catégorie principale de l’élément n’est pas la catégorie avec l’option, ou le SEF/la réécriture d’URL est désactivé dans Joomla. |
| Les anciens liens renvoient 404 | Le site a des routes en cache ; reconstruisez le cache Joomla et vérifiez les alias des liens de menu. |

## Voir aussi

- [Catégories — options](../categories/options.md)
- [Vues catégorie](../configuration/category-views.md)
- [Liens de menu](../menu-links/index.md)
