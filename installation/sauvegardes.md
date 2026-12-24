# Sauvegardes et restauration

Une sauvegarde contient la base (sans les sessions de connexion) et les fichiers envoyés, chiffrés par une phrase secrète. Elle ne contient pas le fichier `.env`, à conserver à part.

```{warning}
La phrase secrète n'est pas conservée par l'application. Sans elle, les sauvegardes sont illisibles. Notez-la hors du serveur.
```

## Configurer

Dans Réglages › Sauvegardes (administrateurs), bouton « Configurer les sauvegardes » puis « Ajouter un emplacement » :

1. Choisissez l'emplacement.
2. Remplissez ses champs. L'application écrit puis efface un fichier d'essai ; rien n'est enregistré si l'essai échoue.
3. L'application génère la phrase secrète et l'affiche une seule fois : copiez-la, notez-la hors du serveur et cochez la case. La première sauvegarde suit. Cette phrase est unique : elle vaut pour toutes vos sauvegardes, y compris les emplacements ajoutés plus tard.

| Emplacement | À fournir |
| --- | --- |
| Dossier du serveur | la durée de conservation seulement |
| Nextcloud | l'adresse de votre Nextcloud, puis connectez-vous sur sa page et revenez cliquer sur « J'ai autorisé, vérifier » |
| WebDAV | l'adresse du dossier (il doit exister), l'identifiant et le mot de passe |
| kDrive (Infomaniak) | le numéro du kDrive, le dossier, votre e-mail et un mot de passe d'application |
| pCloud | la région du compte, le dossier, votre e-mail et votre mot de passe |
| Stockage compatible S3 | l'adresse du service, la région, le nom de l'espace (il doit exister), le dossier, la clé d'accès et la clé secrète |
| Dropbox | la clé de [votre propre application Dropbox](#dropbox), le dossier, puis le code affiché par Dropbox |
| Google Drive | l'ID client et le code secret de [votre propre application Google](#google-drive), le dossier, puis connectez-vous sur la page de Google : le retour est automatique |

Vous pouvez en ajouter un de chaque sorte : chaque sauvegarde est envoyée à tous. La fréquence est commune, la durée de conservation (0 : tout garder) se règle par emplacement. Un échec sur l'un n'empêche pas les autres.

Avec Nextcloud, Dropbox et Google Drive, aucun mot de passe de ces services n'est saisi dans l'application.

## Dossier des sauvegardes

Pour Nextcloud, kDrive, pCloud, S3, Dropbox et Google Drive, le dossier proposé est `lmp-backup`. Vous pouvez en choisir un autre, sous-dossiers compris (`musique/sauvegardes`) ; il est créé s'il manque. Un emplacement déjà configuré garde son dossier.

Donnez un dossier différent à chaque installation : deux installations dans le même dossier effacent les sauvegardes l'une de l'autre. Si le dossier choisi contient déjà des sauvegardes ou sert à une autre installation, l'application vous demande de cocher une case avant d'enregistrer. Après une réinstallation, cochez-la si le dossier est bien le vôtre.

Pour se signaler, chaque installation laisse dans son dossier en ligne un petit fichier `lmp-instance-….txt`. Gardez-le. Un emplacement configuré avant cette version le reçoit quand vous l'enregistrez de nouveau.

Pendant une sauvegarde, un emplacement déjà configuré ne peut être ni modifié ni retiré : attendez qu'elle se termine.

## kDrive (Infomaniak)

Une offre kDrive payante peut être nécessaire (non confirmé).

1. Dans votre compte Infomaniak, créez un mot de passe d'application (rubrique de sécurité du compte).
2. Ouvrez kDrive dans le navigateur et notez le numéro qui suit `/drive/` dans la barre d'adresse.
3. Dans Réglages › Sauvegardes, ajoutez « kDrive (Infomaniak) » : numéro, dossier, e-mail, mot de passe d'application.

## pCloud

Une offre pCloud payante peut être nécessaire (non confirmé).

1. Dans Réglages › Sauvegardes, ajoutez « pCloud ».
2. Choisissez la région de votre compte (Europe ou États-Unis), puis le dossier, votre e-mail et votre mot de passe pCloud.

## Stockage compatible S3

Pour OVHcloud, Scaleway et les autres fournisseurs compatibles S3.

1. Chez le fournisseur, créez un espace (« bucket ») privé, réservé aux sauvegardes. N'activez ni la conservation des versions ni le verrouillage des fichiers : les anciennes sauvegardes ne seraient pas vraiment effacées.
2. Créez une clé d'accès et sa clé secrète, avec le droit de lister, lire, écrire et effacer dans cet espace. Notez la clé secrète : elle n'est souvent affichée qu'une fois.
3. Relevez l'adresse du service (« endpoint ») sans le nom de l'espace, et la région. Par exemple `https://s3.gra.io.cloud.ovh.net` et `gra`, ou `https://s3.fr-par.scw.cloud` et `fr-par`.
4. Dans Réglages › Sauvegardes, ajoutez « Stockage compatible S3 » et remplissez les champs.

Si l'essai échoue, le message dit quoi corriger. La clé secrète est enregistrée chiffrée et n'est plus jamais affichée.

## Dropbox

Chaque établissement crée sa propre application Dropbox : c'est gratuit, et elle n'a accès qu'à un dossier réservé, pas au reste de votre Dropbox. Les écrans de Dropbox sont en anglais et leurs libellés peuvent changer.

### Créer l'application Dropbox

1. Connectez-vous au compte Dropbox qui recevra les sauvegardes, puis ouvrez [dropbox.com/developers/apps](https://www.dropbox.com/developers/apps) et cliquez sur « Create app ».
2. Choisissez « Scoped access », puis « App folder » (et non « Full Dropbox »).
3. Donnez un nom à l'application. Il doit être unique chez Dropbox ; ce sera aussi le nom du dossier créé dans « Applications » (« Apps »). Validez avec « Create app ».
4. Dans l'onglet « Permissions », cochez `files.metadata.read`, `files.content.read` et `files.content.write`, puis cliquez sur « Submit ». Faites-le avant de connecter l'application : une autorisation cochée plus tard oblige à se connecter de nouveau.
5. Dans l'onglet « Settings », vérifiez que « Allow public clients (Implicit Grant & PKCE) » est réglé sur « Allow ».
6. Dans le même onglet, copiez « App key ». N'utilisez pas « App secret ». Laissez « Redirect URIs » vide et l'application en mode « Development ».

### Connecter

1. Dans Réglages › Sauvegardes, ajoutez « Dropbox » : collez la clé d'application, choisissez le dossier, saisissez votre mot de passe de connexion à l'application, puis « Continuer ».
2. Cliquez sur « Ouvrir Dropbox », connectez-vous au même compte et autorisez l'application.
3. Copiez le code affiché par Dropbox, revenez sur la page des réglages, collez-le et cliquez sur « Valider le code ».

Les sauvegardes arrivent dans `Applications/nom de votre application/lmp-backup`. Vérifiez la place libre de votre compte Dropbox.

Les fichiers effacés restent un temps dans les fichiers supprimés de Dropbox, selon votre offre.

Si l'accès est refusé plus tard, modifiez l'emplacement et cochez « Me connecter de nouveau à Dropbox ». Retirer l'emplacement retire aussi l'accès ; l'application Dropbox et les sauvegardes restent, à effacer vous-même sur dropbox.com si vous n'en voulez plus.

## Google Drive

Chaque établissement crée sa propre application Google : c'est gratuit, et elle ne voit que les fichiers qu'elle a créés, pas le reste de votre Google Drive. Comptez une quinzaine de minutes, une seule fois. Les libellés ci-dessous sont ceux de la console en anglais ; ils peuvent changer.

Google exige que l'adresse de votre installation (`URL_PUBLIQUE`) soit en https avec un vrai nom de domaine : une adresse IP ou un nom interne est refusé.

### Créer l'application Google

1. Dans Réglages › Sauvegardes, choisissez « Google Drive » et gardez la page ouverte : elle affiche l'adresse de retour à copier à l'étape 6. Elle ressemble à `https://musique.exemple.org/settings/backups/google/return/`.
2. Ouvrez [console.cloud.google.com](https://console.cloud.google.com/) et créez un projet (« New project »), réservé à cette installation.
3. Ouvrez « APIs & Services » › « Library », cherchez « Google Drive API » et cliquez sur « Enable ».
4. Ouvrez « Google Auth Platform » (ou « OAuth consent screen ») et cliquez sur « Get started » : un nom d'application, votre e-mail, puis « External ». Avec un compte Google Workspace de votre établissement, « Internal » convient aussi. Si Google propose « Personal », ce choix est définitif et ne marche qu'avec le compte Google qui crée le projet. Dans ces deux cas, l'étape 5 est inutile.
5. Dans « Audience », cliquez sur « Publish app » pour passer « In production ». En mode « Testing », la connexion expire après 7 jours et les sauvegardes s'arrêtent.
6. Dans « Clients », cliquez sur « Create client », type « Web application ». Sous « Authorized redirect URIs », ajoutez l'adresse de retour, copiée à l'identique. Validez.
7. Copiez l'ID client (« Client ID ») et le code secret (« Client secret »). Google peut n'afficher le code secret qu'une fois.

L'application ne demande que l'autorisation `drive.file`, que Google classe comme non sensible.

### Connecter

1. Sur la page restée ouverte, collez l'ID client et le code secret, choisissez le dossier, saisissez votre mot de passe de connexion à l'application, puis « Continuer ».
2. Cliquez sur « Se connecter avec Google », choisissez le compte qui recevra les sauvegardes et acceptez l'accès. Google peut avertir que l'application n'est pas vérifiée : c'est la vôtre, vous pouvez continuer.
3. Vous revenez automatiquement dans l'application, qui fait l'essai et enregistre.

| Message de Google | Que faire |
| --- | --- |
| `redirect_uri_mismatch` | l'adresse de retour déclarée à l'étape 6 diffère : copiez-la de nouveau, puis attendez quelques minutes |
| `access_denied` | l'application est restée en « Testing » : reprenez l'étape 5 |
| `org_internal` | l'application est « Internal » et ce compte n'est pas de votre établissement : changez de compte ou choisissez « External » |

Vérifiez la place libre du compte Google : elle est partagée avec Gmail et Google Photos.

Si l'accès est refusé plus tard, modifiez l'emplacement et cochez « Me connecter de nouveau à Google ». Google retire aussi l'accès s'il n'a pas servi pendant six mois : gardez une fréquence plus courte.

Retirer l'emplacement retire l'accès de tout le projet Google à ce compte. Une autre installation qui utiliserait le même projet et le même compte serait donc coupée : créez un projet par installation. Les sauvegardes restent dans Google Drive, à effacer vous-même si vous n'en voulez plus.

Conservez le projet Google : une autre application Google ne verrait pas les sauvegardes déjà faites. Vous pourriez toujours les télécharger depuis drive.google.com et les restaurer comme un fichier.

## Changement de phrase secrète

Dans Réglages › Sauvegardes, « Régénérer la phrase secrète » affiche une nouvelle phrase, à noter comme la première. Elle remplace l'ancienne pour tous les emplacements.

Après un changement de phrase, les anciennes sauvegardes de chaque emplacement sont effacées dès qu'il en a reçu une nouvelle.

## Dossier du serveur

Par défaut, les sauvegardes vont dans le volume Docker `sauvegardes`. Pour choisir un dossier du serveur, réservé à cet usage, ajoutez à `.env` (le [générateur](docker-compose.md) le propose aussi) :

```
DOSSIER_HOTE_SAUVEGARDES=/srv/lmp-sauvegardes
```

Puis autorisez l'application à y écrire (sans quoi l'essai échoue) et relancez :

```
docker compose run --rm --no-deps -u root app chown app /sauvegardes
docker compose up -d
```

Sur une instance existante, les sauvegardes déjà faites restent dans le volume : copiez-les avant avec `docker compose cp app:/sauvegardes ./copie`.

Ce dossier ne protège pas d'une panne du serveur. Copiez son contenu ailleurs ou ajoutez un emplacement sur un autre serveur.

## Quand elles partent

L'application vérifie chaque heure si une sauvegarde est due, même sans aucune visite, selon la fréquence réglée. Rien à programmer sur le serveur.

Après un échec, l'emplacement est réessayé au bout de 6 heures ; les administrateurs sont prévenus au plus une fois par jour, dans l'application et, si les e-mails sont configurés, par e-mail.

Pour une sauvegarde immédiate : « Sauvegarder maintenant », ou `docker compose exec -T app python manage.py backup`.

## Restaurer

```{warning}
Ne restaurez que vos propres sauvegardes : leur contenu remplace toute la base, comptes administrateurs compris.
```

La restauration remplace toute la base et tous les fichiers. Elle demande de taper `RESTAURER`, puis la phrase secrète : lancez-la dans un terminal, sans l'option `-T`. Prévoyez assez de place libre sur le serveur : la sauvegarde y est décompressée pendant que les anciens fichiers sont encore gardés.

1. Arrêtez l'application, en laissant la base démarrée : `docker compose stop app`
2. Listez les sauvegardes : `docker compose run --rm app python manage.py restore`. Chaque ligne indique où elle se trouve, par exemple `lmp-AAAAMMJJ-HHMMSS.sauvegarde  (local, webdav)`.
3. Restaurez : `docker compose run --rm app python manage.py restore lmp-AAAAMMJJ-HHMMSS.sauvegarde`. Pour choisir où la prendre, ajoutez `--destination local`, `nextcloud`, `webdav`, `kdrive`, `pcloud`, `s3`, `dropbox` ou `google`.
4. Relancez : `docker compose up -d`
5. [Reprenez les envois](#reprendre-les-envois) de sauvegardes.

Si la restauration est interrompue, laissez `app` arrêtée et relancez la commande affichée. Les fichiers d'avant sont gardés dans un dossier `.restauration-anciens-…`. La sauvegarde prise dans un emplacement est gardée, toujours chiffrée, dans `.restauration-archive`. Les deux sont effacés après la réussite. D'ici là, aucune sauvegarde n'est faite.

### Reprendre les envois

Après une restauration, même interrompue, les envois sont suspendus : aucune sauvegarde n'est faite ni effacée, et la phrase secrète ne peut pas être changée. Lister les sauvegardes et restaurer restent possibles. Un bandeau le rappelle aux administrateurs.

Les emplacements et la phrase secrète redeviennent ceux de la date de la sauvegarde. Sur la vraie instance, vérifiez les emplacements dans Réglages › Sauvegardes, puis cliquez sur « Reprendre les envois » et saisissez votre mot de passe de connexion. Sur une copie d'essai, [retirez-les](#sur-une-copie-dessai).

## Depuis le navigateur, sur une instance neuve

Tant qu'aucun compte n'existe, l'[assistant d'installation](docker-compose.md) propose « Restaurer une sauvegarde ». Il demande le jeton d'installation, le fichier `lmp-….sauvegarde` et la phrase secrète.

- Recopiez d'abord la `CLE_SECRETE` de l'ancien `.env`. Sans elle, les mots de passe des services et la double authentification par application sont perdus.
- Le fichier est limité à 2 Go. Le serveur doit avoir au moins quatre fois sa taille en place libre. Au-delà, utilisez la [commande](#sur-un-serveur-neuf).
- Le dossier des fichiers envoyés doit être vide.

Connectez-vous ensuite avec un compte de la sauvegarde, puis [reprenez les envois](#reprendre-les-envois).

## Sur un serveur neuf

1. Installez Docker et récupérez `compose.yaml`.
2. Recopiez l'ancien `.env`. À défaut, créez-en un avec le générateur ; il faudra alors reconnecter Nextcloud, Dropbox et Google Drive (avec son code secret), ou ressaisir le mot de passe ou la clé secrète des autres stockages en ligne, [reprendre les envois](#reprendre-les-envois), générer une nouvelle phrase dans les réglages, et reconfigurer les seconds facteurs.
3. Placez la sauvegarde (depuis Nextcloud ou votre copie) dans un dossier lisible par tous, par exemple `./recup` (`chmod -R a+rX recup`).
4. Lancez :

```
docker compose pull
docker compose up -d base
docker compose run --rm -v "$PWD/recup:/recup:ro" app python manage.py restore /recup/lmp-AAAAMMJJ-HHMMSS.sauvegarde
docker compose up -d
```

Puis [reprenez les envois](#reprendre-les-envois).

## Sur une copie d'essai

Une copie restaurée reprend les emplacements de la vraie instance. Comme les [envois sont suspendus](#reprendre-les-envois), elle ne peut ni y écrire ni y effacer de sauvegarde. Ne cliquez pas sur « Reprendre les envois » : ouvrez Réglages › Sauvegardes et retirez chaque emplacement.

Retirer ou reconnecter Nextcloud, Dropbox ou Google Drive ne révoque pas l'accès de la vraie instance, même après « Reprendre les envois ». Sur la vraie instance restaurée, l'ancien accès n'est donc pas révoqué non plus : l'application indique comment le retirer vous-même.

```{warning}
Enregistrer la modification d'un emplacement y écrit de petits fichiers, même quand les envois sont suspendus. Sur une copie, retirez l'emplacement plutôt que de le modifier.
```

Donnez aussi à la copie son propre dossier de sauvegardes (`DOSSIER_HOTE_SAUVEGARDES`) si elle est sur le même serveur.

## Après une restauration

L'effacement automatique des données est relancé. Refaites les anonymisations et effacements manuels postérieurs à la date de la sauvegarde. Tous les utilisateurs doivent se reconnecter. Les [assistants](../administration/assistants.md) perdent leur accès : chaque administrateur doit autoriser les siens de nouveau.
