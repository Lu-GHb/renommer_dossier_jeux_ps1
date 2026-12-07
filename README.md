# PS1 Renommer dossiers

[![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg)](LICENSE)
![Platforms](https://img.shields.io/badge/platform-Windows%20%7C%20macOS%20%7C%20Linux-lightgrey)
![Version](https://img.shields.io/badge/version-1.0.0-green)

Renomme chaque dossier de jeu avec le **nom exact du fichier `.cue`** qu'il contient. Complément de [PS1 Fusion bin](https://github.com/Lu-GHb/fusion-bin-ps1-games).

🌐 **Page de téléchargement :** https://lu-ghb.github.io/rename-folders-ps1-games/

## Index

- [Téléchargement](#téléchargement)
- [Fonctionnalités](#fonctionnalités)
- [🪟 Windows](#-windows)
- [🍎 Mac / Linux](#-mac--linux)
- [Exemple](#exemple)
- [Sécurité des données](#sécurité-des-données)
- [Contribuer](#contribuer) · [Licence](#licence)

## Téléchargement

| Système | Téléchargement | Contenu |
|---|---|---|
| 🪟 Windows | [**⬇ PS1_Renommer_dossiers_Windows.zip**](downloads/PS1_Renommer_dossiers_Windows.zip?raw=true) | `.bat` |
| 🍎 Mac / Linux | [**⬇ PS1_Renommer_dossiers_Mac.zip**](downloads/PS1_Renommer_dossiers_Mac.zip?raw=true) | `.command` |

## Fonctionnalités

- Parcourt chaque sous-dossier direct du dossier où le script est placé.
- Renomme le dossier d'après le premier `.cue` trouvé dedans.
- Ignore les dossiers sans `.cue` (`[IGNORE]`) et ceux déjà corrects (`[OK]`).
- N'écrase rien : si un dossier du même nom existe, il signale `[CONFLIT]`.
- Mac : gère les noms qui ne diffèrent que par la casse.

## 🪟 Windows

📁 [`windows/`](windows/) — `PS1_Renommer_dossiers.bat`

Place le fichier dans ton dossier de jeux et double-clique dessus. [Détails](windows/README.md)

## 🍎 Mac / Linux

📁 [`mac/`](mac/) — `PS1_Renommer_dossiers.command`

Place le fichier dans ton dossier de jeux, `chmod +x PS1_Renommer_dossiers.command` (une fois), puis double-clique. [Détails](mac/README.md)

## Exemple

```
Avant                              Après
Jeux/                              Jeux/
├── jeu1/                          ├── Final Fantasy VII (France) (Disc 1)/
│   └── Final Fantasy VII (...).cue│   └── Final Fantasy VII (...).cue
└── nouveau dossier/               └── Crash Bandicoot (Europe)/
    └── Crash Bandicoot (...).cue      └── Crash Bandicoot (...).cue
```

## Sécurité des données

Seuls les **noms de dossiers** changent, jamais leur contenu. Fais tout de même une copie de sauvegarde avant le premier lancement.

## Contribuer

Voir [CONTRIBUTING.md](CONTRIBUTING.md).

## Licence

[MIT](LICENSE) — fourni « tel quel », sans garantie.
