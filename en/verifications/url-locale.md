# Public address still local

Severity: warning.

## What this means

`URL_PUBLIQUE` points to `localhost`: the links in e-mails and the QR codes do not work anywhere but on the server. This is normal for a trial on your own computer.

## How to fix it

Put the site's address in `URL_PUBLIQUE` (`.env`). Apply with `docker compose up -d`.
