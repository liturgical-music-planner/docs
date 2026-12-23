# Ordner der Sicherungen nicht beschreibbar

Schweregrad: Fehler.

## Was das bedeutet

Die Anwendung kann nicht in `/sauvegardes` schreiben: Der Speicherort „Ordner des Servers“ funktioniert nicht.

## Wie man es behebt

Prüfen Sie, dass das Volume richtig eingebunden ist und dem Benutzer `app` des Containers gehört: `docker compose exec -u root app chown -R app /sauvegardes`.
