# Inhaltssicherheitsrichtlinie blockiert nicht

Schweregrad: Warnung.

## Was das bedeutet

`CSP=signaler` steht in `.env`. Die durch die Sicherheitsrichtlinie (`Content-Security-Policy`) verbotenen Inhalte werden in der Konsole des Browsers gemeldet, aber nicht blockiert. Standardmäßig werden sie blockiert.

## Wie man es behebt

Entfernen Sie `CSP=signaler` aus `.env`. Übernehmen Sie das mit `docker compose up -d`. Funktioniert eine Seite nicht mehr, sobald die Richtlinie blockiert, melden Sie das als Fehler.
