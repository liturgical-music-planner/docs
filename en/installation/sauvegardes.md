# Backups and restoring

A backup contains the database (without sign-in sessions) and the uploaded files, encrypted with a passphrase. It does not contain the `.env` file, which must be kept separately.

```{warning}
The application does not keep the passphrase. Without it, the backups cannot be read. Write it down somewhere other than the server.
```

## Setting up

In Settings › Backups (administrators), click "Set up backups" then "Add a location":

1. Choose the location.
2. Fill in its fields. The application writes then erases a test file; nothing is saved if the test fails.
3. The application generates the passphrase and shows it only once: copy it, write it down somewhere other than the server and tick the box. The first backup follows. There is only one passphrase: it applies to all your backups, including locations added later.

| Location | What to provide |
| --- | --- |
| Server folder | only the retention period |
| Nextcloud | the address of your Nextcloud, then sign in on its page and come back to click "I have authorised it, check" |
| WebDAV | the folder address (it must exist), the user name and password |
| kDrive (Infomaniak) | the kDrive number, the folder, your e-mail and an application password |
| pCloud | the account region, the folder, your e-mail and password |
| S3-compatible storage | the service address, the region, the bucket name (it must exist), the folder, the access key and the secret key |
| Dropbox | the key of [your own Dropbox app](#dropbox), the folder, then the code shown by Dropbox |
| Google Drive | the client ID and client secret of [your own Google application](#google-drive), the folder, then sign in on Google's page: the return is automatic |

You can add one of each kind: every backup is sent to all of them. The frequency is shared; the retention period (0: keep everything) is set for each location. A failure on one does not stop the others.

With Nextcloud, Dropbox and Google Drive, no password for these services is typed into the application.

## Backup folder

For Nextcloud, kDrive, pCloud, S3, Dropbox and Google Drive, the folder suggested is `lmp-backup`. You can choose another, including subfolders (`musique/sauvegardes`); it is created if it does not exist. A location already set up keeps its folder.

Give each installation a different folder: two installations in the same folder erase each other's backups. If the chosen folder already contains backups or is used by another installation, the application asks you to tick a box before saving. After a reinstallation, tick it if the folder really is yours.

To identify itself, each installation leaves a small `lmp-instance-….txt` file in its online folder. Keep it. A location set up before this version receives it when you save it again.

While a backup is running, a location already set up can be neither changed nor removed: wait for it to finish.

## kDrive (Infomaniak)

A paid kDrive plan may be necessary (not confirmed).

1. In your Infomaniak account, create an application password (in the account's security section).
2. Open kDrive in the browser and note the number that follows `/drive/` in the address bar.
3. In Settings › Backups, add "kDrive (Infomaniak)": number, folder, e-mail, application password.

## pCloud

A paid pCloud plan may be necessary (not confirmed).

1. In Settings › Backups, add "pCloud".
2. Choose your account's region (Europe or United States), then the folder, your e-mail and your pCloud password.

## S3-compatible storage

For OVHcloud, Scaleway and other S3-compatible providers.

1. With the provider, create a private bucket reserved for backups. Turn on neither versioning nor file locking: old backups would not really be erased.
2. Create an access key and its secret key, with the right to list, read, write and erase in this bucket. Note the secret key: it is often shown only once.
3. Note the service address ("endpoint") without the bucket name, and the region. For example `https://s3.gra.io.cloud.ovh.net` and `gra`, or `https://s3.fr-par.scw.cloud` and `fr-par`.
4. In Settings › Backups, add "S3-compatible storage" and fill in the fields.

If the test fails, the message says what to correct. The secret key is saved encrypted and is never shown again.

## Dropbox

Each organisation creates its own Dropbox app: it is free, and it has access only to a reserved folder, not to the rest of your Dropbox. Dropbox screens are in English and their labels may change.

### Create the Dropbox app

1. Sign in to the Dropbox account that will receive the backups, then open [dropbox.com/developers/apps](https://www.dropbox.com/developers/apps) and click "Create app".
2. Choose "Scoped access", then "App folder" (not "Full Dropbox").
3. Give the app a name. It must be unique across Dropbox; it will also be the name of the folder created in "Apps". Confirm with "Create app".
4. In the "Permissions" tab, tick `files.metadata.read`, `files.content.read` and `files.content.write`, then click "Submit". Do this before connecting the app: a permission ticked later means signing in again.
5. In the "Settings" tab, check that "Allow public clients (Implicit Grant & PKCE)" is set to "Allow".
6. In the same tab, copy "App key". Do not use "App secret". Leave "Redirect URIs" empty and the app in "Development" mode.

### Connect

1. In Settings › Backups, add "Dropbox": paste the app key, choose the folder, type your application sign-in password, then "Continue".
2. Click "Open Dropbox (new tab)", sign in to the same account and authorise the app.
3. Copy the code shown by Dropbox, go back to the settings page, paste it and click "Confirm the code".

Backups arrive in `Applications/nom de votre application/lmp-backup` (the middle part is the name of your app). Check the free space on your Dropbox account.

Erased files remain for a while among Dropbox's deleted files, depending on your plan.

If access is refused later, edit the location and tick "Connect to Dropbox again". Removing the location also removes the access; the Dropbox app and the backups remain, for you to delete yourself on dropbox.com if you no longer want them.

## Google Drive

Each organisation creates its own Google application: it is free, and it sees only the files it has created, not the rest of your Google Drive. Allow about fifteen minutes, once only. The labels below are those of the console in English; they may change.

Google requires the address of your installation (`URL_PUBLIQUE`) to be https with a real domain name: an IP address or an internal name is refused.

### Create the Google application

1. In Settings › Backups, choose "Google Drive" and keep the page open: it shows the return address to copy at step 6. It looks like `https://musique.exemple.org/settings/backups/google/return/`.
2. Open [console.cloud.google.com](https://console.cloud.google.com/) and create a project ("New project"), reserved for this installation.
3. Open "APIs & Services" › "Library", search for "Google Drive API" and click "Enable".
4. Open "Google Auth Platform" (or "OAuth consent screen") and click "Get started": an application name, your e-mail, then "External". With a Google Workspace account belonging to your organisation, "Internal" is also suitable. If Google offers "Personal", that choice is permanent and works only with the Google account creating the project. In these two cases, step 5 is unnecessary.
5. In "Audience", click "Publish app" to move to "In production". In "Testing" mode, the connection expires after 7 days and backups stop.
6. In "Clients", click "Create client", type "Web application". Under "Authorized redirect URIs", add the return address, copied exactly. Confirm.
7. Copy the "Client ID" and the "Client secret". Google may show the client secret only once.

The application asks only for the `drive.file` permission, which Google classes as non-sensitive.

### Connect

1. On the page you left open, paste the client ID and client secret, choose the folder, type your application sign-in password, then "Continue".
2. Click "Sign in with Google", choose the account that will receive the backups and accept the access. Google may warn that the application is not verified: it is yours, so you can continue.
3. You return automatically to the application, which runs the test and saves.

| Google message | What to do |
| --- | --- |
| `redirect_uri_mismatch` | the return address declared at step 6 is different: copy it again, then wait a few minutes |
| `access_denied` | the application is still in "Testing": go back to step 5 |
| `org_internal` | the application is "Internal" and this account does not belong to your organisation: change account or choose "External" |

Check the free space on the Google account: it is shared with Gmail and Google Photos.

If access is refused later, edit the location and tick "Connect to Google again". Google also removes access that has not been used for six months: keep a shorter frequency.

Removing the location removes the access of the whole Google project to that account. Another installation using the same project and the same account would therefore be cut off: create one project per installation. The backups remain in Google Drive, for you to delete yourself if you no longer want them.

Keep the Google project: another Google application would not see the backups already made. You could still download them from drive.google.com and restore them as a file.

## Changing the passphrase

In Settings › Backups, "Regenerate the passphrase" shows a new passphrase, to be written down like the first. It replaces the old one for all locations.

After a change of passphrase, each location's old backups are erased as soon as it has received a new one.

## Server folder

By default, backups go into the `sauvegardes` Docker volume. To choose a folder on the server, reserved for this use, add to `.env` (the [generator](docker-compose.md) also offers it):

```
DOSSIER_HOTE_SAUVEGARDES=/srv/lmp-sauvegardes
```

Then allow the application to write to it (otherwise the test fails) and restart:

```
docker compose run --rm --no-deps -u root app chown app /sauvegardes
docker compose up -d
```

On an existing instance, the backups already made stay in the volume: copy them first with `docker compose cp app:/sauvegardes ./copie`.

This folder does not protect against a server failure. Copy its contents elsewhere or add a location on another server.

## When backups run

Every hour the application checks whether a backup is due, even with no visits, according to the set frequency. There is nothing to schedule on the server.

After a failure, the location is retried after 6 hours; administrators are told at most once a day, in the application and, if e-mails are set up, by e-mail.

For an immediate backup: "Back up now", or `docker compose exec -T app python manage.py backup`.

## Restore

```{warning}
Restore only your own backups: their contents replace the whole database, administrator accounts included.
```

Restoring replaces the whole database and all the files. It asks you to type `RESTAURER`, then the passphrase: run it in a terminal, without the `-T` option. Allow enough free space on the server: the backup is unpacked there while the old files are still kept.

1. Stop the application, leaving the database running: `docker compose stop app`
2. List the backups: `docker compose run --rm app python manage.py restore`. Each line says where it is, for example `lmp-AAAAMMJJ-HHMMSS.sauvegarde  (local, webdav)`.
3. Restore: `docker compose run --rm app python manage.py restore lmp-AAAAMMJJ-HHMMSS.sauvegarde`. To choose where to take it from, add `--destination local`, `nextcloud`, `webdav`, `kdrive`, `pcloud`, `s3`, `dropbox` or `google`.
4. Restart: `docker compose up -d`
5. [Resume sending](#resume-sending) backups.

If restoring is interrupted, leave `app` stopped and run the command shown again. The previous files are kept in a `.restauration-anciens-…` folder. A backup taken from a location is kept, still encrypted, in `.restauration-archive`. Both are erased after success. Until then, no backup is made.

### Resume sending

After a restore, even an interrupted one, sending is suspended: no backup is made or erased, and the passphrase cannot be changed. Listing backups and restoring remain possible. A banner reminds administrators of this.

The locations and passphrase revert to those of the date of the backup. On the real instance, check the locations in Settings › Backups, then click "Resume sending" and type your sign-in password. On a test copy, [remove them](#on-a-test-copy).

## From the browser, on a new instance

While no account exists, the [installation wizard](docker-compose.md) offers "Restore a backup". It asks for the installation token, the `lmp-….sauvegarde` file and the passphrase.

- First copy over the `CLE_SECRETE` from the old `.env`. Without it, the service passwords and app-based two-factor authentication are lost.
- The file is limited to 2 GB. The server must have at least four times its size in free space. Beyond that, use the [command](#on-a-new-server).
- The uploaded-files folder must be empty.

Then sign in with an account from the backup, and [resume sending](#resume-sending).

## On a new server

1. Install Docker and get `compose.yaml`.
2. Copy over the old `.env`. Failing that, create one with the generator; you will then have to reconnect Nextcloud, Dropbox and Google Drive (with its client secret), or type again the password or secret key of the other online storage services, [resume sending](#resume-sending), generate a new passphrase in the settings, and set up second factors again.
3. Put the backup (from Nextcloud or your own copy) in a folder readable by everyone, for example `./recup` (`chmod -R a+rX recup`).
4. Run:

```
docker compose pull
docker compose up -d base
docker compose run --rm -v "$PWD/recup:/recup:ro" app python manage.py restore /recup/lmp-AAAAMMJJ-HHMMSS.sauvegarde
docker compose up -d
```

Then [resume sending](#resume-sending).

## On a test copy

A restored copy takes over the locations of the real instance. As [sending is suspended](#resume-sending), it can neither write backups there nor erase them. Do not click "Resume sending": open Settings › Backups and remove each location.

Removing or reconnecting Nextcloud, Dropbox or Google Drive does not revoke the real instance's access, even after "Resume sending". On the restored real instance, the old access is therefore not revoked either: the application explains how to remove it yourself.

```{warning}
Saving a change to a location writes small files there, even when sending is suspended. On a copy, remove the location rather than editing it.
```

Also give the copy its own backup folder (`DOSSIER_HOTE_SAUVEGARDES`) if it is on the same server.

## After a restore

Automatic data erasure is run again. Redo any manual anonymisations and erasures made after the date of the backup. All users must sign in again. [Assistants](../administration/assistants.md) lose their access: each administrator must authorise theirs again.
