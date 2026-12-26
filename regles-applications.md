# Règles de publication

Décidées avec Youssef. Elles s'appliquent à toute application publiée sur le store.

## 1. Le contact, en haut de chaque application

Toute application publiée sur le store porte, **en haut de son écran d'accueil**, la phrase de contact et l'adresse, dans les trois langues :

- phrase : « Pour signaler un bug ou demander une application, écrivez-moi. » / « للإبلاغ عن خطأ أو طلب تطبيق، راسلني. » / « To report a bug or ask for an app, write to me. »
- adresse : marstore.marjaninfo@gmail.com, cliquable en `mailto:`
- place : en haut, visible dès l'ouverture, dans le défilement, jamais en pied de page fixe.
  - si l'écran d'accueil a des onglets : la ligne passe AU-DESSUS des onglets, sous le titre
  - s'il n'y a pas d'onglets : la ligne passe en tête du contenu, sous le titre
  (précisé le 18 décembre : une application l'a au-dessus des onglets, Centre de cours en tête du contenu ; ne pas recompiler pour uniformiser)
- en arabe : sens de lecture inversé (RTL), adresse alignée à droite, lien toujours cliquable
- discrète mais lisible : petite taille, couleur douce, pas une bannière

Les applications suivantes la reçoivent d'office, sans redemander.

## 2. Le site

Le bloc contact est dans l'en-tête du site, sous le titre et avant la barre de recherche, dans les trois langues. Il reste aussi dans chaque fiche.

## 3. À chaque nouvelle version

- même certificat de signature que la version précédente
- versionCode qui monte toujours, versionName cohérent
- aucune autre modification que celle demandée
- le `version_code` du catalogue est mis à jour à chaque publication : sans lui, la notification de mise à jour
  ne part jamais (le module de veille compare le `version_code` du catalogue au versionCode installé)
- une capture d'écran avant de livrer
- l'APK vérifié après publication : retéléchargement, taille et empreinte SHA-256 comparées au fichier construit

## 4. Où vit le module de veille

Le module de mise à jour (paquet `ma.youssef.maj`, qui prévient l'utilisateur quand le `version_code` du catalogue dépasse celui installé) est déposé dans ce dépôt, dossier `module-veille-version/` : la notice d'intégration, le script de vérification et le zip du code source. Une application qui doit le recevoir le prend là, sans dépendre de personne.

