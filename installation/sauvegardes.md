# Sauvegardes et restauration

Une sauvegarde contient la base (sans les sessions de connexion) et les fichiers envoyés, chiffrés par une phrase secrète. Elle ne contient pas le fichier `.env`, à conserver à part.

```{warning}
La phrase secrète n'est pas conservée par l'application. Sans elle, les sauvegardes sont illisibles. Notez-la hors du serveur.
```

## Configurer

Dans Réglages › Sauvegardes (administrateurs) :

1. Choisissez la destination : un dossier du serveur (volume `sauvegardes`) ou un dossier Nextcloud/WebDAV en https.
2. Réglez la fréquence et la durée de conservation en jours (0 : tout garder).
3. Saisissez la phrase secrète (12 caractères au moins). La première sauvegarde suit.

Après un changement de phrase, les anciennes sauvegardes sont effacées dès qu'une nouvelle a réussi.

Un dossier du serveur ne protège pas d'une panne de celui-ci. Copiez son contenu ailleurs (`docker compose cp app:/sauvegardes ./copie`) ou utilisez Nextcloud.

## Quand elles partent

La sauvegarde est lancée à la première visite du jour, selon la fréquence réglée. Pour une heure fixe, ajoutez à la crontab du serveur, depuis le dossier de `compose.yaml` :

```
docker compose exec -T app python manage.py sauvegarder --si-due
```

Sans `--si-due`, la sauvegarde est faite immédiatement. En cas d'échec, les administrateurs sont prévenus dans l'application et, si les e-mails sont configurés, par e-mail.

## Restaurer

La restauration remplace toute la base et tous les fichiers. La commande demande de taper `RESTAURER`, puis la phrase secrète.

1. Arrêtez l'application, en laissant la base démarrée : `docker compose stop app`
2. Listez les sauvegardes de la destination configurée : `docker compose run --rm app python manage.py restaurer`
3. Restaurez : `docker compose run --rm app python manage.py restaurer lmp-AAAAMMJJ-HHMMSS.sauvegarde`
4. Relancez : `docker compose up -d`

## Sur un serveur neuf

1. Installez Docker et récupérez `compose.yaml`.
2. Recopiez l'ancien `.env`. À défaut, créez-en un avec le générateur ; il faudra alors ressaisir le mot de passe Nextcloud et la phrase dans les réglages, et reconfigurer les seconds facteurs.
3. Placez la sauvegarde (depuis Nextcloud ou votre copie) dans un dossier lisible par tous, par exemple `./recup` (`chmod -R a+rX recup`).
4. Lancez :

```
docker compose pull
docker compose up -d base
docker compose run --rm -v "$PWD/recup:/recup:ro" app python manage.py restaurer /recup/lmp-AAAAMMJJ-HHMMSS.sauvegarde
docker compose up -d
```

## Après une restauration

L'effacement automatique des données est relancé. Refaites les anonymisations et effacements manuels postérieurs à la date de la sauvegarde. Tous les utilisateurs doivent se reconnecter.
