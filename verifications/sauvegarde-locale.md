# Sauvegardes sur le serveur lui-même

Gravité : information.

## Ce que cela signifie

La destination est un dossier du serveur : elles ne protègent pas d'une panne de celui-ci.

## Comment corriger

Choisissez un Nextcloud ou WebDAV dans Réglages › Sauvegardes, ou copiez régulièrement le dossier ailleurs : `docker compose cp app:/sauvegardes ./copie`. Dans ce second cas, le message reste affiché.
