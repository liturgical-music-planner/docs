# Backup folder not writable

Severity: error.

## What this means

The application cannot write to `/sauvegardes`: the "Server folder" location does not work.

## How to fix it

Check that the volume is properly mounted and belongs to the container's `app` user: `docker compose exec -u root app chown -R app /sauvegardes`.
