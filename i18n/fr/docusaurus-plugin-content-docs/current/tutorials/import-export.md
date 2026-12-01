---
sidebar_position: 7
title: Importer et exporter des contenus
description: Exporter des éléments en CSV, importer des éléments et des tags, et éviter les pièges courants.
---

# Importer et exporter des contenus

**Public** : administrateurs et responsables de contenu.
**Durée** : 15 minutes.
**Nouveau en 5.3** : réimport de l'export natif, correspondance exacte des noms de fichiers, valeurs et séparateurs CSV corrigés, import de tags sans doublons avec rapport exportable.

FLEXIcontent sait importer et exporter ses éléments au format CSV, et importer des listes de tags. Ces opérations sont sensibles : travaillez d'abord sur une sauvegarde.

## 1. Exporter des éléments en CSV

1. Ouvrez **Components > FLEXIcontent > Items**.
2. Filtrez si besoin la liste (type, catégorie, état, auteur…).
3. Cliquez sur **CSV Export**.
4. Choisissez les options proposées :
   - **Header row** : `Field Label` ou `Field name` ;
   - inclure les champs ;
   - inclure les fichiers multimédias dans une archive ZIP.
5. Téléchargez le fichier généré.

Le bouton backend est affiché lorsque le réglage global `show_csvbutton_be` est activé ; le bouton frontend dépend de `show_csvbutton`. Les séparateurs par défaut sont :

| Élément | Valeur |
|---|---|
| Séparateur de champs | `,` |
| Séparateur d'enregistrements | `\n` |
| Valeurs multiples | `%%` |
| Propriétés de valeurs | `!!` |

Les champs auxquels l'utilisateur n'a pas accès sont exportés comme cellules vides : les colonnes restent présentes, mais leur contenu est masqué. Les exports de catégorie suivent les mêmes règles.

> En 5.3, les valeurs des catégories exportées, le « quoting » des champs et les diagnostics ont été corrigés (PR #1394).

---

## 2. Importer des éléments depuis un CSV

1. Ouvrez **Components > FLEXIcontent > Import**.
2. Déposez le fichier CSV.
3. Renseignez les séparateurs :
   - **Field separator** : `,` ;
   - **Enclosure character** : `"` ;
   - **Item separator** : `\n` ;
   - **Multiple values separator** : `%%` ;
   - **Multiple properties separator** : `!!`.
4. Pour les colonnes `file`, `image` ou `mediafile`, cochez **Skip file check** si les fichiers ne sont pas déjà présents sur le serveur ; sinon le composant vérifie leur existence.
5. Lancez l'import, puis suivez la fenêtre de progression.

### Erreurs fréquentes

- **« CSV file has no item rows: Item Separator [...] was not found in the file. »** : le séparateur d'enregistrement doit être saisi avec **un seul antislash** (`\n`), pas `\\n`.
- **« CSV file lacks column 'tags_names' »** ou **« CSV file lacks column 'tags_raw' »** : pour importer des tags, le CSV doit contenir l'une de ces colonnes :
  - `tags_names` : noms séparés par des virgules ;
  - `tags_raw` : identifiants de tags.
  Les noms sont nettoyés, dédupliqués, puis créés s'ils n'existent pas encore.
- **Fichiers introuvables** : en 5.3, la recherche du fichier local est **exacte** (`2025-report.pdf` ne correspond plus à `report.pdf`). Cela permet de réimporter tel quel un export FLEXIcontent (PR #1384, #1385).

> Le formulaire d'import conserve les données saisies quand on revient après une erreur, et les étapes au-delà de la première ne provoquent plus de crash sous PHP 8.1+.

---

## 3. Importer une liste de tags

1. Ouvrez **Components > FLEXIcontent > Tags**.
2. Cliquez sur **Import tags**.
3. Collez un tag par ligne dans la zone de saisie.
4. Validez : les lignes vides sont ignorées, chaque tag est publié (`published = 1`) et un message indique le nombre de réussites et d'échecs.

L'import exige le droit de créer des tags (`CanCreateTags`) et un token Joomla valide.

### Rapport d'import (5.3)

La PR #1453 ajoute un **rapport d'import** : les tags sont classés en `created`, `existing` et `failed`, chaque groupe propose un bouton de copie des identifiants, un **export CSV** du résultat et un contrôle des correspondances de tags. Les doublons de la liste sont ignorés.

> **Vérification avant déploiement** : ce rapport fait partie des commits de la 5.3, mais dans l'arbre de travail local le fichier `admin/views/tags/tmpl/import_report.php` et le code d'affichage associé ont été retirés. Si le rapport n'apparaît pas après l'import, vérifiez l'état des fichiers du dépôt (`git status`) avant de le documenter comme disponible.

---

## 4. Aller plus loin : fichiers joints et droits

- Les fichiers référencés dans le CSV doivent être accessibles au serveur ; l'option **Skip file check** ne fait que ignorer la vérification, elle ne téléverse pas les fichiers.
- Les valeurs de champs importées passent par les plugins de champ : la validation est la même que dans le formulaire d'édition d'un élément.
- Les importations et exportations sont soumises aux droits Joomla : un champ non visible pour l'utilisateur reste vide dans l'export.

---

## Voir aussi

- [Configuration de l'export CSV](../configuration/csv-export.md)
- [Traitement en lot et limites par auteur](./batch-and-author-limits.md)
