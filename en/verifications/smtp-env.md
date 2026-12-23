# E-mail password still in the .env file

Severity: warning.

## What this means

The `SMTP_MDP` variable is still filled in although the e-mail server is saved in the application. The `SMTP_*` variables were carried over once, then ignored: the password remains in clear text for no purpose.

## How to fix it

Check the values in Settings › E-mail server, remove the `SMTP_*` lines from the `.env` file, then run `docker compose up -d` to restart the application.
