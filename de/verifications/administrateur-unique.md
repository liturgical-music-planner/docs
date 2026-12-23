# Nur ein Administrator

Schweregrad: Information.

## Was das bedeutet

Es gibt nur ein aktives Administratorkonto. Verliert es den Zugang, ist ein Eingriff auf dem Server nötig.

## Wie man es behebt

Ernennen Sie einen zweiten Administrator (unter „Benutzer“, Seite Rechte der Person, Kästchen „Administrator: alle Rechte“), oder auf dem Server: `docker compose exec app python manage.py create_admin autre@email`.
