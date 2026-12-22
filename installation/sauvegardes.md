# Sauvegardes et restauration

Une sauvegarde contient la base (sans les sessions de connexion) et les fichiers envoyés, chiffrés par une phrase secrète. Elle ne contient pas le fichier `.env`, à conserver à part.

```{warning}
La phrase secrète n'est pas conservée par l'application. Sans elle, les sauvegardes sont illisibles. Notez-la hors du serveur.
```

## Configurer

Dans Réglages › Sauvegardes (administrateurs), bouton « Configurer les sauvegardes » puis « Ajouter un emplacement » :

1. Choisissez l'emplacement.
2. Remplissez ses champs. L'application écrit puis efface un fichier d'essai ; rien n'est enregistré si l'essai échoue.
3. Définissez la phrase secrète (12 caractères au moins), demandée une seule fois. La première sauvegarde suit.

| Emplacement | À fournir |
| --- | --- |
| Dossier du serveur | la durée de conservation seulement |
| Nextcloud | l'adresse de votre Nextcloud, puis connectez-vous sur sa page et revenez cliquer sur « J'ai autorisé, vérifier » |
| WebDAV | l'adresse du dossier, l'identifiant et le mot de passe |

Vous pouvez en ajouter un de chaque sorte : chaque sauvegarde est envoyée à tous. La fréquence est commune, la durée de conservation (0 : tout garder) se règle par emplacement. Un échec sur l'un n'empêche pas les autres.

Avec Nextcloud, aucun mot de passe n'est saisi dans l'application. Les sauvegardes vont dans le dossier `musique-liturgique-<domaine>`, où `<domaine>` est celui de votre site, suivi du port s'il y en a un (`exemple.org-8443`).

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

Ce dossier ne protège pas d'une panne du serveur. Copiez son contenu ailleurs ou ajoutez un emplacement Nextcloud ou WebDAV.

## Quand elles partent

L'application vérifie chaque heure si une sauvegarde est due, même sans aucune visite, selon la fréquence réglée. Rien à programmer sur le serveur.

Après un échec, l'emplacement est réessayé au bout de 6 heures ; les administrateurs sont prévenus au plus une fois par jour, dans l'application et, si les e-mails sont configurés, par e-mail.

Pour une sauvegarde immédiate : « Sauvegarder maintenant », ou `docker compose exec -T app python manage.py sauvegarder`.

## Restaurer

```{warning}
Ne restaurez que vos propres sauvegardes : leur contenu remplace toute la base, comptes administrateurs compris.
```

La restauration remplace toute la base et tous les fichiers. Elle demande de taper `RESTAURER`, puis la phrase secrète : lancez-la dans un terminal, sans l'option `-T`. Prévoyez assez de place libre sur le serveur : la sauvegarde y est décompressée pendant que les anciens fichiers sont encore gardés.

1. Arrêtez l'application, en laissant la base démarrée : `docker compose stop app`
2. Listez les sauvegardes : `docker compose run --rm app python manage.py restaurer`. Chaque ligne indique où elle se trouve, par exemple `lmp-AAAAMMJJ-HHMMSS.sauvegarde  (local, webdav)`.
3. Restaurez : `docker compose run --rm app python manage.py restaurer lmp-AAAAMMJJ-HHMMSS.sauvegarde`. Pour choisir où la prendre, ajoutez `--emplacement local`, `nextcloud` ou `webdav`.
4. Relancez : `docker compose up -d`

Si la restauration est interrompue, laissez `app` arrêtée et relancez la commande affichée. Les fichiers d'avant sont gardés dans un dossier `.restauration-anciens-…`. La sauvegarde prise dans un emplacement est gardée, toujours chiffrée, dans `.restauration-archive`. Les deux sont effacés après la réussite. D'ici là, aucune sauvegarde n'est faite.

Les emplacements et la phrase secrète redeviennent ceux de la date de la sauvegarde : vérifiez-les ensuite dans Réglages › Sauvegardes.

## Sur un serveur neuf

1. Installez Docker et récupérez `compose.yaml`.
2. Recopiez l'ancien `.env`. À défaut, créez-en un avec le générateur ; il faudra alors reconnecter Nextcloud ou ressaisir le mot de passe WebDAV, redéfinir la phrase dans les réglages, et reconfigurer les seconds facteurs.
3. Placez la sauvegarde (depuis Nextcloud ou votre copie) dans un dossier lisible par tous, par exemple `./recup` (`chmod -R a+rX recup`).
4. Lancez :

```
docker compose pull
docker compose up -d base
docker compose run --rm -v "$PWD/recup:/recup:ro" app python manage.py restaurer /recup/lmp-AAAAMMJJ-HHMMSS.sauvegarde
docker compose up -d
```

## Sur une copie d'essai

Une copie restaurée reprend les emplacements de la vraie instance. Dès la première connexion, ou au bout d'une heure, elle peut y écrire ses propres sauvegardes et effacer les anciennes.

Après la restauration, **avant** `docker compose up -d`, coupez les emplacements distants dans la base de la copie :

```
docker compose run --rm app python manage.py shell -c "from socle.models import EmplacementSauvegarde as E; E.objects.exclude(mode='local').delete()"
```

```{warning}
N'utilisez ni « Retirer » ni la reconnexion à Nextcloud dans les réglages de la copie : elle partage l'accès de la vraie instance, qui serait révoqué. Si c'est arrivé, reconnectez Nextcloud depuis la vraie instance.
```

Donnez aussi à la copie son propre dossier de sauvegardes (`DOSSIER_HOTE_SAUVEGARDES`) si elle est sur le même serveur.

## Après une restauration

L'effacement automatique des données est relancé. Refaites les anonymisations et effacements manuels postérieurs à la date de la sauvegarde. Tous les utilisateurs doivent se reconnecter.
