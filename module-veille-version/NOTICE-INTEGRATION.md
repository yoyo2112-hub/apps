# Module de veille de version — notice d'intégration

Ce module fait deux choses, et rien d'autre : il vérifie **au plus une fois par jour** si une version plus récente de
l'application est publiée dans le catalogue MarStore, et si oui il affiche **une notification** qui nomme l'application,
la version disponible et la version installée. Rien ne se télécharge ni ne s'installe tout seul : la notification ouvre la
page de téléchargement, l'utilisateur décide.

Il a été intégré à plusieurs applications du store, dont Opération Atlas 1.0.3+ et MarStore 1.29+. C'est la version de MarStore 1.31 qui est
fournie ici, avec l'icône de notification utilisée par Opération Atlas.

## Ce que contient l'archive

```
src/ma/youssef/maj/UpdateCheck.java     le module (une seule classe, aucun autre fichier à créer)
res/drawable/ic_maj.xml                 l'icône de la notification (flèche vers le bas)
manifest-extrait.xml                    les deux permissions à ajouter au manifeste
verifier-module.sh                      vérifie après compilation que le module est bien dans l'APK
```

## Intégration, en quatre étapes

### 1. Copier la classe

Copier `src/ma/youssef/maj/UpdateCheck.java` dans le projet, **sans changer son paquet** : `ma.youssef.maj`.
Elle n'a besoin d'aucune bibliothèque externe : uniquement Android et `org.json`, présent d'origine.

### 2. Copier l'icône

Copier `res/drawable/ic_maj.xml`. Si le nom `ic_maj` gêne, le module accepte n'importe quel autre nom : il cherche la
ressource `ic_maj` et, si elle n'existe pas, retombe sur une icône système. Mais une icône dédiée vaut mieux.

### 3. Ajouter les permissions au manifeste

```xml
<uses-permission android:name="android.permission.INTERNET" />
<uses-permission android:name="android.permission.POST_NOTIFICATIONS" />
```

- `INTERNET` : uniquement pour lire `apps.json` une fois par jour. L'application doit continuer à fonctionner
  entièrement hors ligne ; c'est le cas de toutes les applications du store aujourd'hui.
- `POST_NOTIFICATIONS` : nécessaire à partir d'Android 13. En dessous, elle est ignorée.

Aucun service, aucun récepteur, aucune tâche de fond à déclarer : le module ne tourne que lorsque l'application est
ouverte, dans un fil de fond de priorité basse, et se contente de mémoriser la date du dernier contrôle.

### 4. Appeler le module au démarrage

Dans l'activité principale, au début de `onCreate` :

```java
ma.youssef.maj.UpdateCheck.onLaunch(this);
```

C'est tout. `onLaunch(Activity)` demande aussi la permission des notifications sur Android 13+ (une seule fois, la
réponse est mémorisée) puis lance le contrôle. Si l'application n'a pas d'`Activity` sous la main, il existe
`onLaunch(Context)`, qui ne demande pas la permission mais fait le contrôle.

Variante utilisée par certaines applications : la notification part quand l'utilisateur **quitte** l'application, pour ne pas tomber au
milieu d'une lecture. Cela se fait avec un appel supplémentaire dans `onStop()` ou `onPause()`, avec la variante du
module qui expose `onDepart(Activity)`. Demandez-la si vous la voulez, elle n'est pas dans cette archive.

## Ce que l'application doit avoir dans le catalogue

Le module cherche dans `https://yoyo2112-hub.github.io/apps/apps.json` l'entrée dont le champ `paquet` est **exactement**
le nom de paquet de l'application, et compare son `version_code` au versionCode réellement installé
(`getPackageInfo(paquet).getLongVersionCode()`).

Conséquences pratiques, à vérifier avant de livrer :

1. L'application doit avoir une entrée dans `apps.json` avec le bon `paquet` et un `version_code` à jour.
2. Le `versionCode` du manifeste doit être strictement croissant d'une version à l'autre, sinon la comparaison ne
   déclenchera jamais rien.
3. Si l'entrée est absente ou si le `paquet` ne correspond pas, le module ne fait rien du tout, sans erreur visible.

## Vérification après compilation

```
./verifier-module.sh mon-appli.apk
```

Le script contrôle, dans l'APK compilé et pas dans les sources : la présence de la classe dans le `classes.dex`, les deux
permissions dans le manifeste, l'icône de notification, puis, si le catalogue est joignable, que l'entrée du catalogue
existe bien pour ce paquet et que son `version_code` est supérieur à celui de l'APK (c'est ce qui déclenchera la
notification chez l'utilisateur).

Il affiche OK ou ECHEC ligne par ligne et sort en code 1 au premier problème.

## Ce que le module ne fait pas

- Il n'installe rien, ne télécharge rien, n'ouvre rien sans un appui de l'utilisateur.
- Il ne tourne pas en arrière-plan quand l'application est fermée : pas de service, pas de réveil programmé.
- Il n'envoie aucune donnée : la requête est une simple lecture de `apps.json`, sans identifiant ni paramètre.
- Il ne prévient qu'une fois par version : une notification déjà affichée pour un `versionCode` n'est pas répétée.

## Limite connue

La notification ne peut pas remplacer la confirmation d'installation d'Android : après le téléchargement, le système
demande toujours l'accord de l'utilisateur. C'est une règle d'Android, aucune application ne peut la contourner.
