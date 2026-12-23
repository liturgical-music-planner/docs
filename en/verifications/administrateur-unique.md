# Only one administrator

Severity: information.

## What this means

There is only one active administrator account. If that person loses access, work on the server will be needed.

## How to fix it

Appoint a second administrator (in "Users", the person's Permissions page, box "Administrator: all permissions"), or on the server: `docker compose exec app python manage.py create_admin autre@email`.
