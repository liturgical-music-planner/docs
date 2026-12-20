# HSTS éteint

Gravité : information.

## Ce que cela signifie

HSTS demande aux navigateurs de n'utiliser que le HTTPS. L'application ne l'envoie pas. Si votre proxy s'en charge déjà, ce message peut être ignoré.

## Comment corriger

Une fois le HTTPS stable, ajoutez par exemple `HSTS=3600` dans `.env`, puis augmentez la durée. On ne peut pas l'annuler chez les navigateurs qui l'ont déjà reçu. Appliquez avec `docker compose up -d`.
