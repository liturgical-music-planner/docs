# Debug mode turned on

Severity: error.

## What this means

The `DEBUG` variable is `1`: error pages show the code and settings.

## How to fix it

The supplied `compose.yaml` does not pass this variable: it has been added to it. Remove the `DEBUG` line from `compose.yaml` (and from `.env` if it is there). Apply with `docker compose up -d`.
