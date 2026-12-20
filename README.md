# Documentation de LMP

Sources de la documentation de [LMP](https://github.com/liturgical-music-planner/lmp) (*Liturgical Music Planner*), application web libre pour organiser la musique liturgique. Elle couvre l'installation, l'administration et l'utilisation.

Documentation : https://docs.liturgicalmusicplanner.org. Site : https://www.liturgicalmusicplanner.org ([sources](https://github.com/liturgical-music-planner/website)).

## Construire en local

Docker et un accès à Internet sont nécessaires.

```sh
./construire.sh
```

Le résultat est dans `_build/index.html`.

La documentation est construite avec [Sphinx](https://www.sphinx-doc.org), le thème Read the Docs et des pages en Markdown ([MyST](https://myst-parser.readthedocs.io)). Un avertissement, par exemple un lien interne cassé, fait échouer la construction.

## Organisation

| Chemin | Contenu |
| --- | --- |
| `index.md` | Page d'accueil et sommaire |
| `installation/` | Prérequis, Docker Compose, proxy HTTPS, sauvegardes, mise à jour |
| `administration/` | Réglages, rôles et droits, double authentification, journal |
| `verifications/` | Une page par avertissement affiché par l'application |
| `utilisation/` | Guide des utilisateurs |
| `contribuer.md`, `nouveautes.md` | Pages du projet |
| `conf.py`, `requirements.txt` | Configuration de Sphinx et versions des outils |

## Contribuer

- Modifiez les pages `.md`, puis lancez `./construire.sh` avant de proposer une *pull request*.
- Ajoutez toute nouvelle page au sommaire (`toctree`) de l'`index.md` de son dossier.
- Ne renommez pas les fichiers de `verifications/` sans adapter l'application, qui pointe vers ces pages.
- N'utilisez aucune donnée réelle dans les exemples (noms, adresses, mots de passe).

Pour l'application, voir son [guide de contribution](https://github.com/liturgical-music-planner/lmp/blob/main/CONTRIBUTING.md). Pour signaler une faille de sécurité, suivez [SECURITY.md](https://github.com/liturgical-music-planner/lmp/blob/main/SECURITY.md).

## Licence

[GNU AGPL, version 3](LICENSE).
