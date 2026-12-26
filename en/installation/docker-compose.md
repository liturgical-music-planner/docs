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

### Database accounts

On a new installation, the application uses the PostgreSQL account `lmp`, without administration rights. To administer PostgreSQL:

```
docker compose exec base psql -U postgres
```

The `postgres` account has no password. It can be used only from the `base` container.

An update asks for nothing and does not change the accounts of an existing installation. Such an installation gets the account without administration rights only if you [restore its backup](sauvegardes.md#from-the-browser-on-a-new-instance) on a new installation.

## 3. Follow the installation wizard

Open the address given in `URL_PUBLIQUE`. Only this domain is [accepted](configuration.md#accepted-domain). While no account exists, every page leads to the wizard.

It first asks for the installation token: the value of `JETON_INSTALLATION` in `.env` (the generator creates and shows it) or, if it is empty, the token shown by:

```
docker compose logs app
```

```{warning}
The installation token is worth access to the server. Never share it.
```

The wizard asks one question per screen. It first offers "New installation" or "[Restore a backup](sauvegardes.md#from-the-browser-on-a-new-instance)", then asks for the token.

For a new installation, it then asks for:

1. your first and last name;
2. your e-mail address;
3. your password. The administrator account, which has all permissions, is created at this step;
4. the name of the organisation;
5. the language;
6. the time zone.

On the last screen, "Configure the instance" opens the [setup assistant](../administration/reglages.md#setup-assistant). "Later" leads to the home page. The e-mail server and the liturgical calendar are set in the setup assistant or in the settings.

Once the account is created, the installation wizard returns a 404 error to anyone else. If you interrupt it, finish the settings in the Settings menu.

## 4. Check

Sign in and open Settings › Overview. Each warning has its own [explanation page](../verifications/index.md). The "Test sending" button tries the e-mail and the backup destination. Then set up [backups](sauvegardes.md).

## No administrator can sign in any more

As a fallback, the [`create_admin`](commandes.md#create_admin) command, run on the server, makes an account an administrator or creates one.
