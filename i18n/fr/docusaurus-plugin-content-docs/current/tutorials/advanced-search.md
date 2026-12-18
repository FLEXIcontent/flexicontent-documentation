---
sidebar_position: 4
title: Utiliser la recherche avancée
description: Configurer et utiliser le formulaire de recherche avancée FLEXIcontent, les modes de mots et les suggestions.
---

# Utiliser la recherche avancée

**Public** : administrateurs (mise en place) et visiteurs (utilisation).
**Durée** : 15 minutes.
**Nouveau en 5.5** : extraits et surlignage améliorés, suggestions respectant les droits d'accès, libellés traduits, prise en charge des langues sans espaces.

La recherche avancée est proposée par le composant FLEXIcontent (`view=search`) et par le module compact `mod_flexiadvsearch`. Elle interroge le plugin de recherche **flexiadvsearch** et les zones Joomla activées.

## 1. Préparer la recherche (administrateur)

### Activer le plugin

Dans **Extensions > Plugins**, activez le plugin **Search - FLEXIcontent Advanced Search** (`flexiadvsearch`). Ses réglages principaux :

| Réglage | Défaut | Effet |
|---|---|---|
| `search_limit` | `50` | Nombre maximum de résultats renvoyés par le plugin |
| `filter_lang` | `1` | Limite aux langues actives |
| `search_archived` | `0` | Inclut ou non les éléments archivés |

> Un `search_limit` trop bas réduit le nombre de pages exploitables : le plugin renvoie au plus 50 résultats avant la pagination de la vue.

### Créer le menu item de recherche

Dans **Menus**, créez un élément de menu vers **FLEXIcontent > Search**, puis réglez :

- **Form placement** : `Left` (`1`), `Top` (`0`) ou `Right` (`2`) ;
- **Selectors display as** : `select` ou `checkboxes` ;
- **Content types** : types proposés dans le formulaire (vide = tous) ;
- **Show search phrase** / **Default search phrase** : affichage et mode par défaut ;
- **Search autocomplete** : `No`, `Simple` ou `Tag-like` ;
- **Min chars** / **Max chars** : `3` / `200` ;
- **Display category list**, **Autodisplay advanced options** ;
- **Text mode** : index basic (`0`) ou index avancé (`1`/`2`) ;
- **Show text fields**, **Show filters**, **Show search areas** ;
- **Results order** et **Limit** (`10` par défaut).

### Construire les index

Pour que les champs soient recherchables et filtrables :

1. Marquez les champs comme « advanced text-searchable » et « filterable » dans leur configuration.
2. Reconstruisez l'index avancé dans **Components > FLEXIcontent > Search indexes**.
3. Sélectionnez les champs concernés dans chaque type de contenu.
4. Reconstruisez aussi l'index **basic** si vous activez les suggestions de mots ou le préfixe de recherche `vvv` pour les mots courts/fréquents.

---

## 2. Remplir le formulaire sur le site

Ouvrez la page de recherche. Le formulaire propose, dans l'ordre :

1. **Content types** — un ou plusieurs types ; ne rien choisir signifie « tous » si le menu le permet.
2. **Words** — votre recherche textuelle.
3. Le sélecteur de combinaison des mots.
4. **Advanced** — déplie les options avancées.
5. **in Fields** — limite la recherche textuelle à certains champs.
6. **Filters** — filtres d'attributs par champ (ils apparaissent après choix d'un type).
7. **Category** — si l'option est activée dans le menu.
8. **Also search in areas / Include (*)** — zones Joomla supplémentaires.
9. **Results order** — tri des résultats.
10. **Go** pour lancer la recherche, **Reset** pour effacer les filtres.

Si aucun type n'est sélectionné, le message **Please select content type before using filters** s'affiche et les filtres ne sont pas proposés.

---

## 3. Choisir le mode de recherche

| Mode | Libellé | Comportement |
|---|---|---|
| `all` | **All words** | Tous les mots sont obligatoires (`+mot*`) |
| `any` | **Any words** | N'importe quel mot peut correspondre |
| `exact` | **Exact phrase** | La phrase exacte est recherchée |
| `natural` | **Phrase** | Recherche en langage naturel |
| `natural_expanded` | **Phrase, more results** | Langage naturel avec expansion de requête |

