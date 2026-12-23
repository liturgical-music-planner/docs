# Debug-Modus aktiv

Schweregrad: Fehler.

## Was das bedeutet

Die Variable `DEBUG` hat den Wert `1`: Die Fehlerseiten zeigen den Code und die Einstellungen.

## Wie man es behebt

Die mitgelieferte `compose.yaml` gibt diese Variable nicht weiter: Sie wurde dort ergänzt. Entfernen Sie die Zeile `DEBUG` aus `compose.yaml` (und aus `.env`, falls sie dort steht). Übernehmen Sie das mit `docker compose up -d`.
