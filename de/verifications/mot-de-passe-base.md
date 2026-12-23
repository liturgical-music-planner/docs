# Passwort der Datenbank zu kurz

Schweregrad: Warnung.

## Was das bedeutet

Das Passwort von PostgreSQL hat weniger als 16 Zeichen.

## Wie man es behebt

1. Ändern Sie es in der Datenbank: `docker compose exec base psql -U lmp -d lmp`, dann `\password lmp`, dann `\q`.
2. Tragen Sie denselben Wert in `BASE_MDP` der Datei `.env` ein.
3. `docker compose up -d`
