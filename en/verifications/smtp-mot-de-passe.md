# E-mail server password unreadable

Severity: error.

## What this means

The saved password can no longer be decrypted, because the secret key (`CLE_SECRETE`) has changed since it was saved. E-mails may no longer be sent.

## How to fix it

Type the password again in Settings › E-mail server and save. You can also put the old value of `CLE_SECRETE` back in `.env`, then run `docker compose up -d`.
