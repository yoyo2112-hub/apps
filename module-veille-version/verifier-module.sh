#!/usr/bin/env bash
# verifier-module.sh — verifie qu'un APK contient vraiment le module de veille de version
#
#   ./verifier-module.sh mon-appli.apk [chemin/vers/apps.json]
#
# Controle, dans l'APK compile et pas dans les sources :
#   1. la classe ma.youssef.maj.UpdateCheck dans classes.dex
#   2. les permissions INTERNET et POST_NOTIFICATIONS dans le manifeste
#   3. l'icone de notification res/drawable*/ic_maj
#   4. si le catalogue est fourni ou joignable : l'entree du paquet, et un version_code superieur
#      a celui de l'APK (c'est ce qui declenchera la notification)
#
# Sort en 0 si tout est vert, 1 au premier probleme. Sans dependance autre que unzip, grep et awk.

set -u

APK="${1:-}"
CATALOGUE="${2:-}"
ECHEC=0

ok()   { printf '  OK    %s\n' "$1"; }
ko()   { printf '  ECHEC %s\n' "$1"; ECHEC=1; }
info() { printf '        %s\n' "$1"; }

if [ -z "$APK" ]; then
  echo "usage : $0 mon-appli.apk [apps.json]" >&2
  exit 2
fi
if [ ! -f "$APK" ]; then
  echo "fichier introuvable : $APK" >&2
  exit 2
fi

echo "APK : $APK"
echo

# ---------------------------------------------------------------- 1. la classe
if unzip -p "$APK" classes.dex 2>/dev/null | strings | grep -q 'Lma/youssef/maj/UpdateCheck;'; then
  ok "classe ma.youssef.maj.UpdateCheck presente dans classes.dex"
else
  if unzip -l "$APK" 2>/dev/null | grep -qE 'classes[0-9]*\.dex'; then
    TROUVE=0
    for d in $(unzip -l "$APK" | awk '/classes[0-9]*\.dex$/ {print $4}'); do
      if unzip -p "$APK" "$d" 2>/dev/null | strings | grep -q 'Lma/youssef/maj/UpdateCheck;'; then TROUVE=1; fi
    done
    if [ "$TROUVE" = "1" ]; then
      ok "classe ma.youssef.maj.UpdateCheck presente (dans un dex secondaire)"
    else
      ko "classe ma.youssef.maj.UpdateCheck absente : le module n'a pas ete compile dans l'APK"
    fi
  else
    ko "aucun classes.dex dans l'APK"
  fi
fi

# ------------------------------------------------------------ 2. permissions
PERMS=""
AAPT2="${AAPT2:-$(command -v aapt2 2>/dev/null || true)}"
if [ -n "$AAPT2" ] && [ -x "$AAPT2" ]; then
  PERMS="$("$AAPT2" dump badging "$APK" 2>/dev/null | grep '^uses-permission' || true)"
fi
if [ -z "$PERMS" ]; then
  # repli sans aapt2 : le manifeste binaire contient les noms en UTF-16
  PERMS="$(unzip -p "$APK" AndroidManifest.xml 2>/dev/null | strings -el | grep 'android.permission' || true)"
fi

for p in android.permission.INTERNET android.permission.POST_NOTIFICATIONS; do
  if printf '%s\n' "$PERMS" | grep -q "$p"; then
    ok "permission $p declaree"
  else
    ko "permission $p absente du manifeste"
  fi
done

# ---------------------------------------------------------------- 3. l'icone
if unzip -l "$APK" | awk '{print $4}' | grep -qE '^res/.*ic_maj(\.[a-z]+)?$'; then
  ok "icone de notification ic_maj presente"
else
  info "icone ic_maj absente : le module retombera sur une icone systeme (pas bloquant)"
fi

# ------------------------------------------------------------- 4. catalogue
PKG="$(unzip -p "$APK" AndroidManifest.xml 2>/dev/null | strings -el | grep -oE '^[a-z][a-z0-9_]*(\.[a-z0-9_]+)+$' | head -1)"
VC=""
if [ -n "$AAPT2" ] && [ -x "$AAPT2" ]; then
  VC="$("$AAPT2" dump badging "$APK" 2>/dev/null | sed -n "s/.*versionCode='\([0-9]*\)'.*/\1/p" | head -1)"
  PKG2="$("$AAPT2" dump badging "$APK" 2>/dev/null | sed -n "s/^package: name='\([^']*\)'.*/\1/p" | head -1)"
  [ -n "$PKG2" ] && PKG="$PKG2"
fi
echo
echo "paquet : ${PKG:-inconnu}   versionCode : ${VC:-inconnu}"

if [ -z "$CATALOGUE" ]; then
  CATALOGUE="$(mktemp)"
  if curl -sf -m 20 'https://yoyo2112-hub.github.io/apps/apps.json' -o "$CATALOGUE"; then
    :
  else
    CATALOGUE=""
  fi
fi

if [ -n "$CATALOGUE" ] && [ -f "$CATALOGUE" ] && [ -n "$PKG" ]; then
  LIGNE="$(python3 - "$CATALOGUE" "$PKG" <<'PY'
import json, sys
try:
    d = json.load(open(sys.argv[1], encoding='utf-8'))
except Exception:
    sys.exit(0)
for a in d.get('applications', []):
    if a.get('paquet') == sys.argv[2]:
        print(a.get('version_code', 0), a.get('version', '?'))
        break
PY
)"
  if [ -z "$LIGNE" ]; then
    ko "aucune entree du catalogue ne porte le paquet $PKG : le module ne fera rien"
  else
    CVC="${LIGNE%% *}"
    CVER="${LIGNE##* }"
    ok "entree du catalogue trouvee (version $CVER, version_code $CVC)"
    if [ -n "$VC" ] && [ "$CVC" -gt "$VC" ] 2>/dev/null; then
      ok "version_code du catalogue ($CVC) superieur a celui de l'APK ($VC) : la notification se declenchera"
    elif [ -n "$VC" ]; then
      info "version_code du catalogue ($CVC) non superieur a celui de l'APK ($VC) : normal juste apres la publication, aucune notification"
    fi
  fi
else
  info "catalogue non disponible, controle 4 ignore"
fi

echo
if [ "$ECHEC" = "0" ]; then
  echo "RESULTAT : module present et coherent"
else
  echo "RESULTAT : module incomplet, voir les lignes ECHEC"
fi
exit "$ECHEC"
