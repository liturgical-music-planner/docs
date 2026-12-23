# Installing with Docker Compose

## 1. Prepare the files

Open the [generator](https://setup.liturgicalmusicplanner.org/). The files are calculated in the browser; no data is sent. The generator is in French: the labels below are given as they appear on screen.

| Field | Purpose |
| --- | --- |
| Adresse publique (public address) | address of the site, without a path, for example `https://lmp.exemple.org` |
| HTTPS automatique (automatic HTTPS) | turns on the supplied proxy; the address must begin with `https://`, without a port |
| Écoute de l'application (application listening address), under Réglages avancés (advanced settings) | `address:port` on the server, `127.0.0.1:8000` by default |

Click "Générer les fichiers" (generate the files), then download `compose.yaml` and `.env` and put them in the same folder. If the browser has renamed `.env`, give it that name back.

`.env` contains the database password (`BASE_MDP`) and the secret key (`CLE_SECRETE`), generated at random. Keep a copy somewhere safe. On an existing instance, never replace these two values.

## 2. Start

```
docker compose up -d
```

The database is initialised at start-up.

## 3. Follow the installation wizard

Open the address given in `URL_PUBLIQUE`. Only this domain is [accepted](configuration.md#accepted-domain). While no account exists, every page leads to the wizard.

It first asks for the installation token: the value of `JETON_INSTALLATION` in `.env` (the generator creates and shows it) or, if it is empty, the token shown by:

```
docker compose logs app
```

Steps:

1. administrator account, which has all permissions;
2. name of the organisation and time zone;
3. e-mail server, optional. "Test the connection" and "Send a test" check what you have typed, as in Settings › E-mail server;
4. liturgical calendar, optional: import the base calendar and [compare it with AELF every day](../utilisation/calendrier-liturgique.md#compare-with-aelf);
5. finish.

Once the account is created, the wizard returns a 404 error to anyone else. If you interrupt it, finish the settings in the Settings menu.

## 4. Check

Sign in and open Settings › Overview. Each warning has its own [explanation page](../verifications/index.md). The "Test sending" button tries the e-mail and the backup destination. Then set up [backups](sauvegardes.md).

## No administrator can sign in any more

As a fallback, the [`create_admin`](commandes.md#create_admin) command, run on the server, makes an account an administrator or creates one.
