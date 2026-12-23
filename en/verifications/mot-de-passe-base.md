# Database password too short

Severity: warning.

## What this means

The PostgreSQL password has fewer than 16 characters.

## How to fix it

1. Change it in the database: `docker compose exec base psql -U lmp -d lmp`, then `\password lmp`, then `\q`.
2. Put the same value in `BASE_MDP` in the `.env` file.
3. `docker compose up -d`
