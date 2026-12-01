---
sidebar_position: 5
title: Gérer les fichiers et les médias
description: Utiliser le gestionnaire de fichiers, le sélecteur Mes fichiers, Uppy, les aperçus et les quotas de téléchargement.
---

# Gérer les fichiers et les médias

**Public** : rédacteurs, responsables de contenu et administrateurs.
**Durée** : 15 minutes.
**Nouveau en 5.3** : retour du glisser-déposer avec Uppy, aperçus PDF/Office dans la fenêtre d'envoi, bibliothèque « Mes fichiers » au style JA6, colonnes personnalisées et quotas de téléchargement par groupe.

FLEXIcontent gère les médias à trois niveaux :

| Niveau | Entrée | Rôle |
|---|---|---|
| Gestionnaire | **Components > FLEXIcontent > Files** (`view=filemanager`) | Liste globale, envoi, propriétés, droits, statistiques, fichiers orphelins |
| Bibliothèque | **Mes fichiers** depuis un champ (`view=fileselement`) | Réutiliser un fichier existant dans un élément |
| Champs | `File`, `Image`, `MediaFile`, `SharedMedia` | Envoyer, lier ou afficher un média dans le contenu |

## 1. Ouvrir le gestionnaire de fichiers

Dans l'administration : **Components > FLEXIcontent > Files**. L'accès nécessite `core.manage` sur `com_flexicontent`.

La barre d'outils propose, selon vos droits :

- changer l'état (**Published** / **Unpublished**) ;
- changer l'accès en masse (**Access**) ;
- **Delete** (suppression simple) ;
- **Remove associations and delete** : retire aussi les affectations dans les champs et les versions ; cette action exige `flexicontent.deletefile` **et** `core.edit` sur `com_content` ;
- **Check-in** ;
- indexer les statistiques de fichiers, avec ou sans analyse des URL ;
- recalculer les tailles sélectionnées ;
- **Orphaned files** (fichiers orphelins).

Deux boutons permettent d'ajouter un fichier :

- **Upload files** : ouvre le tableau de bord Uppy ;
- **Add link** / **Add URL** : ajoute soit une URL distante (`Link type = URL link`), soit un lien vers le gestionnaire média Joomla (`Joomla Media link`).

---

## 2. Envoyer des fichiers avec Uppy

1. Cliquez sur **Upload files** dans le gestionnaire ou sur l'icône d'envoi d'un champ.
2. Glissez vos fichiers dans la zone **Déposez vos fichiers ici ou cliquez pour les choisir**, ou cliquez pour les sélectionner.
3. Vérifiez les restrictions affichées : **Types de fichiers acceptés**, nombre maximum de fichiers et taille maximale.
4. Utilisez l'aperçu (image, PDF, audio, vidéo, Office) si nécessaire, puis lancez le transfert.
5. La fenêtre reste ouverte pendant le transfert ; les erreurs d'affectation sont signalées dans le tableau de bord Uppy.

Le bouton **Envoyer** (`FLEXI_MEDIA_ACTION_UPLOAD`) est disponible dans les champs lorsque l'upload est autorisé. L'envoi exige le droit `flexicontent.uploadfiles`.

### Aperçus dans la fenêtre d'envoi

- **PDF** : affiché dans une iframe avec `#view=FitH`.
- **Audio / vidéo** : lecteur natif avec contrôles.
- **Office** : viewer local et sandboxé. DOCX, PPTX (sélecteur de diapositives) et classeurs pris en charge ; limite à **16 Mo**, **200 lignes** et **50 colonnes** par feuille. Aucun service externe n'est contacté.
- Le bouton **Preview** s'affiche uniquement si GLightbox est disponible et si le type est pris en charge ; l'URL temporaire est révoquée à la fermeture.

---

## 3. Réutiliser un fichier depuis un champ (« Mes fichiers »)

