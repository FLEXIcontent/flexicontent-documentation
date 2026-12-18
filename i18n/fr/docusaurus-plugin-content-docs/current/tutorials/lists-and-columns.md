---
sidebar_position: 3
title: Personnaliser les listes et les colonnes
description: Masquer, redimensionner, réorganiser et trier les colonnes des gestionnaires FLEXIcontent.
---

# Personnaliser les tableaux des gestionnaires

**Public** : rédacteurs, responsables de contenu et administrateurs.
**Durée** : 5 minutes.
**Nouveau en 5.5** : les mêmes outils de colonnes sont désormais disponibles dans 11 gestionnaires, avec redimensionnement, réorganisation et menu contextuel.

Tous les gestionnaires FLEXIcontent affichent leurs résultats sous forme de tableau : **Items**, **Categories**, **Fields**, **Tags**, **File manager**, **Types**, **Templates**, **Groups**, **Users**, **Search** et **Reviews**. Vous pouvez adapter chaque tableau à votre façon de travailler.

## 1. Ouvrir le sélecteur de colonnes

Dans un gestionnaire, cliquez sur le bouton **Columns** (icône `icon-contract`) situé au-dessus du tableau. Un badge indique le nombre total de colonnes.

La boîte s'ouvre à droite du bouton. Elle contient une puce « œil » par colonne :

- **Hide column** : masque une colonne visible ;
- **Show column** : réaffiche une colonne masquée.

Deux boutons complètent la boîte :

- **Reset widths** : rétablit les largeurs par défaut ;
- **Reset columns** : rétablit l'ordre et la visibilité, puis recharge la page.

La boîte se ferme avec **Échap** ou en cliquant à l'extérieur.

---

## 2. Agir directement sur l'en-tête

| Geste | Résultat |
|---|---|
| Glisser le bord droit d'un en-tête | Redimensionner la colonne |
| Double-cliquer sur le bord droit | **Fit width to content** (adapter à la largeur du contenu) |
| Glisser l'en-tête | Déplacer la colonne |
| Clic droit sur l'en-tête | Menu **Hide column**, **Fit width to content**, **Reset widths**, **Reset columns** |

Les libellés des info-bulles sont : **Drag to move the column**, **Hide column**, **Show column**, **Fit width to content**.

> La case à cocher (`cb`) reste toujours en première position et ne peut pas être masquée. La colonne **Title** ne peut pas être masquée non plus. La largeur minimale d'une colonne est de 48 px.

Si une colonne devient plus large que l'écran, une barre de défilement horizontale apparaît automatiquement. Sous 992 px de large, les largeurs personnalisées ne sont pas figées : le tableau reste fluide.

---

## 3. Où sont enregistrés vos réglages ?

Les réglages sont conservés **dans votre navigateur** (`localStorage`) sous une clé propre à chaque tableau, par exemple `fcTbl:adminListTableFCitems`.

Ils concernent :

- les colonnes masquées ;
- l'ordre des colonnes ;
- les largeurs.

Ils ne sont **pas** enregistrés dans Joomla et ne suivent donc pas un utilisateur d'un ordinateur à l'autre. Un même réglage peut exister séparément pour :

- la liste des **Items** filtrée par type (`adminListTableFCitems_type_<id>`) et la liste tous types ;
- la recherche **advanced** et la recherche **basic** ;
- le **file manager** et le **file picker**.

Pour repartir de zéro : **Reset widths** (sans rechargement) ou **Reset columns** (avec rechargement).

---

## 4. Cas pratique : la liste des Items

### Colonnes disponibles

`Order`, case à cocher, `Notes`, `Status`, `Title`, `Author`, `Language`, `Associations`, `Type name`, `Template`, colonnes de champs personnalisés (`extra_<field>`), `Access`, `Categories`, `Tags`, `Created`, `Revised`, `Hits`, `Votes`, `Ratings`, `ID`.

Cliquez sur un en-tête pour trier la liste (par exemple `Created`, `Hits` ou `Rating`). Le bouton à côté de l'en-tête **Title** permet d'effacer la recherche en cours ; celui de **Status** efface le filtre d'état.

### Compteurs de catégories et de tags (nouveau en 5.5)

Dans les colonnes **Categories** et **Tags**, une pastille bleue indique le nombre total d'éléments liés. Cliquez dessus pour filtrer immédiatement la liste sur cette catégorie ou ce tag.

