# Adresse publique restée locale

Gravité : avertissement.

## Ce que cela signifie

`URL_PUBLIQUE` désigne `localhost` : les liens des e-mails et les QR codes ne marchent pas ailleurs que sur le serveur. Normal pour un essai sur votre poste.

## Comment corriger

Mettez l'adresse du site dans `URL_PUBLIQUE` (`.env`). Appliquez avec `docker compose up -d`.
