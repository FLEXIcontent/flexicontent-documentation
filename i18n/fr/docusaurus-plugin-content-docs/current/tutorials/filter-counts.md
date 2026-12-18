---
sidebar_position: 13
title: Comptage des filtres plus rapide
description: Comprendre le comptage optimisé des options et les deux migrations de base de données optionnelles pour les gros sites FLEXIcontent.
---

# Comptage des filtres plus rapide

**Public** : administrateurs de gros sites.  
**Durée** : 10 minutes pour comprendre ; fenêtre de maintenance pour installer les objets de base de données optionnels.  
**Modifié après la 5.5** par la PR [#1561](https://github.com/FLEXIcontent/flexicontent-cck/pull/1561).

FLEXIcontent affiche le nombre d’éléments correspondant à chaque option d’un filtre case à cocher, radio, liste déroulante ou liste multiple. Le chemin rapide de comptage a été élargi et expire désormais les comptages aux bornes de publication planifiée. Deux changements de base de données optionnels peuvent encore réduire le travail sur les très gros sites ; aucun n’est créé par une installation ou une mise à jour normale.

## 1. Ce qui change sans changement de base de données

Le chemin rapide intégré :

- accepte jusqu’à **32 options** (auparavant six), avec des codes d’option imprimables jusqu’à **64 octets** ;
- conserve les comptages des valeurs résiduelles — options renommées ou supprimées du champ mais toujours stockées sur des éléments — et ne regroupe que ces lignes restantes dans une requête étroite ;
- expire les comptages en cache quand la date de début ou de fin de publication d’un élément est franchie, au lieu d’attendre un rafraîchissement de cache sans rapport ;
- n’accepte un champ que lorsque chaque groupe de valeurs vu en base est compté exactement une fois.

Il retombe sur la requête standard `GROUP BY` quand des codes entrent en collision selon la collation de la base, qu’une valeur dépasse 64 octets, qu’il y a plus de 50 valeurs résiduelles, qu’un prédicat de filtre supplémentaire est actif ou que la liste d’IDs visibles est trop fragmentée. Le cache régulier des filtres Joomla et sa politique d’expiration sont inchangés.

Aucune configuration n’est requise : cela fait partie du code du composant.

:::note[Objets de base de données optionnels toujours limités]
La table de comptages précalculés et l’index de recherche décrits ci-dessous n’acceptent toujours que **six codes ASCII simples**. L’élargissement à 32 codes imprimables s’applique au chemin de requête qui n’utilise pas ces objets.
:::

## 2. Comptages de filtres précalculés optionnels

Cette migration crée une table InnoDB séparée `#__flexicontent_filter_blocks` et trois triggers sur la table des relations champ-élément. Chaque ligne stocke les comptages pour un champ et 1 000 IDs d’éléments consécutifs.

1. Testez d’abord sur une copie. L’installation normale ne crée ni la table ni les triggers.
2. Sauvegardez la base et vérifiez avec la DBA que la création de triggers est autorisée. Évitez les clés étrangères en cascade vers la table source.
3. Installez d’abord le code applicatif. Confirmez que les noms de table et de triggers sont libres.
4. Dans `admin/installation/` du dépôt source, remplacez `#__` par le préfixe de table du site (y compris le tiret bas final) puis exécutez, dans l’ordre :
   - `filter-count-blocks.sql`
   - `filter-count-blocks-refresh.sql`
5. Vérifiez les trois triggers et comparez les comptages avec un compte invité et un compte restreint, le cache de filtres vide.

Le rafraîchissement est une reconstruction complète dans une transaction sérialisable et peut bloquer les écritures : lancez-le pendant une fenêtre de maintenance, jamais depuis une requête web.

Les insertions, mises à jour et suppressions invalident les lignes concernées dans la même transaction. Un déplacement invalide l’ancien et le nouvel emplacement. Les groupes manquants sont comptés en direct ; relancez le rafraîchissement après des changements en masse ou quand la couverture baisse. `TRUNCATE`, le remplacement de table, la suppression d’un trigger ou une restauration partielle contournent l’invalidation — mettez le site hors ligne et réinstallez/rafraîchissez les objets optionnels avant de servir à nouveau des requêtes. Ne copiez jamais les lignes de résumé entre sites.

Pour retirer la fonctionnalité, exécutez `filter-count-blocks-remove.sql` pendant la maintenance, videz le cache des filtres et vérifiez que les comptages utilisent le chemin de requête d’origine.

## 3. Index de recherche de filtre optionnel

Cette alternative ajoute une colonne générée invisible `fc_filter_value` et un index `fc_filter_lookup` à `#__flexicontent_fields_item_relations`. MySQL/MariaDB maintient l’index à jour ; il n’y a pas de reconstruction planifiée ni de service supplémentaire.

Avant l’installation :

- Testez sur une copie avec MySQL 8.0.30+ ou MariaDB 10.11.19+ et InnoDB. Les autres moteurs et versions plus anciennes doivent conserver la méthode de comptage existante.
- Utilisez un champ avec jusqu’à six codes ASCII fixes (lettres, chiffres, `_` ou `-`), de 1 à 64 caractères.
- Vérifiez que le défaut de table et la colonne `value` partagent le même jeu de caractères et la même collation, et que `fc_filter_value` / `fc_filter_lookup` sont libres.
- Vérifiez l’espace disque : l’index couvre toutes les lignes de la table des relations champ-élément et ajoute un coût en écriture. Sur un petit site ou un site déjà bien mis en cache, le coût peut dépasser le gain.

Sauvegardez, planifiez une fenêtre à faible trafic, puis exécutez une fois les deux instructions de `admin/installation/filter-lookup-index.sql` en remplaçant le préfixe du site. Vérifiez avec `SHOW FULL COLUMNS` et `SHOW INDEX` : la colonne générée doit être invisible, porter le commentaire `fc_filter_value_v1`, utiliser une collation compatible, et l’index doit être ordonné par champ, valeur, élément.

Retour arrière :

```sql
ALTER TABLE `#__flexicontent_fields_item_relations` DROP INDEX `fc_filter_lookup`;
ALTER TABLE `#__flexicontent_fields_item_relations` DROP COLUMN `fc_filter_value`;
```

Le chemin de comptage standard reprend sur les nouvelles requêtes. Aucune donnée d’option n’existe uniquement dans l’index.

:::warning[Choisir un seul chemin à la fois]
La table précalculée et l’index de recherche sont des changements optionnels indépendants. N’installez que ce que vous avez testé, et revérifiez après un déplacement de site ou une restauration de sauvegarde. Les outils d’export doivent préserver les colonnes générées invisibles et les clés.
:::

## Voir aussi

- [Utiliser la recherche avancée](./advanced-search.md)
- [Champs](../fields/index.md)
- [Options — configuration générale](../configuration/options.md)