> **Attention** : ce compteur reflète **tous** les éléments de la catégorie ou du tag, indépendamment des filtres actifs de la liste. Le filtre appliqué par la pastille utilise l'état `ALL`.

Les noms de tags cliquables ouvrent l'édition du tag si vous avez le droit de le modifier. Si vous n'avez pas ce droit, le nom s'affiche en texte simple.

### Afficher les colonnes d'un champ personnalisé

Un administrateur peut ajouter des colonnes de champs dans **Configuration > Items manager > Items manager extra fields**. Une fois le champ sélectionné, sa colonne apparaît dans la liste (`extra_<nom>`) et peut être masquée, déplacée ou redimensionnée comme les autres.

Le réglage **Items manager columns appearance** permet d'afficher la valeur brute, une coche, ou un HTML nettoyé et tronqué (**Clean HTML and trim**, 100 caractères par défaut, ajustable via **Trim chars**).

Le réglage **Skip columns** masque définitivement certaines colonnes (`Language`, `Associations`, `Categories`, `Tags`, `Template`, `Access`, `Author`, `Created`, `Modified`, `Hits`, `Votes`, `Ratings`, `ID`) : contrairement au sélecteur **Columns**, l'utilisateur ne peut pas les réafficher.

---

## 5. Cas pratique : le gestionnaire de fichiers

Le bouton **Columns** donne accès à toutes les colonnes du gestionnaire : `Num`, `ID`, `Thumb`, `Title`, `Custom 1`, `Custom 2`, `State`, `Access`, `Language`, `Size`, `Hits`, `URL secure`, `Download stamping`, `Usage`, `Items`, `Uploader`, `Upload time`, `E-storage`, `Remove`.

### Les colonnes Custom 1 / Custom 2 (nouveau en 5.5)

Ces colonnes n'existent que si la propriété correspondante est activée, globalement ou dans au moins un champ Fichier. Leur libellé est repris de la configuration ; si les champs utilisent des libellés différents, la colonne s'affiche comme **Custom 1** / **Custom 2** avec un info-bulle qui les liste.

> Les propriétés personnalisées ne sont pas disponibles en mode `folder_mode`.

### Dans le sélecteur de fichiers (file picker)

Le sélecteur dispose en plus de :

- une case **check-all** dans l'en-tête et dans la toolbar ;
- un compteur de fichiers sélectionnés `[data-picker-count]` ;
- une colonne **Items** indiquant combien d'éléments utilisent le fichier (`-` pour un fichier encore en attente de liaison) ;
- des actions de ligne **View** ou **Download** et **Edit File** (ou **Edited by another admin** si le fichier est verrouillé).

> La case **check-all** ne sélectionne que la page courante. Les actions groupées ne s'appliquent qu'aux cases cochées.

---

## 6. Tri, filtres et réordonnancement

- **Tri** : cliquez sur un en-tête de colonne ; les champs cachés `filter_order` et `filter_order_Dir` sont mis à jour automatiquement.
- **Réordonnement manuel** : flèches haut/bas ou glisser-déposer dans les gestionnaires qui le permettent (Items si `draggable_reordering=1`, Categories, Fields).
- **Filtres et pagination** : chaque gestionnaire propose sa recherche, ses filtres, la limite par page et le nombre de résultats. Les boutons de filtre remettent la pagination à la première page.

Dans **Configuration > Items manager**, vous pouvez choisir le style des onglets de type (**Browser tabs**, **Hanging tabs**, **Underline**, **Flat**, **Pills**, **Bootstrap tabs**), le style des filtres (**Classic** ou **Modern**) et leur application (**Instant** ou **Apply button**).

---

## À savoir

- Les outils de colonnes sont actifs dans 11 vues ; les sélecteurs plus anciens (`itemelement`, `tagelement`, `fccategoryelement`, `mediadatas`) utilisent encore l'ancien système.
- La colonne **Notes** est masquée automatiquement quand toutes ses cellules sont vides ; elle ne peut pas être réaffichée tant qu'elle reste vide.
- Le double-clic sur le bord d'un en-tête adapte la largeur au contenu, plafonnée à 600 px.
- **Reset columns** efface les réglages de la table courante et recharge la page.

---

## Voir aussi

- [Personnaliser le tableau de bord](./dashboard.md)
- [Gérer les fichiers et les médias](./files-and-media.md)
- [Configuration des gestionnaires backend](../configuration/backend-managers.md)
