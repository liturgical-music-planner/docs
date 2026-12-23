# Content security policy not blocking

Severity: warning.

## What this means

`CSP=signaler` is present in `.env`. Content forbidden by the security policy (`Content-Security-Policy`) is reported in the browser console, but not blocked. By default, it is blocked.

## How to fix it

Remove `CSP=signaler` from `.env`. Apply with `docker compose up -d`. If a screen stops working once the policy is blocking, report it as a fault.
