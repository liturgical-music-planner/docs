# Base de données pas à jour

Gravité : erreur.

## Ce que cela signifie

Des migrations de la base ne sont pas appliquées.

## Comment corriger

Elles sont appliquées au démarrage : redémarrez l'application avec `docker compose restart app`. À défaut, exécutez `docker compose exec app python manage.py migrate` et consultez `docker compose logs app`.
