---
sidebar_position: 10
---

# Flux de travail

États de publication, permissions et workflow éditorial.

:::info[Source]
Cette page est générée depuis `admin/config.xml` et les fichiers de langue officiels `en-GB.com_flexicontent.ini` / `fr-FR.com_flexicontent.ini` de FLEXIcontent 5.x.
:::

#### Flux de travail

## Flux de travail standard

#### État par défaut pour les nouveaux contenus

| Option | Description | Valeurs | Défaut |
| --- | --- | --- | --- |
| **Administration**<br />`new_item_state` | Etat sélectionné par défaut lors de la création d'un nouveau contenu. | — | `1` |
| **Chargement automatique dans la partie publique**<br />`new_item_state_fe` | Etat sélectionné par défaut lors de la création d'un nouveau contenu. | — | `1` |

#### Forcer le statut des nouveaux contenus (pour les non-éditeurs)

:::note
--En attente d'approbation (génère immédiatement un courriel de notification) -- Brouillon ( l'utilisateur va mettre manuellement en état 'en attente d'approbation' avec le bouton de demande de Publication)
:::

| Option | Description | Valeurs | Défaut |
| --- | --- | --- | --- |
| **Administration**<br />`non_publishers_item_state` | Le statut sera forcé lors de la création du contenu par des auteurs qui n'ont pas le droit de publier | — | `-4` |
| **Chargement automatique dans la partie publique**<br />`non_publishers_item_state_fe` | Le statut sera forcé lors de la création du contenu par des auteurs qui n'ont pas le droit de publier | — | `-3` |

## Configuration de la gestion des versions

| Option | Description | Valeurs | Défaut |
| --- | --- | --- | --- |
| **Activer la gestion des versions**<br />`use_versioning` | Activer la fonction de gestion des versions dans le composant FLEXIcontent. | — | `1` |
| **Comparaison de version**<br />`allow_versioncomparing` | Désactive le moteur de comparaison des versions qui permet de visualiser la différence entre deux versions. Remarque : le moteur peut générer certaines erreurs en fonction de l'éditeur utilisé. | — | `1` |
| **Versions à conserver**<br />`nr_versions` | Choisissez le nombre de version à conserver pour chaque contenu. Un nombre important augmentera la taille de votre base de donnée. Attention lorsque vous choisissez de grosses valeurs comme 50 ou 100. | — | `10` |
| **Nb. de versions par page**<br />`versionsperpage` | Indique le nombre de versions à afficher sur chaque page dans la section de gestion de version d'un contenu. | — | `5` |
| **Publier les changements(nouvelle version)**<br />`auto_approve` | Sélectionnez cette option pour permettre à l'utilisateur de publier des modifications (nouvelle version). Cela peut être utile pour prévisualiser les modifications avant de les rendre publiques | — | `1` |

## Notifications

:::note
Notifications suite à la soumission ou au changement d'un contenu
:::

