---
sidebar_position: 9
title: Avis multilingues et traduction automatique
description: Configurer DeepL, Google Translate, OpenAI ou Anthropic, puis traduire des éléments et des avis ou envoyer des notifications d’avis.
---

# Avis multilingues et traduction automatique

**Public** : administrateurs et gestionnaires de contenu.  
**Durée** : 15–20 minutes.  
**Ajouté après la 5.5** par la PR [#1506](https://github.com/FLEXIcontent/flexicontent-cck/pull/1506).

FLEXIcontent peut traduire des **éléments** et des **avis** avec un service de traduction configurable. Les avis sont aussi sensibles à la langue : les notes des versions traduites d’un élément sont partagées, et une traduction d’avis peut afficher un lien vers l’original.

## 1. Choisir un moteur de traduction

1. Allez dans **Composants → FLEXIcontent → Options → Basique → Multilingue → Traduction automatique**.
2. Définissez **Moteur de traduction** (`translation_engine`) :
   - `Aucun (traduction manuelle)` — pas de traduction automatique ;
   - `DeepL`, `Google Translate`, `OpenAI` ou `Anthropic`.
3. Activez chaque service que vous voulez garder disponible avec **Utiliser DeepL / Utiliser Google Translate / Utiliser OpenAI / Utiliser Anthropic**. Un service peut être désactivé sans supprimer ses clés.

| Service | Identifiants | Notes |
| --- | --- | --- |
| DeepL | **Clé API DeepL** (`translation_deepl_key`) | Utilisez une clé du forfait API (les clés du forfait gratuit se terminent par `:fx`), pas un abonnement DeepL Translator. |
| Google Translate | **Clé API Google** (`translation_google_key`) | Projet Google Cloud avec l’API Cloud Translation activée et la facturation configurée. |
| OpenAI | **Clé API OpenAI**, **Modèles OpenAI** | Clé de la plateforme API avec un solde payant et accès à l’API Responses. Les modèles sont saisis un par ligne ; le premier est le défaut. |
| Anthropic | **Clé API Anthropic**, **Modèles Anthropic** | Clé Claude Console avec un solde payant. Les modèles sont saisis un par ligne. |

Les clés sont vérifiées à l’ouverture de la page Options et pendant la saisie. **Tester** traduit un court échantillon et indique l’usage ; l’usage DeepL est affiché dans les réglages et dans la fenêtre de traduction.

### Rotation et HTML

| Option | Valeur recommandée | Rôle |
| --- | --- | --- |
| `translation_rotation` | `Non` pour une seule clé, `Clés dans un service` ou `Tous les services activés` | Avec la rotation, la clé suivante est utilisée après les échecs sélectionnés ci-dessous. La clé qui a fonctionné est réessayée en premier ensuite. |
| `translation_deepl_switch`, `translation_google_switch` | `limit, key, other` | Échecs qui font passer à la clé/service suivant : limite atteinte, clé refusée, autres erreurs de service ou de connexion. |
| `translation_preserve_html` | `Oui` | Conserve les balises HTML en place. Les avis sont en texte brut, donc leurs retours à la ligne sont préservés. |
| `translation_openai_reasoning`, `translation_anthropic_reasoning` | `Défaut du modèle` | Un effort plus faible est plus rapide et moins cher ; la traduction en a rarement besoin. Une valeur refusée par le modèle stoppe la traduction avec la réponse du service. |
| `translation_anthropic_fallback` | `Oui` | Sur les modèles compatibles, Anthropic réessaie un texte refusé sur un autre modèle recommandé. |
| `translation_llm_prompt` | La valeur par défaut convient | Instructions envoyées à OpenAI/Anthropic. `{lang}` est la langue cible, `{source}` l’original. Le format de réponse est ajouté automatiquement. |

:::warning[Modèles de langage et rotation]
OpenAI et Anthropic ne participent **pas** à la rotation des clés. Listez plusieurs IDs de modèles si vous voulez en choisir un autre lors de la traduction d’éléments.
:::

Les textes longs sont découpés selon les limites du service ; avec la préservation HTML, les découpes se font entre éléments. Une réponse qui abîme les balises, liens, classes, IDs ou constructions entre accolades est refusée et rien n’est enregistré.

## 2. Traduire des éléments en lot

1. Ouvrez **Composants → FLEXIcontent → Éléments**.
2. Sélectionnez les éléments puis choisissez **Traduire les éléments sélectionnés** (aussi disponible comme *Traduire (plusieurs éléments) vers 1 langue*).
3. Choisissez la **langue cible**, le moteur et, pour un modèle de langage, le modèle.
4. Sélectionnez ce qu’il faut traduire : **Titre**, **Description**, métadonnées **SEO**, **Alias** et les champs texte souhaités.
5. Activez éventuellement **Mémoriser** pour conserver les choix pour la prochaine traduction. Le contrôle **Traduction on/off** peut désactiver temporairement la traduction sans effacer les choix.
6. Lancez la tâche. Les traductions existantes sont ignorées ; l’usage est rafraîchi après chaque requête.

La traduction d’élément écrit dans la traduction associée à la langue cible. Elle ne crée pas une nouvelle association pour vous.

## 3. Activer les avis multilingues

1. Modifiez le champ **Voting** et ouvrez les réglages des avis :
   - **Avis multilingues** (`reviews_multilang`) = `Oui` ;
   - **Afficher les avis non traduits** (`reviews_show_untranslated`) = `Non` pour n’afficher que la langue de la page et les traductions disponibles ;
   - **Traduction automatique à la publication** (`reviews_auto_translate`) = `Oui` si les modérateurs approuvent des avis dans plusieurs langues.
2. Dans **Composants → FLEXIcontent → Avis**, utilisez le filtre de langue et la vue rapide pour inspecter les traductions d’avis.
3. Utilisez le bouton **Traduire** dans le formulaire d’édition d’un avis pour traduire son titre et son texte sans enregistrer tout de suite ; la traduction par lot est disponible depuis la liste des avis.

Côté site, un avis traduit affiche un bouton pour revenir au texte original. Un visiteur qui a déjà voté sur une autre version linguistique modifie ce vote au lieu d’en ajouter un second.

## 4. Recevoir les notifications d’avis par e-mail

1. Allez dans **Options → Workflow → Notifications → Notifications d’avis**.
2. Passez **Activer les notifications d’avis** (`enable_review_notifications`) sur `Oui`. C’est désactivé par défaut.
3. Choisissez les événements :
   - **Nouveaux avis** (`rv_notify_new`) — activé par défaut ;
   - **Avis modifiés** (`rv_notify_edited`) — désactivé par défaut ;
   - **Quels avis** (`rv_notify_scope`) — tous les avis, ou seulement ceux en attente d’approbation. Cela dépend du réglage d’approbation du champ Voting.
4. Choisissez les destinataires dans **Groupes d’utilisateurs** (`usergrps_notify_review`) ou la **Liste d’IDs/noms d’utilisateurs** (`userlist_notify_review`) — IDs ou noms d’utilisateur, séparés par des virgules.
5. **Envoyer les e-mails en CCI** (`rv_nf_send_as_bcc`) masque les destinataires entre eux et utilise l’adresse administrateur du site comme destinataire principal.
6. Ajoutez un **Texte personnalisé supplémentaire** (`text_notify_review`) optionnel.

Les deux modèles d’e-mail Joomla sont **Avis soumis** et **Avis modifié**. Modifiez-les dans **Système → Modèles d’e-mail**, en filtrant sur **FLEXIcontent**. Les balises utiles incluent `{ITEM_TITLE}`, `{ITEM_URL}`, `{REVIEW_TITLE}`, `{REVIEW_TEXT}`, `{REVIEW_RATING}`, `{REVIEW_STATUS}`, `{REVIEW_LANGUAGE}`, `{REVIEWER_NAME}`, `{REVIEW_URL_BE}` et `{NOTIFY_TEXT}`. Le modèle *modifié* contient aussi `{REVIEW_TITLE_OLD}` et `{REVIEW_TEXT_OLD}`. Les blocs conditionnels `{if ...}...{/if}` supportent `rating`, `approved`, `guest`, `catid`, `lang`, `type_id`, `item_id`, `author_id` et `editor_id`.

L’e-mail est envoyé dès que l’avis est enregistré, avant la traduction automatique. Un échec d’envoi est journalisé mais n’empêche jamais l’enregistrement de l’avis. Les utilisateurs bloqués et les adresses invalides sont ignorés.

## Dépannage

| Symptôme | À vérifier |
| --- | --- |
| `Aucun moteur de traduction sélectionné` | Définissez `translation_engine` dans Options → Basique → Multilingue. |
| `La clé API de … est vide` | Saisissez la clé du service sélectionné, puis cliquez sur **Tester**. |
| `Toutes les N clés ont échoué` | Vérifiez la clé, son solde et les échecs sélectionnés dans les commutateurs de rotation. |
| Un modèle refuse la valeur de raisonnement | Choisissez `Défaut du modèle` ou une valeur acceptée par ce modèle. |
| Erreur de traduction endommagée | Simplifiez le texte ou désactivez la préservation HTML uniquement pour les champs texte brut ; rien n’a été enregistré. |
| Pas d’e-mail sur un nouvel avis | Vérifiez `enable_review_notifications`, les commutateurs d’événements et les destinataires ; contrôlez les modèles d’e-mail Joomla. |

## Voir aussi

- [Collecter les votes et les avis](./reviews-and-votes.md)
- [Options — configuration générale](../configuration/options.md)
- [Workflow](../configuration/workflow.md)
