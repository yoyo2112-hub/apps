# Marjani AppStore — catalogue

Ce dépôt contient deux choses :

- `apps.json` : l'index des applications. C'est la seule liste à modifier quand une application est ajoutée ou mise à jour.
- `index.html` : la page du catalogue, qui lit `apps.json` et affiche une carte par application.

La page publiée : https://yoyo2112-hub.github.io/apps/

Rien d'autre n'est nécessaire : pas de serveur, pas de base de données, pas de carte bancaire. GitHub Pages sert les fichiers tels quels, et les APK restent dans les releases GitHub.

## Ajouter une application

### Méthode simple, sans rien installer

1. Ouvrir `ajouter.html` (sur la page publiée : `https://yoyo2112-hub.github.io/apps/ajouter.html`, ou en double-cliquant le fichier sur le PC).
2. Choisir l'APK : la page calcule elle-même le poids et l'empreinte SHA-256. Rien n'est envoyé sur Internet.
3. Remplir le nom, la version, la catégorie, la description courte, le lien de téléchargement de l'APK, la date.
4. Appuyer sur « Générer la fiche JSON », puis « Copier ».
5. Dans GitHub, ouvrir `apps.json`, cliquer sur le crayon, coller la fiche juste après `"applications": [`, avec une virgule après l'accolade fermante, puis « Commit changes ».
6. Si l'icône n'existe pas encore, la mettre à la racine du dépôt, sous le nom `icone-nom-de-l-appli.png`.

La page du catalogue se met à jour à la publication suivante de GitHub Pages (une minute environ).

### À la main

`apps.json` est du JSON lisible. Une application est un objet dans le tableau `applications` :

```json
{
  "id": "telechargeur",
  "nom": "Téléchargeur universel",
  "version": "1.6",
  "version_code": 7,
  "paquet": "com.yoyo2112.telechargeur",
  "categorie": "Utilitaires",
  "description_courte": "Une phrase, affichée sur la carte.",
  "description_longue": "Le texte de la fiche complète.",
  "icone": "icone-telechargeur.png",
  "couleur": "#1f6f8b",
  "captures": ["captures/telechargeur-1.png"],
  "apk": "https://github.com/yoyo2112-hub/telechargeur/releases/download/v1.6/telechargeur.apk",
  "mode_telechargement": "direct",
  "taille_octets": 58807623,
  "sha256": "d6ccb442c610e92d1dd7d70d0f71c79309c633bb6f107d00ea2bd0d3e9a99cd1",
  "date": "2026-12-14",
  "android_min": "7.0",
  "android_min_api": 24
}
```

### Champs

| Champ | Obligatoire | Rôle |
| --- | --- | --- |
| `id` | oui | Identifiant unique, sans espaces. Il ne change pas d'une version à l'autre. |
| `nom` | oui | Nom affiché. |
| `version` | oui | Version affichée (celle de l'APK). |
| `version_code` | non | Numéro de version interne Android. Sert au client pour repérer une mise à jour. |
| `paquet` | non | Nom de paquet Android (`applicationId`). Sert au client pour savoir si l'appli est déjà installée. |
| `categorie` | non | Utilisée par les filtres de la page. |
| `description_courte` | oui | Une phrase, affichée sur la carte. |
| `description_longue` | non | Texte de la fiche complète. |
|  `icone` | non | Chemin dans le dépôt (`icone-…`) ou adresse complète. |
| `captures` | non | Liste d'images de captures d'écran. Vide accepté. |
| `apk` | oui | Adresse de téléchargement de l'APK. |
| `mode_telechargement` | non | `direct` pour un fichier servi tel quel, `navigateur` quand le lien mène à une page (gofile, Drive…) : le client ouvre alors le navigateur. |
| `taille_octets` | recommandé | Poids exact du fichier. |
| `taille_texte` | non | Poids à afficher quand il n'est pas connu exactement (`30,7 Mo`). |
| `sha256` | recommandé | Empreinte du fichier, en minuscules. `null` si elle n'est pas connue : le client le dit et n'essaie pas de vérifier. |
| `date` | oui | Date de publication, `AAAA-MM-JJ`. |
| `android_min` / `android_min_api` | non | Version d'Android minimum. |
| `notes` | non | Remarque affichée en bas de fiche. |

## Héberger les APK

Deux emplacements suffisent, tous les deux gratuits et sans carte :

- GitHub Releases, dans le dépôt de l'application (limite de 25 Mo par fichier sur un compte gratuit) : `https://github.com/<compte>/<dépôt>/releases/download/<étiquette>/<fichier>.apk`.
- Pour les fichiers plus gros, un autre hébergeur, avec `mode_telechargement` à `navigateur`.

## Où publier le catalogue

Le dossier tel quel fonctionne sur GitHub Pages comme sur Cloudflare Pages : la page charge `apps.json` en relatif, donc aucun chemin n'est codé en dur. Il faut simplement garder ensemble `apps.json`, `index.html`, `ajouter.html` et les icônes.

## Vérifier une fiche

Sur un PC avec les outils Android, l'empreinte et le poids se vérifient en une commande :

```
sha256sum mon-appli.apk
```

La valeur doit être identique à celle de `apps.json`. Une différence veut dire que le fichier servi n'est pas celui qui a été décrit.