:::note
Les e-mails de notification utilisent les modèles de messagerie de Joomla. Modifiez l’objet et le corps de chaque notification dans **Système → Modèles de messagerie**, en filtrant sur l’extension **FLEXIcontent**. Les balises disponibles incluent : **&#123;TITLE&#125;**, **&#123;STATE&#125;**, **&#123;CREATOR&#125;**, **&#123;MODIFIER&#125;**, **&#123;EDITOR_NAME&#125;**, **&#123;CREATED&#125;**, **&#123;MODIFIED&#125;**, **&#123;CATEGORIES&#125;**, **&#123;VIEW_URL&#125;**, **&#123;EDIT_URL_FE&#125;**, **&#123;EDIT_URL_BE&#125;**, **&#123;NOTIFY_TEXT&#125;**, **&#123;CATEGORY_TEXT&#125;**. Les champs personnalisés FLEXIcontent sont disponibles sous **&#123;FIELD_FIELDNAME&#125;** ou directement sous **&#123;FIELDNAME&#125;** (nom du champ en majuscules, caractères non alphanumériques remplacés par des tirets bas, ex. **&#123;FIELD_FLOORS&#125;** ou **&#123;FLOORS&#125;**), et tous les champs non cœur ensemble sous **&#123;FIELDS&#125;**. Un nom de champ ne remplace jamais une balise cœur comme **&#123;TITLE&#125;**. **Blocs conditionnels :** l’objet, le corps texte et le corps HTML du modèle peuvent contenir des blocs **&#123;if ...&#125;...&#123;elseif ...&#125;...&#123;else&#125;...&#123;/if&#125;**. Variables de contexte : **catid**, **incat**, **state_id**, **lang**, **type_id**, **item_id**, **author_id**, **editor_id**. Les champs personnalisés sont testés avec **field_name** (ex. **&#123;if field_floors&#125;Étage : &#123;FIELD_FLOORS&#125;&#123;/if&#125;**). Opérateurs : **=**, **!=**, **in**, **not in**, **contains**, **not contains**, **&gt;**, **&gt;=**, **=100000&#125;Premium&#123;/if&#125;**. Les mots-clés et les comparaisons de chaînes ne sont pas sensibles à la casse. Les conditions n’affectent que le texte, pas les destinataires. Elles sont évaluées sur le contenu du modèle enregistré dans Modèles de messagerie ; les modèles fournis utilisent des clés de langue et doivent être modifiés et enregistrés une fois pour contenir du texte conditionnel. Une condition invalide conserve le contenu et ne bloque jamais l’e-mail.
:::

| Option | Description | Valeurs | Défaut |
| --- | --- | --- | --- |
| **Activer les notifications**<br />`enable_notifications` | Cette option permet d'activer l'envoi de notification automatique par email suite à la soumission ou la modification d'un contenu. | — | `0` |
| **Debug des notifications**<br />`nf_enable_debug` | -- Activer ceci pour: (a) afficher les informations de débogage et aussi (b) **forcer l'envoi de notifications par e-mail sur chaque opération de sauvegarde**, -- Normalement, les notifications seront envoyées SEULEMENT (a) une fois par session pour chaque élément de contenu ou (b)**lorsque ses catégories sont modifiées**. | — | `0` |

### Création d’e-mail

| Option | Description | Valeurs | Défaut |
| --- | --- | --- | --- |
| **Envoyer les emails en copie cachée**<br />`nf_send_as_bcc` | Activez cette option pour empêcher les destinataires de recevoir des e-mails et de voir d'autres destinataires. **NOTE**: cela obligera l'administrateur du site à être le principal destinataire de l'e-mail de notification | — | `1` |

### Email destinataires

| Option | Description | Valeurs | Défaut |
| --- | --- | --- | --- |
| **Choisir**<br />`nf_allow_cat_specific` | Sélectionnez cette option pour autoriser les notifications qui dépendent de la catégorie dans laquelle les contenus sont affectés. Cela montrera également la sélection des destinataires dans chaque configuration de chaque catégorie | — | `1` |

#### Nouveau Contenu : Peu importe le statut (à partir des auteurs qui peuvent publier)

| Option | Description | Valeurs | Défaut |
| --- | --- | --- | --- |
| **États des contenus**<br />`states_notify_new` | L'email de notification sera envoyé quand le contenu aura un des états sélectionnés. | — | — |
| **Groupes d'utilisateurs**<br />`usergrps_notify_new` | L'email de notification sera envoyé quand l'auteur fera partie de l'un des groupes sélectionnés. | — | — |
| **Id Utilisateur/liste de noms**<br />`userlist_notify_new` | Entrez les identifiants d'utilisateur ou les noms (les noms d'utilisateur pas de noms complets) et séparez les valeurs avec des virgules | — | — |
| **Texte personnalisé**<br />`text_notify_new` | Entrez un texte supplémentaire personnalisé à inclure dans l'e-mail de notification. **NOTE**: Ceci sera filtré comme une chaîne de langue (via JText) | — | — |

#### Nouveau Contenu: En attente de publication (pour les auteurs qui n'ont pas le droit de publication)