1. Dans le formulaire d'un élément, ouvrez un champ **File**, **Image** ou **MediaFile**.
2. Cliquez sur **Mes fichiers** (`FLEXI_MY_FILES`). La bibliothèque s'ouvre dans une fenêtre modale.
3. Utilisez la barre d'outils :
   - **Mes fichiers** ou **Tous les fichiers** (ce dernier nécessite `viewallfiles`) ;
   - la recherche avec sélecteur de portée et le champ « Rechercher des fichiers » ;
   - le filtre d'extension ;
   - le panneau repliable **Filters** : état, accès, langue, tampon, URL, sécurisé, auteur, élément, avec bouton **Reset filters** ;
   - le tri : ID, nom, titre, taille, date d'envoi, hits, `custom1` / `custom2` ;
   - la bascule grille / liste et la taille des miniatures (90, 120, 150, 200, 250 px) ;
   - la case « tout cocher » et le compteur de fichiers sélectionnés.
4. Cochez les fichiers souhaités, puis cliquez sur **Insert**.
5. La fenêtre se ferme et les fichiers sont affectés au champ.

Chaque ligne propose aussi des actions : **Voir** ou **Télécharger** selon le type et l'emplacement du fichier, et **Modifier** pour ouvrir le formulaire de propriétés. Si le fichier est verrouillé par un autre administrateur, l'action indique **Edited by another admin**.

> La case « tout cocher » ne sélectionne que la page affichée. Les fichiers sécurisés sont ouverts via un contrôle d'accès qui compte un téléchargement ; les fichiers publics s'ouvrent directement.

### Activer la bibliothèque sur un champ

Dans la configuration d'un champ **File** ou **MediaFile**, le réglage `use_myfiles` propose six modes :

| Valeur | Comportement |
|---|---|
| `0` | Envoi inline uniquement |
| `1` | Envoi inline + Mes fichiers sécurisés + URL |
| `2` | Comme `1` + gestionnaire média Joomla |
| `3` | URL + gestionnaire média Joomla ; **aucun envoi FLEXIcontent** |
| `4` | Gestionnaire média Joomla uniquement |
| `5` | Envoi inline + Mes fichiers sécurisés, sans URL |

Le libellé de l'option `3` dans le XML commence par « Inline uploads + My Files reuse modal… », mais le code n'active pas l'envoi dans ce mode.

Pour un champ **Image**, `image_source` définit la source : Joomla Media manager (`-2`), images d'article Joomla (`-1`), base de données réutilisable (`0`) ou dossier propre à l'élément (`1`). Les options `list_all_media_files` et `limit_by_uploader` contrôlent la portée de la bibliothèque.

---

## 4. Modifier les propriétés d'un fichier

Depuis une ligne du gestionnaire ou du sélecteur, cliquez sur **Edit**. Le formulaire permet de régler :

- nom de téléchargement, titre, description ;
- remplacement du fichier ;
- conservation de la date et de l'auteur de l'envoi ;
- langue, accès, tampon de téléchargement, hits ;
- type, taille, stockage, chemin.

Chaque propriété peut être masquée dans **Configuration > File editor**. Le chemin est réservé aux utilisateurs disposant de `flexicontent.editfileproperties` et est masqué par défaut.

### Propriétés personnalisées Custom 1 / Custom 2 (nouveau en 5.3)

Activez-les globalement dans **Configuration > File editor > Custom 1 / Custom 2**, ou uniquement sur un champ File. Vous pouvez définir leur libellé, l'afficher, choisir une valeur par défaut et le nombre de lignes de la zone de texte.

Les colonnes correspondantes apparaissent alors automatiquement dans le gestionnaire et le sélecteur. Le libellé affiché suit cet ordre : libellé global, libellé unique partagé par les champs File, ou libellé générique **Custom 1** / **Custom 2** avec un info-bulle listant les libellés divergents.

> Les propriétés personnalisées ne sont pas disponibles en mode `folder_mode`. Leur HTML est filtré par `ComponentHelper::filterText()` de Joomla.

