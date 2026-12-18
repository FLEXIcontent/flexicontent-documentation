---
sidebar_position: 14
title: Fonctionnalités Flexisyspro désormais dans le cœur
description: Configurer les fonctionnalités qui sont passées de Flexisyspro au cœur de FLEXIcontent, et ne garder le plugin que pour les shortcodes.
---

# Fonctionnalités Flexisyspro désormais dans le cœur

**Public** : administrateurs mettant à jour des sites qui utilisaient Flexisyspro.  
**Durée** : 10 minutes.  
**Modifié après la 5.5** par la PR [#1554](https://github.com/FLEXIcontent/flexicontent-cck/pull/1554).

Plusieurs fonctionnalités qui nécessitaient auparavant le plugin système **Flexisyspro** fonctionnent maintenant dans le cœur de FLEXIcontent. Le plugin reste disponible pour les **shortcodes** et est ajouté au package, mais il est installé **désactivé par défaut** (`27cc79ecc`). Vous n’avez plus besoin de l’activer pour les fonctionnalités ci-dessous.

## Ce qui est passé dans le cœur

| Ancienne fonctionnalité Flexisyspro | Où c’est maintenant | Ce qu’il faut configurer |
| --- | --- | --- |
| Export CSV filtré par lots | Gestionnaire d’éléments / export CSV | Options **Export CSV** existantes ; les filtres, le tri et la pagination courants sont conservés entre les lots. |
| Mappings d’import et valeurs automatiques | Import CSV | Paramètres d’import de champ existants. Le code évaluateur PHP est partagé entre types de champs et nécessite toujours les droits Super Utilisateur. Les transformations invalides interrompent l’import au lieu d’enregistrer des données incomplètes. |
| Bouton *Collaborer (e-mail)* | Formulaire d’élément et options du composant | **Options → Workflow → Collaborer par e-mail** (`enable_collaboration_email`). |
| E-mails d’expiration d’élément | Options du composant et plugin système standard | **Options → Workflow → E-mails d’expiration** (`expiration_notifications`). |
| Traitement champ/valeur utilisé par les shortcodes | Cœur FLEXIcontent | Pas d’option séparée ; le cœur gère le traitement des champs. |

Flexisyspro lui-même ne fait plus que **remplacer les shortcodes FIELD, ITEM et LINK** partout dans le contenu. Son option `debug_replacements` est désactivée par défaut.

## 1. Activer la collaboration par e-mail

1. Allez dans **Options → Workflow** et passez **Collaborer par e-mail** (`enable_collaboration_email`) sur **Oui**. C’est désactivé par défaut.
2. Dans le formulaire d’élément en administration, un éditeur ayant la permission de modifier l’élément peut utiliser **Envoyer à un co-auteur un lien pour modifier cet élément**.
3. Saisissez l’adresse du co-auteur, un sujet/message optionnel et envoyez avec un jeton POST valide.

L’e-mail utilise le système de mail Joomla et l’**adresse de réponse de l’éditeur connecté**. Le destinataire doit toujours avoir la permission de modifier l’élément. Bloquer le plugin ne supprime plus cette fonctionnalité ; bloquer l’option du composant oui.

## 2. Activer les notifications d’expiration

1. Allez dans **Options → Workflow → Notifications** et passez **E-mails d’expiration** (`expiration_notifications`) sur **Oui**.
2. Définissez **Jours avant ou après expiration** (`expiration_notify_days`), par ex. `30,15,7,2,0,-1` (défaut). Les valeurs négatives sont des jours après expiration.
3. Choisissez si vous voulez **Notifier le propriétaire de l’élément** (`expiration_notify_owner`, Oui par défaut) et quels **groupes d’utilisateurs** (`expiration_notify_groups`) reçoivent une copie.
4. Avec **Masquer les adresses des groupes en CCI** (`expiration_send_as_bcc`, Oui par défaut), définissez **Destinataire principal pour CCI** (`expiration_main_recipient`) ou laissez vide pour utiliser l’adresse d’expéditeur du site.

Les vérifications s’exécutent au chargement d’une page, au plus une fois toutes les 15 minutes, via le plugin système FLEXIcontent standard. Les envois propriétaire et groupe sont suivis séparément, y compris pour les éléments replanifiés.

## 3. Export et import CSV

- L’export CSV utilise le paramètre d’export administrateur existant et la requête du modèle Items. Le filtrage et le tri sont conservés entre les lots, et le budget d’exécution est mesuré en secondes.
- Le **filtre de titre des éléments** est utilisé quand aucun périmètre de recherche n’est sélectionné, comme dans le gestionnaire d’éléments.
- Les liens CSV conservent les filtres, le tri et la pagination courants (PR [#1532](https://github.com/FLEXIcontent/flexicontent-cck/pull/1532)).
- Les mappings d’import et valeurs automatiques ne dépendent plus de Flexisyspro ; voir [Importer et exporter les contenus](./import-export.md).
- Si aucun champ n’est configuré pour l’export, l’interface explique maintenant pourquoi (PR [#1526](https://github.com/FLEXIcontent/flexicontent-cck/pull/1526)).

## 4. Checklist de mise à jour

1. Mettez à jour FLEXIcontent. Flexisyspro est installé/mis à jour mais laissé désactivé s’il ne l’était pas déjà.
2. Activez **Collaborer par e-mail** et/ou **E-mails d’expiration** uniquement si vous utilisiez ces fonctionnalités auparavant.
3. Testez un export CSV filtré et un import avec mappings sur une copie du site.
4. N’activez Flexisyspro que si votre contenu utilise les shortcodes `[FIELD …]`, `[ITEM …]` ou `[LINK …]`. Laissez son option de debug désactivée en production.

:::warning[Shortcodes après mise à jour]
Joomla conserve l’état activé du plugin lors des mises à jour. Si les shortcodes cessent de fonctionner, vérifiez que Flexisyspro est activé et que les trois commutateurs de remplacement sont toujours actifs. Toutes les formes d’appel acceptées sont listées dans la [référence des shortcodes](../plugins/system-flexisyspro.md#référence-des-shortcodes) ; les mêmes exemples sont liés depuis la description du plugin dans **Extensions → Plugins**.
:::

## Voir aussi

- [Système — Flexisyspro](../plugins/system-flexisyspro.md)
- [Workflow](../configuration/workflow.md)
- [Export CSV](../configuration/csv-export.md)
- [Importer et exporter les contenus](./import-export.md)
