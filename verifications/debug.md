# Mode de débogage actif

Gravité : erreur.

## Ce que cela signifie

La variable `DEBUG` vaut `1` : les pages d'erreur montrent le code et les réglages.

## Comment corriger

Le `compose.yaml` fourni ne transmet pas cette variable : elle y a été ajoutée. Retirez la ligne `DEBUG` de `compose.yaml` (et de `.env` si elle s'y trouve). Appliquez avec `docker compose up -d`.