| Option | Description | Valeurs | Défaut |
| --- | --- | --- | --- |
| **Groupes d'utilisateurs**<br />`usergrps_notify_new_pending` | L'email de notification sera envoyé quand l'auteur fera partie de l'un des groupes sélectionnés. | — | — |
| **Id Utilisateur/liste de noms**<br />`userlist_notify_new_pending` | Entrez les identifiants d'utilisateur ou les noms (les noms d'utilisateur pas de noms complets) et séparez les valeurs avec des virgules | — | — |
| **Texte personnalisé**<br />`text_notify_new_pending` | Entrez un texte supplémentaire personnalisé à inclure dans l'e-mail de notification. **NOTE**: Ceci sera filtré comme une chaîne de langue (via JText) | — | — |

#### Mise à jour d'un contenu: PAS BESOIN D'APPROBATION DE LA VERSION (pour les auteurs qui peuvent publier )

| Option | Description | Valeurs | Défaut |
| --- | --- | --- | --- |
| **États des contenus**<br />`states_notify_existing` | L'email de notification sera envoyé quand le contenu aura un des états sélectionnés. | — | — |
| **Groupes d'utilisateurs**<br />`usergrps_notify_existing` | L'email de notification sera envoyé quand l'auteur fera partie de l'un des groupes sélectionnés. | — | — |
| **Id Utilisateur/liste de noms**<br />`userlist_notify_existing` | Entrez les identifiants d'utilisateur ou les noms (les noms d'utilisateur pas de noms complets) et séparez les valeurs avec des virgules | — | — |
| **Texte personnalisé**<br />`text_notify_existing` | Entrez un texte supplémentaire personnalisé à inclure dans l'e-mail de notification. **NOTE**: Ceci sera filtré comme une chaîne de langue (via JText) | — | — |

:::note
Mise à jour d'un contenu: BESOIN DE L'APPROBATION DE LA VERSION (pour les auteurs qui ne peuvent pas publier, la gestion des versions doit être activé)
:::

| Option | Description | Valeurs | Défaut |
| --- | --- | --- | --- |
| **Groupes d'utilisateurs**<br />`usergrps_notify_existing_reviewal` | L'email de notification sera envoyé quand l'auteur fera partie de l'un des groupes sélectionnés. | — | — |
| **Id Utilisateur/liste de noms**<br />`userlist_notify_existing_reviewal` | Entrez les identifiants d'utilisateur ou les noms (les noms d'utilisateur pas de noms complets) et séparez les valeurs avec des virgules | — | — |
| **Texte personnalisé**<br />`text_notify_existing_reviewal` | Entrez un texte supplémentaire personnalisé à inclure dans l'e-mail de notification. **NOTE**: Ceci sera filtré comme une chaîne de langue (via JText) | — | — |

#### Flux de travail

### Fonctionnalités ajoutées après 5.5

#### Notifications d’avis

| Option | Description | Valeurs | Défaut |
| --- | --- | --- | --- |
| **Activer les notifications d’avis**<br />`enable_review_notifications` | Envoie un e-mail aux destinataires lorsqu’un visiteur soumet ou modifie un avis. Un échec d’envoi n’empêche jamais l’enregistrement de l’avis. | `0` = No<br />`1` = Yes | `0` (No) |
| **Nouveaux avis**<br />`rv_notify_new` | Envoie un e-mail pour un nouvel avis. | `0` = No<br />`1` = Yes | `1` (Yes) |
| **Avis modifiés**<br />`rv_notify_edited` | Envoie un e-mail lorsqu’un avis existant est modifié. | `0` = No<br />`1` = Yes | `0` (No) |
| **Quels avis**<br />`rv_notify_scope` | Signale tous les avis ou seulement ceux en attente d’approbation. | `0` = All<br />`1` = Only pending | `0` (All) |
| **Groupes d’utilisateurs / liste d’utilisateurs**<br />`usergrps_notify_review`, `userlist_notify_review` | Destinataires ; la liste d’utilisateurs accepte des IDs ou des noms d’utilisateur séparés par des virgules. | — | — |
| **Envoyer les e-mails en CCI**<br />`rv_nf_send_as_bcc` | Masque les destinataires et utilise l’adresse administrateur du site comme destinataire principal. | `0` = No<br />`1` = Yes | `1` (Yes) |
| **Texte personnalisé supplémentaire**<br />`text_notify_review` | Ajouté au modèle d’e-mail via `{NOTIFY_TEXT}`. | — | — |

