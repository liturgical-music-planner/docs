# Aucun serveur d'e-mails

Gravité : avertissement.

## Ce que cela signifie

`SMTP_HOTE` est vide : ni liens d'accès par e-mail, ni mot de passe oublié, ni avis.

## Comment corriger

Renseignez `SMTP_HOTE` et les autres réglages SMTP dans `.env` (voir [Configuration](../installation/configuration.md)). Appliquez avec `docker compose up -d`. Essayez avec « Tester les envois ».
