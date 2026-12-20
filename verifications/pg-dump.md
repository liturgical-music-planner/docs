# pg_dump absent ou trop ancien

Gravité : erreur.

## Ce que cela signifie

`pg_dump` est absent ou plus ancien que le serveur PostgreSQL. Aucune sauvegarde n'est possible.

## Comment corriger

Gardez le service `base` à la version de PostgreSQL prévue par le `compose.yaml` publié. Avec l'image publiée : `docker compose pull` puis `docker compose up -d`. Image construite par vous : reconstruisez-la avec un client PostgreSQL au moins aussi récent.