Modèles : **Review submitted** et **Review edited** dans **Système → Modèles de messagerie**. Voir [Avis multilingues et traduction automatique](../tutorials/machine-translation.md).

#### Notifications de commentaires et questions

| Option | Description | Valeurs | Défaut |
| --- | --- | --- | --- |
| **Activer les notifications de discussion**<br />`enable_discussion_notifications` | Envoie un e-mail aux modérateurs pour les commentaires et réponses des visiteurs. | `0` = No<br />`1` = Yes | `0` (No) |
| **Nouveaux commentaires et questions**<br />`dc_notify_new` | Envoie un e-mail pour un nouveau commentaire/question. | `0` = No<br />`1` = Yes | `1` (Yes) |
| **Réponses**<br />`dc_notify_replies` | Envoie un e-mail pour les réponses ; les réponses backend des gestionnaires sont exclues. | `0` = No<br />`1` = Yes | `1` (Yes) |
| **Quels commentaires**<br />`dc_notify_scope` | Tous les commentaires ou seulement ceux en attente d’approbation. | `0` = All<br />`1` = Only pending | `0` (All) |
| **Groupes d’utilisateurs / liste d’utilisateurs**<br />`usergrps_notify_discussion`, `userlist_notify_discussion` | Destinataires. | — | — |
| **Envoyer les e-mails en CCI**<br />`dc_nf_send_as_bcc` | Masque les adresses des destinataires. | `0` = No<br />`1` = Yes | `1` (Yes) |

Modèles : **Comment or question submitted** et **Reply or answer submitted**. Voir [Commentaires et questions](../tutorials/comments-and-questions.md).

#### Collaboration par e-mail et notifications d’expiration

Déplacé de Flexisyspro vers le cœur par la PR [#1554](https://github.com/FLEXIcontent/flexicontent-cck/pull/1554).

| Option | Description | Valeurs | Défaut |
| --- | --- | --- | --- |
| **Collaborer par e-mail**<br />`enable_collaboration_email` | Permet aux éditeurs d’envoyer à un co-auteur un lien pour modifier un contenu. Nécessite le droit de modification du contenu des deux côtés. | `0` = No<br />`1` = Yes | `0` (No) |
| **E-mails d’expiration des contenus**<br />`expiration_notifications` | Vérifie les contenus publiés au chargement de page, au plus une fois toutes les 15 minutes. | `0` = No<br />`1` = Yes | `0` (No) |
| **Jours avant ou après expiration**<br />`expiration_notify_days` | Décalages séparés par des virgules ; les valeurs négatives sont après expiration. | — | `30,15,7,2,0,-1` |
| **Notifier le propriétaire du contenu**<br />`expiration_notify_owner` | Envoie aussi un e-mail au propriétaire en plus des groupes. | `0` = No<br />`1` = Yes | `1` (Yes) |
| **Notifier ces groupes d’utilisateurs**<br />`expiration_notify_groups` | Destinataires supplémentaires. | — | — |
| **Masquer les adresses e-mail des groupes via CCI**<br />`expiration_send_as_bcc` | Le destinataire principal est défini ci-dessous ou correspond par défaut à l’expéditeur du site. | `0` = No<br />`1` = Yes | `1` (Yes) |
| **Destinataire principal pour la CCI**<br />`expiration_main_recipient` | Remplace l’adresse d’expéditeur du site. | — | — |

Voir [Fonctionnalités Flexisyspro désormais dans le cœur](../tutorials/flexisyspro-to-core.md).
