# Secret key too short

Severity: error.

## What this means

`CLE_SECRETE` has fewer than 50 characters.

## How to fix it

Set a long random value in `.env`, for example the result of `openssl rand -hex 32`. Apply with `docker compose up -d`.

```{warning}
Changing the key signs out all users and makes the saved secrets unreadable (two-factor authentication, e-mail server password, destination password and backup passphrase), which must be entered again.
```

For an administrator who is locked out: `docker compose exec app python manage.py create_admin son@email --remove-two-factor`.
