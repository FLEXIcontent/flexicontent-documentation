---
sidebar_position: 2
title: Personnaliser le tableau de bord
description: Réorganiser le tableau de bord d'administration FLEXIcontent, ajouter des tuiles, exporter ou importer une disposition.
---

# Personnaliser le tableau de bord FLEXIcontent

**Public** : administrateur Joomla avec droit `core.admin` sur le composant FLEXIcontent.
**Durée** : 5 à 10 minutes.
**Nouveau en 5.3** : le tableau de bord est entièrement réorganisable, renommable, redimensionnable et exportable.

Le tableau de bord est la page d'accueil de FLEXIcontent (`Components > FLEXIcontent`). Il regroupe des « tuiles » de lancement vers les gestionnaires, les éléments en attente et les informations système.

## 1. Ouvrir le tableau de bord

Dans l'administration Joomla : **Components > FLEXIcontent**.

La page se compose de deux parties :

- en haut, des **notifications** : post-installation à terminer, configuration non sauvegardée, absence de catégories ou de menu, note sur le moteur de base de données InnoDB ;
- en dessous, une **grille de blocs** contenant les tuiles et les cartes système.

### Les blocs par défaut

| Bloc | Contenu |
|---|---|
| **Content editing** | Items, Categories, Files, Comments |
| **Types & fields** | Types, Fields, Tags |
| **Waiting for action** | éléments en attente, révisés, en cours ou brouillons |
| **Content display** | Templates, Search indexes, Search Logs, Statistics, Reviews |
| **Users & Groups** | Users, Groups |
| **System info** | vérification de version, prérequis PHP/base de données, à propos |
| **Expert Usage** | Import, Plugins - Fields, Plugins - System, Plugins - Flexicontent |
| **Help** | Support |

Deux blocs sont **toujours présents** et ne peuvent pas être supprimés : **Waiting for action** et **System info**. Vous pouvez les déplacer, les redimensionner et les renommer.

> **Condition** : le bouton de personnalisation n'apparaît qu'après la post-installation et la première sauvegarde de la configuration, et uniquement pour un utilisateur disposant de `core.admin`.

---

## 2. Utiliser les tuiles et leurs raccourcis

Une tuile ouvre le gestionnaire correspondant au clic sur son icône ou son libellé :

- **Items**, **Categories**, **Types**, **Fields**, **Tags**, **Users**, **Groups** possèdent un lien « + » à côté du libellé : il ouvre directement la création d'un élément, d'une catégorie, d'un type, d'un champ, d'un tag, d'un utilisateur ou d'un groupe.
- Pour **Items**, le « + » affiche d'abord un choix de type, puis le formulaire.
- **Search Logs**, **Plugins - Fields**, **Plugins - System**, **Plugins - Flexicontent** et **Support** s'ouvrent dans une fenêtre modale.
- Suivant la configuration, la tuile **Comments** pointe vers JComments, Komento ou une URL personnalisée. La tuile **Reviews** n'apparaît que si les avis sont activés et qu'un champ Voting avec `allow_reviews` est présent.

Dans la carte **Waiting for action**, dépliez un accordéon pour voir les éléments concernés, puis cliquez sur un titre pour l'ouvrir dans une modale d'édition. Le lien **Show all (Items manager)** ouvre la liste complète avec le filtre d'état correspondant :

- **Pending** : `filter_state=PE`
- **Revised version** : `filter_state=RV`
- **In progress** : `filter_state=IP`
- **Draft** : `filter_state=OQ`

La carte **System info** affiche :

- **Update check** : **OK**, **Update available** ou **Check failed** ;
- **PHP/DB Requirements** : **OK**, **Notice** ou **Warning** ;
- **About FLEXIcontent** : licence GPL et crédits.

---

## 3. Passer en mode personnalisation

Cliquez sur **Customize dashboard** en bas de la grille.

La barre d'édition apparaît avec les boutons :

| Bouton | Action |
|---|---|
| **Export** | télécharge le layout courant en `flexicontent-dashboard.json` |
| **Import** | charge un fichier de layout JSON |
| **Add block** | crée un nouveau bloc vide |
| **Default layout** | rétablit la disposition d'origine |
| **Cancel** | quitte sans enregistrer et recharge la page |
| **Save** | enregistre le layout et recharge la page |

