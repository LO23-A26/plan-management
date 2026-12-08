# Plan Management

[![Plan de management PDF](https://img.shields.io/badge/Lien-PDF-red?logo=adobeacrobatreader&logoColor=white)](https://lo23-a26.github.io/plan-management/rapport.pdf)

Plan de management du projet LO23 *UTube*, rédigé avec [Typst](https://typst.app).

**Version en ligne : [rapport.pdf](https://lo23-a26.github.io/plan-management/rapport.pdf)**

Le PDF est recompilé et publié automatiquement sur GitHub Pages à chaque push sur `main`.

## Participer en local avec Typst

Le plus simple, c'est d'utiliser l'extension [Tinymist](https://marketplace.visualstudio.com/items?itemName=myriad-dreamin.tinymist) directement dans VSCode.

Sinon si besoin :

1. [Installer Typst](https://github.com/typst/typst#installation) (c'est hyper simple, pas comme Latex)
2. Compiler le rapport :
   ```bash
   typst compile main.typ rapport.pdf
   ```

## Architecture du projet

Tout le contenu du rapport se trouve à la racine du dépôt :

```
├── main.typ              # Point d'entrée : assemble le rapport
├── chapters/             # Un fichier par chapitre
├── bibliography.bib      # Références bibliographiques
├── assets/               # Images et autres assets
└── lib/                  # Style et fonctions utilitaires (voir ci-dessous)
```

Le dossier `lib/` contient tout ce qui relève de la mise en forme et des fonctions réutilisables. En principe, il n'y a pas besoin d'y toucher pour rédiger, mais hésitez pas à jeter un œil si vous êtes curieux.

## Contribuer

- Rédiger dans `chapters/`, une partie par fichier, les ajouter dans le `main.typ`.
- Vérifier que `typst compile main.typ` passe avant de pousser.

## Syntaxes Typst utiles

Une image
```typst
#figure(
  image("../assets/image.png", width: 80%),
  caption: [Ce qu'est cette image],
) <tag> // pour citer l'image dans le texte -->

Voir l'image @tag
```