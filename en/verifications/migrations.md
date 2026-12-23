# Database not up to date

Severity: error.

## What this means

Some database migrations have not been applied.

## How to fix it

They are applied at start-up: restart the application with `docker compose restart app`. Failing that, run `docker compose exec app python manage.py migrate` and look at `docker compose logs app`.
