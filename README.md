# Documentation de LMP

Sources de la documentation de [LMP](https://github.com/liturgical-music-planner/lmp) (*Liturgical Music Planner*), application web libre pour organiser la musique liturgique. Elle couvre l'installation, l'administration et l'utilisation.

Documentation : https://docs.liturgicalmusicplanner.org. Site : https://www.liturgicalmusicplanner.org ([sources](https://github.com/liturgical-music-planner/website)).

## Versions

Chaque version de l'application a sa branche de documentation (`0.1`, `0.2`…), qui contient les pages. La branche `main` contient les outils communs : `conf.py`, `langues.json`, `_templates/`, `construire.sh` et `versions.json` (liste des versions, leur état, et celle qui est recommandée). Retirer une version revient à l'ôter de cette liste.

## Construire en local

Docker, Git, Python 3 et un accès à Internet sont nécessaires.

```sh
./construire.sh
```

Chaque version de `versions.json` est construite à partir de ce qui est commité dans sa branche, dans `_build/<version>/`. `_build/actuelle/` est la copie de la version recommandée, et `_build/index.html` y renvoie.

Les traductions (`it/`, `es/`, `en/`, `de/`, `nl/`, mêmes noms de fichiers qu'en français) sont construites à part, dans `_build/<version>/<langue>/`. Une version sans ces dossiers reste en français seul.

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
| `conf.py`, `_templates/`, `versions.json`, `langues.json`, `requirements.txt` | Configuration commune (branche `main`) |

## Contribuer

- Modifiez les pages `.md` dans la branche de la version concernée, commitez, puis lancez `./construire.sh` depuis `main` avant de proposer une *pull request*.
- Ajoutez toute nouvelle page au sommaire (`toctree`) de l'`index.md` de son dossier.
- Ne renommez pas les fichiers de `verifications/` sans adapter l'application, qui pointe vers ces pages.
- N'utilisez aucune donnée réelle dans les exemples (noms, adresses, mots de passe).

Pour l'application, voir son [guide de contribution](https://github.com/liturgical-music-planner/lmp/blob/main/CONTRIBUTING.md). Pour signaler une faille de sécurité, suivez [SECURITY.md](https://github.com/liturgical-music-planner/lmp/blob/main/SECURITY.md).

## Licence

[GNU AGPL, version 3](LICENSE).
