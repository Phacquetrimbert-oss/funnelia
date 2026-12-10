#!/bin/sh
# Rassemble dans _site/ les fichiers publiés (jeu et kit du jeu de plateau).
# Utilisé par GitHub Pages (.github/workflows/pages.yml) et par Vercel (vercel.json).
# Les modèles .glb (sources et versions allégées) restent dans le dépôt.
set -e
cd "$(dirname "$0")/.."
rm -rf _site
mkdir -p _site/assets/personnages _site/plateau
cp index.html style.css script.js LICENSE LICENSE-CONTENUS CREDITS.md REGLES-DU-JEU.md _site/
cp -R textes vendor fonts _site/
cp assets/personnages/*.js _site/assets/personnages/
cp plateau/kit.html plateau/funnelia-plateau.pdf _site/plateau/
for f in $(grep -oE '(src|href)="[^":]+"' index.html | cut -d'"' -f2); do
  test -f "_site/$f" || { echo "Fichier manquant dans _site : $f"; exit 1; }
done
echo "Site prêt dans _site/"
