# Öffentliche Adresse noch lokal

Schweregrad: Warnung.

## Was das bedeutet

`URL_PUBLIQUE` nennt `localhost`: Die Links in den E-Mails und die QR-Codes funktionieren nur auf dem Server selbst. Bei einem Test auf Ihrem Rechner ist das normal.

## Wie man es behebt

Tragen Sie die Adresse der Seite in `URL_PUBLIQUE` (`.env`) ein. Übernehmen Sie das mit `docker compose up -d`.
