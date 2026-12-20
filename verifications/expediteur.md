# Adresse d'expéditeur non réglée

Gravité : avertissement.

## Ce que cela signifie

Les e-mails partent de `webmaster@localhost` et risquent d'être refusés.

## Comment corriger

Renseignez `SMTP_EXPEDITEUR` dans `.env`. Appliquez avec `docker compose up -d`.
