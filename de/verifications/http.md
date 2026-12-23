# Seite ohne Verschlüsselung (http)

Schweregrad: Fehler.

## Was das bedeutet

`URL_PUBLIQUE` beginnt mit `http://`: Passwörter und Daten werden im Klartext übertragen.

## Wie man es behebt

Richten Sie HTTPS ein (siehe [HTTPS-Proxy](../installation/proxy-https.md)), dann eine Adresse mit `https://` in `URL_PUBLIQUE`. Übernehmen Sie das mit `docker compose up -d`.
