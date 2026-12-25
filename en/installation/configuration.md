# Configuration

The `.env` file, next to `compose.yaml`, contains the settings needed at start-up. Apply changes with `docker compose up -d`. Only the variables that `compose.yaml` passes to the application have any effect. The other settings (organisation, time zone, e-mail server, two-factor authentication, data retention, backups) are made in the application, in the Settings menu.

## Essential

| Variable | Default | Purpose |
| --- | --- | --- |
| `CLE_SECRETE` | none (compulsory) | the application's secret, at least 50 characters |
| `BASE_MDP` | none (compulsory) | database password, at least 16 characters |
| `URL_PUBLIQUE` | `http://localhost:8000` | address of the site, used in e-mails and QR codes; only its domain is accepted |

Keep a copy of `CLE_SECRETE` somewhere safe, separately from the backups: they do not contain it, and it is useful for [restoring on a new server](sauvegardes.md#on-a-new-server). It encrypts the two-factor authentication secrets, as well as the e-mail server password, the access details of the backup locations and the backup passphrase saved in the settings. If it is lost or changed, all users are signed out and these secrets must be entered again.

## Backups

| Variable | Default | Purpose |
| --- | --- | --- |
| `DOSSIER_HOTE_SAUVEGARDES` | empty (`sauvegardes` volume) | [server folder](sauvegardes.md#server-folder) receiving the backups; path beginning with `/` or `./` |

## First start

| Variable | Default | Purpose |
| --- | --- | --- |
| `JETON_INSTALLATION` | empty | token asked for by the [installation wizard](docker-compose.md). Empty: the application calculates one and shows it in `docker compose logs app` |

## Accepted domain

The application answers only requests addressed to the domain of `URL_PUBLIQUE`. Any other name, including `localhost` or the server's IP address, receives a 400 error, unless `URL_PUBLIQUE` specifies it. With the default value, open `http://localhost:8000` and not `http://127.0.0.1:8000`.

## Network and HTTPS

| Variable | Default | Purpose |
| --- | --- | --- |
| `ECOUTE` | `127.0.0.1:8000` | address and port on which the application listens on the server |
| `COMPOSE_PROFILES` | empty | `https`: starts the supplied HTTPS proxy |
| `DOMAINE` | `localhost` | domain name of the supplied proxy, identical to that of `URL_PUBLIQUE` |
| `PROXYS_DE_CONFIANCE` | 1 if `URL_PUBLIQUE` is https, otherwise 0 | number of proxies in front of the application |
| `HSTS` | off | time in seconds during which the browser accepts only HTTPS |
| `REDIRIGER_HTTPS` | off | `1`: the application redirects HTTP to HTTPS (unnecessary with the supplied proxy) |
| `CSP` | blocking | `signaler`: the content policy only reports in the browser console. Keep this for when a screen stops working, and report it as a fault. `appliquer` has no effect |

`HSTS` and `REDIRIGER_HTTPS` work only if `URL_PUBLIQUE` begins with `https://`. Start with `HSTS=3600`, because browsers that have received the header keep it for the stated period. With automatic HTTPS, the generator writes `HSTS=31536000` (one year).

Leave `ECOUTE` on `127.0.0.1`. With another address, the application's port can be reached from outside and a visitor can fake their IP address. In that case restrict the port to your proxy with a firewall or, if there is no proxy, set `PROXYS_DE_CONFIANCE=0`.

## Variables carried over from 0.1

`SMTP_HOTE`, `SMTP_PORT`, `SMTP_UTILISATEUR`, `SMTP_MDP`, `SMTP_EXPEDITEUR` and `FUSEAU` are copied into the database only once, at the first start, then ignored. The generator asks for neither the e-mail server nor the time zone. If your `.env` already contains these variables, they are carried over during the [update](mise-a-jour.md). The e-mail server is set in Settings › E-mail server, the time zone in Settings › Language and calendar. `compose.yaml` still passes these variables during 0.2.0.

## Entering values

The generator writes values in double quotes and escapes `\`, `"` and `$` with a backslash. When typing by hand, put any value containing `$` or `#` in single quotes.

*Automatic translation, corrections welcome.*
