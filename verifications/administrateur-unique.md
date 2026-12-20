# Un seul administrateur

Gravité : information.

## Ce que cela signifie

Il n'y a qu'un seul compte administrateur actif. S'il perd son accès, une intervention sur le serveur sera nécessaire.

## Comment corriger

Nommez un second administrateur (dans « Utilisateurs », page Droits de la personne, case « Administrateur : tous les droits »), ou sur le serveur : `docker compose exec app python manage.py creer_responsable autre@email`.
