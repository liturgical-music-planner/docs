# Administrer depuis le serveur

Ces commandes se lancent sur le serveur, dans le dossier qui contient `compose.yaml`. L'usage courant se fait dans l'application : les commandes servent au dépannage, à la restauration et aux scripts.

Avec `docker compose exec app`, la commande s'exécute dans l'application démarrée. Avec `docker compose run --rm app`, elle s'exécute dans un conteneur temporaire, supprimé ensuite.

```{note}
L'accès au serveur donne tous les droits sur l'application. Réservez-le à des personnes de confiance.
```

| Commande | Rôle |
| --- | --- |
| [`create_admin`](#create-admin) | rendre un compte administrateur, ou en créer un |
| [`backup`](#backup) | faire une sauvegarde |
| [`restore`](#restore) | lister les sauvegardes, en restaurer une |
| [`erase_data`](#erase-data) | effacer les données personnelles arrivées à échéance |
| [`duplicate_emails`](#duplicate-emails) | lister les e-mails en double |
| [`import_calendar`](#import-calendar) | lire le calendrier d'AELF |
| [`check_version`](#check-version) | chercher une nouvelle version |
| [`demo`](#demo) | réinitialiser un site de démonstration |

(create-admin)=
## create_admin

Secours quand plus aucun administrateur ne peut se connecter. Le premier compte se crée avec l'[assistant d'installation](docker-compose.md).

```
docker compose exec app python manage.py create_admin prenom.nom@exemple.org
```

Un compte existant devient administrateur et est réactivé. Une adresse inconnue crée le compte. La commande affiche un lien d'accès, valable 3 jours. L'opération est inscrite au journal. L'assistant d'installation ne se rouvre pas.

| Option | Effet |
| --- | --- |
| `--first-name` | prénom, utilisé seulement à la création du compte |
| `--last-name` | nom, utilisé seulement à la création du compte |
| `--remove-two-factor` | retire aussi la double authentification du compte |

Tant qu'un administrateur peut se connecter, passez par la page « Utilisateurs ».

(backup)=
## backup

Fait une sauvegarde chiffrée vers chaque emplacement réglé et affiche son nom. Configurez d'abord les [sauvegardes](sauvegardes.md) dans Réglages › Sauvegardes.

```
docker compose exec -T app python manage.py backup
```

| Option | Effet |
| --- | --- |
| `--if-due` | sauvegarde seulement si la fréquence réglée le demande ; l'application la lance elle-même chaque heure |
| `--startup` | réservée au démarrage de l'application : oublie une sauvegarde coupée par un arrêt, sans en faire. Ne la lancez pas à la main |
| `--new-passphrase` | lit une nouvelle phrase secrète sur l'entrée standard, fait une sauvegarde avec elle et l'installe |

```{warning}
Avec `--new-passphrase`, chaque emplacement efface ses anciennes sauvegardes dès qu'il en a reçu une nouvelle.
```

Dans l'application, utilisez « Sauvegarder maintenant » (Réglages › Sauvegardes). La phrase secrète se change aussi dans cette page.

(restore)=
## restore

Sans argument, liste les sauvegardes. Avec le nom d'une sauvegarde ou le chemin d'un fichier, remplace la base et les fichiers envoyés par son contenu.

```{warning}
La restauration remplace toutes les données actuelles. Ce qui a été saisi depuis la sauvegarde est perdu. Arrêtez d'abord l'application et suivez la [procédure de restauration](sauvegardes.md).
```

L'application étant arrêtée, utilisez `run --rm` à la place de `exec`, dans un terminal et sans l'option `-T` :

```
docker compose stop app
docker compose run --rm app python manage.py restore
docker compose run --rm app python manage.py restore lmp-AAAAMMJJ-HHMMSS.sauvegarde
docker compose up -d
```

La commande demande de taper `RESTAURER`, puis la phrase secrète. Ensuite, les envois de sauvegardes sont [suspendus](sauvegardes.md#reprendre-les-envois). Elle lance aussi `erase_data`.

| Option | Effet |
| --- | --- |
| `--destination` | emplacement où prendre la sauvegarde : `local`, `nextcloud`, `webdav`, `kdrive`, `pcloud`, `s3`, `dropbox` ou `google` |

(erase-data)=
## erase_data

Efface les données personnelles qui ont dépassé les durées réglées dans Réglages › Données personnelles, et affiche le nombre d'éléments traités. Sans effet tant que l'aperçu n'est pas validé dans cette page.

```{warning}
L'effacement est définitif.
```

```
docker compose exec app python manage.py erase_data
```

Aucune option propre. L'application la lance elle-même une fois par jour, à la première visite d'une personne connectée. Vous n'avez normalement pas à la lancer.

(duplicate-emails)=
## duplicate_emails

Liste les adresses e-mail portées par plusieurs comptes ou extérieurs, avec les noms. Ne modifie rien. N'affiche rien s'il n'y a pas de doublon.

```
docker compose exec app python manage.py duplicate_emails
```

Aucune option propre. La page « Extérieurs » affiche le même avertissement.

(import-calendar)=
## import_calendar

Lit le calendrier d'AELF quand une période a été demandée ou qu'AELF a publié de nouveaux jours. Ne change pas le calendrier : les différences attendent votre accord dans l'application.

```
docker compose exec app python manage.py import_calendar
```

Aucune option propre. L'application la lance elle-même chaque heure. Vous n'avez normalement pas à la lancer.

(check-version)=
## check_version

Cherche sur GitHub si une version plus récente est publiée, une fois par jour au plus. N'installe rien. Sans effet si la recherche est désactivée dans Réglages › Nouvelles versions.

```
docker compose exec app python manage.py check_version
```

Aucune option propre. L'application la lance elle-même chaque heure. Vous n'avez normalement pas à la lancer.

(demo)=
## demo

Réservée à un site de démonstration. Elle recrée des données inventées, datées par rapport au jour du lancement.

```{warning}
Cette commande efface toute la base et les fichiers envoyés. Ne la lancez jamais sur votre instance.
```

```
docker compose exec app python manage.py demo
```

Aucune option propre. Elle refuse de s'exécuter si le réglage `DEMO` n'est pas activé, ou si la base contient un compte dont l'adresse ne finit pas par `@exemple.org`. Aucune page de l'application ne la remplace.
