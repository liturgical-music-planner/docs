# Site served without encryption (http)

Severity: error.

## What this means

`URL_PUBLIQUE` begins with `http://`: passwords and data travel unencrypted.

## How to fix it

Set up HTTPS (see [HTTPS proxy](../installation/proxy-https.md)), then put an `https://` address in `URL_PUBLIQUE`. Apply with `docker compose up -d`.
