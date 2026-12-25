# Command line

These commands are run on the server, in the folder that contains `compose.yaml`. Everyday use happens in the application: the commands are for troubleshooting, restoring and scripts.

With `docker compose exec app`, the command runs inside the running application. With `docker compose run --rm app`, it runs in a temporary container, which is then removed.

```{note}
Access to the server gives full rights over the application. Restrict it to people you trust.
```

| Command | Purpose |
| --- | --- |
| [`create_admin`](#create-admin) | make an account an administrator, or create one |
| [`backup`](#backup) | make a backup |
| [`restore`](#restore) | list the backups, restore one |
| [`erase_data`](#erase-data) | erase personal data that has reached its time limit |
| [`duplicate_emails`](#duplicate-emails) | list duplicated e-mail addresses |
| [`import_calendar`](#import-calendar) | read the AELF calendar |
| [`check_version`](#check-version) | look for a new version |
| [`demo`](#demo) | reset a demonstration site |

(create-admin)=
## create_admin

A fallback when no administrator can sign in any more. The first account is created with the [installation wizard](docker-compose.md).

```
docker compose exec app python manage.py create_admin prenom.nom@exemple.org
```

An existing account becomes an administrator and is reactivated. An unknown address creates the account. The command shows an access link, valid for 3 days. The operation is recorded in the log. The installation wizard does not reopen.

| Option | Effect |
| --- | --- |
| `--first-name` | first name, used only when the account is created |
| `--last-name` | last name, used only when the account is created |
| `--remove-two-factor` | also removes two-factor authentication from the account |

As long as an administrator can sign in, use the "Users" page.

(backup)=
## backup

Makes an encrypted backup to each configured location and shows its name. First set up [backups](sauvegardes.md) in Settings › Backups.

```
docker compose exec -T app python manage.py backup
```

| Option | Effect |
| --- | --- |
| `--if-due` | backs up only if the set frequency calls for it; the application runs this itself every hour |
| `--startup` | reserved for application start-up: forgets a backup cut short by a shutdown, without making one. Do not run it by hand |
| `--new-passphrase` | reads a new passphrase from standard input, makes a backup with it and installs it |

```{warning}
With `--new-passphrase`, each location erases its old backups as soon as it has received a new one.
```

In the application, use "Back up now" (Settings › Backups). The passphrase is also changed on that page.

(restore)=
## restore

With no argument, lists the backups. With the name of a backup or the path of a file, replaces the database and uploaded files with its contents.

```{warning}
Restoring replaces all current data. Anything entered since the backup is lost. Stop the application first and follow the [restoring procedure](sauvegardes.md).
```

With the application stopped, use `run --rm` instead of `exec`, in a terminal and without the `-T` option:

```
docker compose stop app
docker compose run --rm app python manage.py restore
docker compose run --rm app python manage.py restore lmp-AAAAMMJJ-HHMMSS.sauvegarde
docker compose up -d
```

The command asks you to type `RESTAURER`, then the passphrase. Afterwards, the sending of backups is [suspended](sauvegardes.md#resume-sending). It also runs `erase_data`.

| Option | Effect |
| --- | --- |
| `--destination` | location to take the backup from: `local`, `nextcloud`, `webdav`, `kdrive`, `pcloud`, `s3`, `dropbox` or `google` |

(erase-data)=
## erase_data

Erases personal data that has exceeded the periods set in Settings › Personal data, and shows the number of items processed. Has no effect until the preview has been confirmed on that page.

```{warning}
Erasure is permanent.
```

```
docker compose exec app python manage.py erase_data
```

No options of its own. The application runs it itself once a day, at the first visit by a signed-in person. You should not normally need to run it.

(duplicate-emails)=
## duplicate_emails

Lists the e-mail addresses held by several accounts or guests, with the names. Changes nothing. Shows nothing if there are no duplicates.

```
docker compose exec app python manage.py duplicate_emails
```

No options of its own. The "Guests" page shows the same warning.

(import-calendar)=
## import_calendar

Reads the AELF calendar when a period has been requested or AELF has published new days. Does not change the calendar: the differences await your approval in the application.

```
docker compose exec app python manage.py import_calendar
```

No options of its own. The application runs it itself every hour. You should not normally need to run it.

(check-version)=
## check_version

Looks on GitHub for a newer version, once a day at most. Installs nothing. Has no effect if the search is turned off in Settings › New versions.

```
docker compose exec app python manage.py check_version
```

No options of its own. The application runs it itself every hour. You should not normally need to run it.

(demo)=
## demo

Reserved for a demonstration site. It recreates invented data, dated relative to the day it is run.

```{warning}
This command erases the whole database and the uploaded files. Never run it on your instance.
```

```
docker compose exec app python manage.py demo
```

No options of its own. It refuses to run if the `DEMO` setting is not turned on, or if the database contains an account whose address does not end in `@exemple.org`. No page of the application replaces it.

*Automatic translation, corrections welcome.*