---

## 5. Afficher un fichier sur le site

Les champs **File** et **MediaFile** proposent l'option **View inside** :

- **Fancybox modal**
- **GLightbox modal (responsive + fullscreen)** — valeur par défaut
- **New window**
- **Same window**

GLightbox est initialisé une seule fois par page pour tous les liens `.fcfile_glightbox`. La navigation au clavier est active, la boucle est activée, le zoom et le déplacement sont désactivés. À la fermeture, la lecture audio/vidéo s'arrête et le focus revient au lien d'origine.

Les actions des champs média sont unifiées : **Envoyer** (`FLEXI_MEDIA_ACTION_UPLOAD`), **Mes fichiers**, **URL**, **Modifier**, **Effacer**, **Récupérer**. Le champ **SharedMedia**, lui, gère des médias distants (YouTube, Vimeo, Dailymotion, embed) : il n'utilise pas le gestionnaire de fichiers.

---

## 6. Limiter les téléchargements par groupe (nouveau en 5.3)

1. Ouvrez **Configuration > Download limits**.
2. Activez **Download limit** (`dl_limit_enable`).
3. Choisissez le mode de comptage :
   - **Any** : chaque téléchargement compte ;
   - **Unique** : un même fichier ne compte qu'une fois dans la fenêtre.
4. Définissez la fenêtre glissante (`dl_limit_window` et son unité : minutes, heures, jours).
5. Ajoutez des lignes **Group / Limit** : une limite par groupe Joomla ; `-1` signifie illimité.
6. Ajustez le multiplicateur pour les invités (`dl_limit_guest_ip_factor`), qui identifie aussi les visiteurs par IP.
7. Renseignez éventuellement le HTML du message affiché quand le quota est atteint (`dl_limit_modal_html`).
8. Pour un champ particulier, utilisez `dl_limit_override` : **Use component**, **Use field** ou **None**.

Les administrateurs `core.admin` ne sont jamais limités. Si un utilisateur appartient à plusieurs groupes, le quota le plus généreux s'applique. Les journalisations sont conservées dans `#__flexicontent_download_log`.

> Le quota ne s'applique qu'au **téléchargement**, pas à la visualisation d'un fichier. Le bouton concerné est désactivé avec `aria-disabled="true"` et une modale explique le blocage.

---

## 7. Droits et maintenance

| Droit | Effet |
|---|---|
| `core.manage` | Accès à l'administration FLEXIcontent |
| `flexicontent.managefiles` | Accès direct au gestionnaire côté site |
| `flexicontent.uploadfiles` | Envoyer des fichiers |
| `flexicontent.viewallfiles` | Voir les fichiers de tous les utilisateurs et la colonne « auteur » |
| `flexicontent.editfileproperties` | Modifier langue, accès, tampon, chemin |
| `flexicontent.deletefile` / `deleteownfile` | Supprimer |

La maintenance **Orphaned files** liste les fichiers non utilisés, avec case « Skip recent », recherche, liste exportable et suppression par lots de 25. Une confirmation est demandée ; la suppression avec désaffectation prévient que les liens saisis manuellement dans les articles sont conservés.

---

## À savoir

- La colonne **Uploader** est masquée si vous n'avez pas `viewallfiles`.
- Les colonnes `custom1` / `custom2` disparaissent si la propriété n'est pas activée.
- À l'état actuel du code, **Échap** ferme le panneau de filtres du sélecteur ou une miniature zoomée, mais pas toute la fenêtre « Mes fichiers ».
- Le formulaire d'élément vérifie la permission de modification du fichier avant d'enregistrer ses propriétés.

---

## Voir aussi

- [Configuration des fichiers](../configuration/files.md)
- [Champ Fichier](../fields/file.md)
- [Champ Image](../fields/image.md)
- [Champ MediaFile](../fields/mediafile.md)
- [Personnaliser les listes et les colonnes](./lists-and-columns.md)