Les modes **All words** et **Any words** acceptent aussi des phrases entre guillemets. Le formulaire affiche les mots ignorés avec **Words ignored (missing or too common)** et **Words ignored (too short, minimum length: %s)**.

> En 5.5, les mots trop courts pour être indexés sont également retrouvés comme mots entiers sur les pages de catégorie et de recherche. Si vous activez l'option globale **Small / common words** (`add_search_prefix`), reconstruisez les index.

---

## 4. Utiliser les suggestions d'autocomplétion

### Activer et configurer

Choisissez **Simple** ou **Tag-like** dans le menu item ou le module. Puis, dans la configuration globale :

- **Autocomplete scan** (`search_autocomplete_scan`) : nombre de mots scannés, `300` par défaut (50 à 2000) ;
- **Autocomplete limit** (`search_autocomplete_limit`) : nombre de suggestions, `10` par défaut (1 à 30) ;
- **Autocomplete sources** (`search_autocomplete_sources`) : `Words`, `Titles`, `Tags`, `Categories`, `Text field values`, `Item Meta Keywords` ;
- limites spécifiques pour les titres (`5`) et les valeurs de champs (`3`).

> **Piège** : si aucune source n'est cochée, seules les suggestions **Words** sont proposées. Cochez explicitement les sources que vous souhaitez voir.

Le module `mod_flexiadvsearch` peut afficher des suggestions enrichies (image, titre tronqué, champs d'information) et utilise `itemid_force` pour soumettre la recherche au bon menu item.

### Utilisation

- Tapez au moins **1 caractère** : les suggestions apparaissent après environ 200 ms.
- Un **espace final** demande de suggérer le mot suivant ; sinon le dernier mot est traité comme un préfixe.
- En mode **Tag-like**, les suggestions sont gérées par Choices.js ou Select2 sous forme de puces ; les pages suivantes ne proposent que des mots.
- Les suggestions sont traduites dans la langue de la page et respectent les droits d'accès aux éléments, catégories, types et champs. Après une mise à jour, reconstruisez l'index basic pour aligner les suggestions avec les droits actuels.

---

## 5. Comprendre les résultats

- Les résultats sont paginés selon le réglage **Limit** du menu ; le tri est contrôlé par **Results order** (`orderby`, `orderby_2nd`).
- Les extraits et le surlignage des mots recherchés sont calculés par la vue de recherche ; la catégorie et le type de chaque résultat sont affichés.
- La pertinence peut prendre en compte le titre, l'index, la priorité des catégories et des tags.
- Les résultats filtrent les éléments selon le type, la catégorie principale et les droits d'accès. Si `show_noauth` est activé, les éléments non autorisés peuvent être signalés plutôt que supprimés.

### Multilingue

- Le filtre de langue limite les résultats aux langues actives (`*` inclus).
- Le thaï, le chinois, le japonais et les textes contenant des caractères Han/Hiragana/Katakana utilisent une recherche `LIKE` adaptée, y compris en mode **All words**.
- Les langues sans séparateur de mots sont prises en charge sur un site dans une autre langue.

---

## À savoir

- Sans plugin de recherche activé, la vue ne renvoie aucun résultat FLEXIcontent.
- Ouvrir l'endpoint de suggestions directement dans le navigateur renvoie une erreur `Access Denied: Direct browser requests to this endpoint are strictly forbidden.` : seules les requêtes AJAX du site sont acceptées.
- Les filtres par type et les champs de recherche sont masqués si l'utilisateur n'a pas le droit de les voir.
- Ne confondez pas cette recherche avec **Joomla Smart Search / Finder** (`plugins/finder/flexicontent`), qui utilise son propre index.
- Après 5.5, les limites de types sont conservées entre les soumissions et le module de filtre/module de recherche fonctionnent sans jQuery ; les mises en page personnalisées doivent utiliser du JavaScript natif.

---

## Voir aussi

- [Lien de menu Recherche](../menu-links/search.md)
- [Module mod_flexiadvsearch](../modules/mod_flexiadvsearch.md)
- [Plugin Search - FLEXIcontent Advanced Search](../plugins/search-flexiadvsearch.md)
