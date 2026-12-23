# Datenbank nicht auf dem aktuellen Stand

Schweregrad: Fehler.

## Was das bedeutet

Migrationen der Datenbank wurden nicht angewendet.

## Wie man es behebt

Sie werden beim Start angewendet: Starten Sie die Anwendung mit `docker compose restart app` neu. Falls das nicht hilft, führen Sie `docker compose exec app python manage.py migrate` aus und sehen Sie in `docker compose logs app` nach.
