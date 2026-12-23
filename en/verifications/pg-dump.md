# pg_dump missing or too old

Severity: error.

## What this means

`pg_dump` is missing or older than the PostgreSQL server. No backup is possible.

## How to fix it

Keep the `base` service at the PostgreSQL version specified by the published `compose.yaml`. With the published image: `docker compose pull` then `docker compose up -d`. For an image you built yourself: rebuild it with a PostgreSQL client at least as recent.
