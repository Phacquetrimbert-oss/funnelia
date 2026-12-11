#!/bin/sh
# Génère plateau/novateur-plateau.pdf à partir de plateau/kit.html avec Chrome (sans affichage).
# Usage : sh outils/imprimer-plateau.sh   (depuis la racine du dépôt, macOS ou Linux)
set -e
cd "$(dirname "$0")/.."
CHROME="${CHROME:-/Applications/Google Chrome.app/Contents/MacOS/Google Chrome}"
[ -x "$CHROME" ] || CHROME="$(command -v google-chrome || command -v chromium)"
PROFIL="$(mktemp -d)"
"$CHROME" --headless=new --user-data-dir="$PROFIL" --no-pdf-header-footer \
  --virtual-time-budget=5000 --print-to-pdf="$PWD/plateau/novateur-plateau.pdf" \
  "file://$PWD/plateau/kit.html" 2>/dev/null
rm -rf "$PROFIL"
echo "PDF : plateau/novateur-plateau.pdf"