L'aide affichée rappelle : *« Drag blocks and buttons to reorder them, rename them by clicking on their text, use the width buttons to resize blocks. »*

---

## 4. Réorganiser les blocs

1. Saisissez la poignée `⋮⋮` en haut d'un bloc et glissez-le à la position souhaitée.
2. Cliquez sur le titre du bloc et tapez un nouveau nom (100 caractères maximum).
3. Utilisez les boutons de largeur **1/4**, **1/3**, **1/2**, **2/3** ou **1/1** pour occuper respectivement un quart, un tiers, une moitié, deux tiers ou toute la largeur de la grille.
4. Choisissez une couleur de fond ; le bouton `↺` (**Reset color**) rétablit la couleur par défaut.
5. Le bouton `✕` supprime un bloc personnalisé, ou retire une tuile d'un bloc.

> Sur un écran plus étroit que 1200 px, la grille passe en une seule colonne : les largeurs choisies n'ont plus d'effet visuel.

---

## 5. Ajouter ou modifier une tuile

### Tuile prédéfinie

1. Cliquez sur **+ Add button**.
2. Dans l'onglet **FLEXIcontent buttons** ou **Standard buttons**, cliquez sur la puce souhaitée.
3. Les puces déjà utilisées sont désactivées : chaque bouton intégré ne peut figurer qu'une seule fois dans le layout.
4. Cliquez sur **Add**.

Sur une tuile intégrée, le bouton `+` de l'éditeur permet d'afficher ou masquer son lien de création (« Show / hide the "+" (create) link »).

### Lien personnalisé

1. Dans la modale **+ Add button**, ouvrez **Custom link**.
2. Renseignez **Title**, **URL**, **Icon** (la grille d'icônes est proposée dessous) et **Open in** :
   - **Same window**
   - **New tab**
   - **Modal popup**
3. Cliquez sur **Add** ; pour modifier un lien existant, cliquez sur son crayon `✎` puis sur **Save**.

Les URL acceptées sont `http://`, `https://`, `mailto:` et les URL relatives. `javascript:`, `data:` et les URL commençant par `//` sont refusées. Une URL est limitée à 1000 caractères.

---

## 6. Exporter, importer ou réinitialiser

- **Export** crée un fichier `flexicontent-dashboard.json` de la forme `{"type":"flexicontent-dashboard","version":2,"layout":...}` : utile pour sauvegarder votre disposition ou la transmettre à un autre site.
- **Import** vérifie le fichier dans le navigateur, puis applique la disposition dans l'éditeur. Un message confirme : *« Layout imported. Review it and click Save to apply it. »* Si le fichier est invalide : *« The file is not a valid FLEXIcontent dashboard layout »*.
- **Default layout** rétablit la disposition d'origine.

> **Important** : après un import, cliquez sur **Save**. Tant que vous n'avez pas sauvegardé, aucun changement n'est appliqué définitivement.

---

## 7. Réglages liés au tableau de bord

Dans **Components > FLEXIcontent > Configuration**, onglet **Dashboard** :

| Réglage | Effet |
|---|---|
| **Help** (`support_url`) | URL de la tuile Support |
| **Show version check** (`show_updatecheck`) | `Yes` : vérification automatique ; `No` : vérification à l'ouverture du slide |
| **Hide buttons** (`dashboard_buttons_hide`) | Ancien réglage : ne s'applique que tant qu'aucun layout personnalisé n'a été sauvegardé |
| **Disable sliders** (`dashboard_sliders_disable`) | Masque les accordéons : pending, revised, in progress, draft, version |
| **Modal item edit** (`dashboard_modal_item_edit`) | Ouvre l'édition d'élément en popup |
| **Disable FC logo**, **Hide license and credits** | Personnalisation de la carte système |

> **À savoir** : masquer un bouton ne retire pas l'accès à la vue correspondante ; les droits restent gérés par les permissions Joomla. Le layout est **global au composant**, stocké dans les paramètres de `com_flexicontent` : tous les administrateurs `core.admin` voient la même disposition.

---

## Voir aussi

- [Personnaliser les listes et les colonnes](./lists-and-columns.md)
- [Configuration des gestionnaires backend](../configuration/backend-managers.md)
