# Mot de passe de la base trop court

Gravité : avertissement.

## Ce que cela signifie

Le mot de passe de PostgreSQL compte moins de 16 caractères.

## Comment corriger

1. Changez-le dans la base : `docker compose exec base psql -U lmp -d lmp`, puis `\password lmp`, puis `\q`.
2. Reportez la même valeur dans `BASE_MDP` du fichier `.env`.
3. `docker compose up -d`
