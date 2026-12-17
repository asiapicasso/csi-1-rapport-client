# CSI - raport

**CONFIDENTIEL**

[![build LaTeX](https://github.com/g-roch/csi-rapport/actions/workflows/push.yml/badge.svg)](https://github.com/g-roch/csi-rapport/releases)

## Structure

- `main.tex` contient la structure du document.
- `00-….tex` à `99-….tex` contient le contenu des chapitres, le numéro du fichier n'est utile que pour les garders dans l'ordre.
- `images/*` contient tout les graphiques et images inclue dans le rapport
- `bibliographie.bib` la biblio (si on en as besoin)
- `acronymes.tex` la biblio (si on en as besoin)
- `Makefile` utile pour compiler si on a toutes les dépendences en local (texlive, latexmk, make)
- `manifest.scm` liste de dépendences pour Guix (une distribution Linux)

## LaTeX

### Acronymes

- La liste des acronymes se trouve dans acronymes, ajoutez ceux que vous utilisé.
- Pour utiliser un acronyme le plus simple est `\gls{acronyme}`. Lors de la première utilisation, il affiche la description, et lors des suivantes il affiche uniquement l'acronyme.
