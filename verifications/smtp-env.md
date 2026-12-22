# Mot de passe d'e-mails encore dans le fichier .env

Gravité : avertissement.

## Ce que cela signifie

La variable `SMTP_MDP` est toujours remplie alors que le serveur d'e-mails est enregistré dans l'application. Les variables `SMTP_*` ont été reprises une seule fois, puis ignorées : le mot de passe reste en clair pour rien.

## Comment corriger

Vérifiez les valeurs dans Réglages › Serveur d'e-mails, retirez les lignes `SMTP_*` du fichier `.env`, puis lancez `docker compose up -d` pour redémarrer l'application.
