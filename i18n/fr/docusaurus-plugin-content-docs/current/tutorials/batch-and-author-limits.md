---
sidebar_position: 8
title: Traitement en lot et limites par auteur
description: Utiliser le batch pour mettre à jour/copier/déplacer des éléments, renseigner des champs et limiter les auteurs.
---

# Travailler en lot et limiter les auteurs

**Public** : administrateurs et responsables de contenu.
**Durée** : 10 minutes.
**Nouveau en 5.3** : le traitement par lot sait fixer les valeurs des champs personnalisés ; les limites par auteur peuvent être fixes indépendamment de l'option « Override category configuration » et inclure/exclure les sous-catégories.

## 1. Traiter plusieurs éléments d'un coup

1. Ouvrez **Components > FLEXIcontent > Items**.
2. Cochez les éléments à traiter.
3. Dans la liste déroulante des actions groupées, choisissez **Batch** (« Update / Copy / Move »).
4. Choisissez le mode :
   - **Copy** (`method=1`) : crée des copies ;
   - **Update** (`method=2`) : modifie les éléments sélectionnés ;
   - **Copy & update** (`method=3`) : copie puis modifie les copies.
5. Réglez les options communes : préfixe/suffixe et nombre de copies, langue, état, type, accès, catégorie principale/secondaire, tags.
6. Lancez le traitement.

> Le **déplacement** refuse les éléments que vous n'avez pas le droit de modifier. Une copie peut être autorisée pour des éléments non éditables selon le réglage `copytask_allow_uneditable`, mais un déplacement ne l'est jamais. Les éléments ignorés sont comptés dans le message final (`FLEXI_ROWS_SKIPPED`).

---

## 2. Renseigner des champs personnalisés en lot (nouveau en 5.3)

Dans la fenêtre **Batch**, ouvrez la section **Custom fields** :

1. Dans le sélecteur **Field** (« Select a field to set... »), choisissez le champ à renseigner.
2. Une carte de champ apparaît avec son formulaire et un sélecteur de mode :
   - **Add to existing values** (`add`) : ajoute aux valeurs présentes ;
   - **Replace existing values** (`replace`) : remplace les valeurs présentes ;
   - **Set only if empty** (`fill`) : ne remplit que les champs vides ;
   - **Clear values** (`clear`) : vide le champ.
3. Renseignez la valeur, puis ajoutez d'autres champs si nécessaire.
4. Lancez le traitement.

Les valeurs sont appliquées aux éléments mis à jour ou aux **nouveaux éléments** créés par une copie. Les champs qui ne sont pas assignés au type d'un élément sont ignorés pour cet élément, avec un message récapitulatif. Les droits `flexicontent.editfieldvalues` et le verrouillage (`checked_out`) sont vérifiés pour chaque élément. Les éléments non traduisables voient leurs traductions mises à jour avec la même valeur.

> Les valeurs passent par les plugins de champ : la validation est identique à celle du formulaire d'édition. Si `language` ou `state` sont omis, les données existantes ne sont pas corrompues.

---

## 3. Limiter les éléments d'un auteur sur le site

Ces réglages portent sur un **élément de menu** de type **Category** utilisant le layout **author**.

1. Dans **Menus**, créez ou éditez un élément de menu pointant vers une catégorie.
2. Choisissez le layout **author**.
3. Dans les paramètres **Request** :
   - **Select one author** (`authorid`) : auteur à afficher ;
   - **Limit author items to categories** (`cids`) : catégories incluses ;
   - **Exclude categories from author items** (`excl_cids`) : catégories exclues.
4. Dans les paramètres **Basic** :
   - **Max author items in total** (`author_limit_total`) : nombre maximum d'éléments toutes catégories confondues (`0` = illimité) ;
   - **Max author items per category** (`author_limit_per_cat`) : nombre maximum par catégorie (`0` = illimité). Les premiers éléments selon l'ordre de la liste sont conservés ; un élément assigné à plusieurs catégories n'est compté qu'une fois.
5. Enregistrez le menu et affichez la page correspondante.

### Comportement (5.3)

- Les limites s'appliquent **uniquement** au layout `author`, pas aux autres vues de catégorie.
- Elles sont lues depuis les paramètres du menu même quand **Override category configuration** est désactivé (PR #1371).
- Les catégories **incluses** et **exclues** s'appliquent aussi à leurs descendants (PR #1351).
- La pagination tient compte des limites : le total affiché est recalculé après filtrage.

---

## Voir aussi

- [Importer et exporter des contenus](./import-export.md)
- [Lien de menu Catégorie - Auteur](../menu-links/category-author.md)
- [Configuration des gestionnaires backend](../configuration/backend-managers.md)
