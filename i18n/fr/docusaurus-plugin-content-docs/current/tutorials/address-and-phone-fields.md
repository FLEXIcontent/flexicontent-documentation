---
sidebar_position: 9
title: Utiliser les champs Adresse et Téléphone
description: Configurer le champ Adresse internationale avec Google Places et le champ Téléphone avec les codes pays.
---

# Utiliser les champs Adresse et Téléphone

**Public** : responsables de contenu, administrateurs.
**Durée** : 10 minutes.
**Nouveau en 5.3** : l'adresse utilise le widget Google Places, et le champ Téléphone liste tous les pays lorsqu'aucune limite n'est configurée.

## 1. Configurer le champ Adresse internationale (`addressint`)

### Clés d'API

Le champ peut utiliser Google Maps ou Nominatim. Dans la configuration du champ :

| Réglage | Usage |
|---|---|
| **Map API for editing** (`mapapi_edit`) | `googlemap` ou `nominatim` |
| **Google Maps JavaScript API key** (`google_maps_js_api_key`) | Formulaire d'édition : activer **Maps JavaScript API** et **Places API (New)** |
| **Nominatim tile/API URL** | Utilisées avec `nominatim` |
| **Map API for display** (`mapapi`) | `googlemap` ou `openstreetmap` |
| **Google Maps Static API key** (`google_maps_static_api_key`) | Affichage de la carte sur le site |

> Deux clés distinctes sont nécessaires : une pour l'édition (Places) et une pour l'affichage (Maps Static).

### Autocomplétion

Les réglages `ac_types_default` et `ac_type_allowed_list` définissent les types d'adresses proposés : `All`, `geocode`, `address`, `establishment`, `(regions)`, `(cities)`. `ac_country_default` et `ac_country_allowed_list` limitent les pays.

En 5.3, le formulaire utilise le widget **Google Places** (`PlaceAutocompleteElement`) : commencez à taper une adresse, sélectionnez une suggestion, puis les champs sont remplis automatiquement (adresse, ville, province, code postal, pays, latitude/longitude, URL). Changer le type d'autocomplétion dans le formulaire recharge les suggestions correspondantes.

Si le pays proposé n'est pas autorisé, un avertissement **COUNTRY_NOT_ALLOWED_WARNING** / **PLEASE_USE_COUNTRIES** s'affiche et la valeur est refusée. Si Google ne trouve pas l'adresse : « Google could not look up this address. Try again or enter the address manually. »

> Google limite la restriction à **15 codes pays** : au-delà, la liste transmise au widget est vidée et la validation est faite côté serveur.

### Carte et marqueur

- **Edit latitude/longitude** (`edit_latlon`) : `No`, `Readonly` ou `Yes`.
- Déplacer un marqueur sur la carte met à jour les coordonnées ; avec la tolérance par défaut de **50 mètres**, l'adresse la plus proche est retrouvée. Au-delà, seules les coordonnées sont conservées avec un avertissement.
- L'affichage public est contrôlé par `show_address`, `addr_display_mode` et `show_map`.

---

## 2. Configurer le champ Téléphone (`phonenumbers`)

1. Dans la configuration du champ :
   - **Use country code** (`use_cc`) : affiche le sélecteur de pays ;
   - **Default country** (`ac_country_default`) et **Allowed countries** (`ac_country_allowed_list`) ;
   - **Phone parts** (`use_phone`) : 1, 2 ou 3 parties (indicatif, zone, numéro) ;
   - **Max length**, **Size**, **Allow letters** ;
   - affichage du libellé, du code pays, du code zone et lien `tel:` (`add_tel_link`).
2. En 5.3, si **aucun pays n'est autorisé**, le champ charge **tous les codes pays** disponibles : le sélecteur n'est plus vide (PR #1340).
3. Si un seul pays est autorisé, le sélecteur est verrouillé (`disabled` + `readonly`) et la valeur est conservée dans un champ caché.

### Normalisation des valeurs

Les séparateurs et le signe `+` sont supprimés à la sauvegarde : `+1 441` devient `1441`, `+886` devient `886`. Le lien `tel:` est construit à partir de la valeur nettoyée.

> La normalisation n'ajoute **pas** de `+` automatiquement. Les entrées invalides (par exemple `javascript:1`, `+1-441`, `++1`) sont vidées lors de la sauvegarde : vérifiez les valeurs importées depuis un CSV.

---

## Voir aussi

- [Champ Adresse internationale](../fields/addressint.md)
- [Champ Numéros de téléphone](../fields/phonenumbers.md)
