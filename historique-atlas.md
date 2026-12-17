# Opération Atlas — historique des versions

Fichier de travail, tenu par l'agent du store. Il ne fait pas partie de la page publique du catalogue.
La fiche publique ne garde que les nouveautés de la version en cours.

## 1.0.3 — 17 décembre 2026
- Veille de version : à l'ouverture, l'application vérifie au maximum une fois par jour, dans le catalogue (https://yoyo2112-hub.github.io/apps/apps.json), s'il existe une version plus récente, et poste une notification. Rien ne s'installe sans l'accord de l'utilisateur.
- Deux autorisations déclarées en plus : INTERNET (pour cette vérification) et POST_NOTIFICATIONS (pour la notification).
- Jeu inchangé : les trois fichiers d'assets (app.js, index.html, style.css) sont identiques à la 1.0.2, empreinte pour empreinte ; le seul fichier nouveau est res/drawable/ic_maj.xml.
- 1 112 522 octets, versionCode 14, sha256 6e1b74117ceec5b96ed55bc3723746eef3cda6f6b587bab722e388a6f6b189f7.

## 1.0.2 — 17 décembre 2026
- Écran « Aide & commandes », ouvert depuis le menu : objectif du jeu, origine des crédits, recrutement, sélection des soldats, sens des compteurs EFFECTIF et COMMAND., gestes de caméra.
- 1 104 261 octets, versionCode 13, sha256 a70f81a7bdae750d39db6eda6efd9e24dfe5c0a331afab299af170b489524f9f.

## 1.0.1 — 17 décembre 2026
- Réglage qualité Bas / Auto / Élevé : il règle le nombre de soldats animés (4 jusqu'à 38 m, 12 jusqu'à 62 m, 20 jusqu'à 90 m) au lieu d'une valeur fixe.
- Mort au sol vérifiée à l'image.
- 1 104 261 octets, versionCode 12, sha256 3c1824cf5689510a4ceaf56adafe51917630d3b105d9aa7d1187e41f076dd1b2.

## 1.0 — 17 décembre 2026 (retirée avant publication, remplacée par la 1.0.1)
- Personnages 3D animés à la place des silhouettes en blocs, dans les deux camps (repos, marche, tir, mort).
- Joueur en vert olive, ennemi en brun sable.
- Modèle Quaternius, Universal Animation Library, CC0 (domaine public).
- 1 104 261 octets, versionCode 11, sha256 24caded6ae8d4f11531662a5a7443d42295d3d5762254fd9d9891b5461ff28b4.

## 0.9.1 — 17 décembre 2026
- Correction de l'affichage des panneaux sur téléphone : les boutons du bas du menu sortaient de l'écran.
- Marges des zones sûres respectées, défilement quand le contenu dépasse.
- 326 021 octets, versionCode 10, sha256 8296e37b65bcf28023b1e75d55ff5f517a4a6611cb70bb692f469b640d9756b6.

## 0.9 — 17 décembre 2026
- Profil persistant séparé de la partie : crédits, victoires, meilleur temps, meilleures vagues.
- Boutique : trois déblocages permanents (tourelle de départ, forage profond, blindés renforcés).
- Codes prépayés utilisables hors ligne, vérifiés par signature cryptographique.
- Sol et marche des unités refaits.
- 326 021 octets, versionCode 9, sha256 49f8eae2fe3972a77b5ab1c9fd798f312231c328887a7f4b42eda8071944bde0.

## 0.8 — 17 décembre 2026
- Passe graphique : sol multi-matières, eau animée avec reflets, ciel et soleil, ombres douces.
- Bâtiments détaillés selon leur type : parabole, cheminées, cuves, drapeau, radar.
- Réglage Bas dans le menu.
- Nouvelle icône (1024x1024).
- 321 925 octets, versionCode 8, sha256 69784fb494a01e6092a163b945dc588b28183e54e7ce87b203466281b42d7d17.

## 0.7 — 17 décembre 2026
- Première publication : jeu de stratégie militaire 3D en temps réel, hors ligne, sans permission ni compte.
- Base sur terrain en relief, quatre ressources, fusiliers et blindés, vagues ennemies.
- Défaite si le QG tombe, victoire après huit vagues repoussées.
- 374 752 octets, versionCode 7, sha256 ed5f13fb8980520cb62f8af3d6ae3e1762e1e1c97f29578a2c345bbf8bd3ac05.
