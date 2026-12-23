# HTTPS not recognised

Severity: error.

## What this means

`URL_PUBLIQUE` is https, but the request reaches the application as http.

## How to fix it

The proxy must pass on the `X-Forwarded-Proto` header (see [HTTPS proxy](../installation/proxy-https.md)). Also check that you are not accessing the application's port directly.
