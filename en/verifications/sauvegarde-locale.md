# Backups on the server itself

Severity: information.

## What this means

The backups stay in a folder on the server: they do not protect against a failure of that server.

## How to fix it

Add a location on another server in Settings › Backups, or regularly copy the folder elsewhere: `docker compose cp app:/sauvegardes ./copie`. In the second case, the message remains displayed.
