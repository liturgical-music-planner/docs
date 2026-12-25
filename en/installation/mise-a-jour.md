# Updating

1. Read [what's new](../nouveautes.md) in the version you are moving to.
2. Make a backup with `docker compose exec -T app python manage.py backup`. [Backups](sauvegardes.md) must have been set up in Settings › Backups. Note the file name shown and the current version number.
3. In `compose.yaml`, change the image version number (the line `image: ghcr.io/liturgical-music-planner/lmp:…`).
4. Download the image and restart:

```
docker compose pull
docker compose up -d
```

The database is migrated at start-up. Then check Settings › Overview.

## Moving from 0.1 to 0.2.0

> 0.2.0: the commands now have English names; change any scheduled tasks that call the old names.

| Old | New |
| --- | --- |
| `sauvegarder` | `backup` |
| `--si-due` | `--if-due` |
| `--demarrage` | `--startup` |
| `--nouvelle-phrase` | `--new-passphrase` |
| `restaurer` | `restore` |
| `--emplacement` | `--destination` |
| `creer_responsable` | `create_admin` |
| `--prenom` | `--first-name` |
| `--nom` | `--last-name` |
| `--retirer-double-auth` | `--remove-two-factor` |
| `effacer_donnees` | `erase_data` |
| `doublons_email` | `duplicate_emails` |

At step 3, replace the whole `compose.yaml` file with the 0.2.0 one, not just the version number. Keep your `.env` file: do not replace it with a generated file. If you have changed `compose.yaml`, carry your changes over.

- The `SMTP_*` and `FUSEAU` variables are copied into the database at the first start, then ignored. Then check Settings › E-mail server and Settings › Language and calendar.
- Only the domain of `URL_PUBLIQUE` is [accepted](configuration.md#accepted-domain). Connecting by `localhost`, by the IP address or by another name gives a 400 error. Before updating, check `URL_PUBLIQUE`, `DOMAINE` if you use the supplied proxy, or that your proxy [passes on the `Host` header](proxy-https.md#your-own-proxy).
- [Backups](sauvegardes.md) now run without anyone visiting. The current destination becomes a location, with nothing to type again. An old `crontab` line with `backup --if-due` is no longer needed.
- The `app` service has a health check, visible with `docker compose ps`.
- The option [services in several languages](../administration/reglages.md#languages-of-services) stays ticked.
- If organ management has entered bookings under a typed name, automatic erasure of organ requests stops. Check the "Due to be erased soon" list and turn it on again in Settings › Personal data.
- The AELF office field is filled in for service types whose name begins with messe, laudes, vêpres, complies (Mass, Lauds, Vespers, Compline)… Check it.
- For the psalm and the acclamation, set "reuses the score of" on the part of the service.
- The server must be able to reach `api.aelf.org` (readings and calendar) and GitHub (check for new versions).

## Going back to the previous version

Putting the old number back is not enough, as the database structure may have changed. You must also restore the backup from step 2; data entered since then is lost. Put the old number back in `compose.yaml`, then:

```
docker compose pull
docker compose stop app
docker compose run --rm app python manage.py restore lmp-AAAAMMJJ-HHMMSS.sauvegarde
docker compose up -d
```

The command asks you to type `RESTAURER`, then the passphrase (see [Restore](sauvegardes.md#restore)). If the application then shows that sending is suspended, [resume it](sauvegardes.md#resume-sending).

*Automatic translation, corrections welcome.*
