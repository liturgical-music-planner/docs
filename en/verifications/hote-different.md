# Address differs from the public address

Severity: warning.

## What this means

You are viewing the site under an address other than `URL_PUBLIQUE`, for example with another port. The links in e-mails and the QR codes lead to the latter. Another domain is refused with a 400 error.

## How to fix it

If `URL_PUBLIQUE` is wrong, correct it in `.env`. Apply with `docker compose up -d`. Otherwise, use the public address. Behind your own proxy, check that it passes on the `Host` header.
