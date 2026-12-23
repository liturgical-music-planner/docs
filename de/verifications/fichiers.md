# Ordner der Dateien nicht beschreibbar

Schweregrad: Fehler.

## Was das bedeutet

Die Anwendung kann nicht in `/fichiers` schreiben: Kein Hochladen von Dateien funktioniert.

## Wie man es behebt

Prüfen Sie, dass das Volume richtig eingebunden ist und dem Benutzer `app` des Containers gehört: `docker compose exec -u root app chown -R app /fichiers`.
