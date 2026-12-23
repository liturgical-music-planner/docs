# Inconsistent number of proxies

Severity: warning.

## What this means

`PROXYS_DE_CONFIANCE` does not match the proxies the request passed through:

- a proxy is present but the value is 0: all visitors share the same attempt limit;
- there are more proxies than the value set;
- a proxy is expected but the `X-Forwarded-For` header is missing.

## How to fix it

Set in `.env` the real number of proxies (1 with the supplied proxy, 2 with a CDN in front, 0 with no proxy), or have your proxy pass on `X-Forwarded-For`. Apply with `docker compose up -d`.
