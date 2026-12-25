# Installer avec Docker Compose

## 1. Préparer les fichiers

Ouvrez le [générateur](https://setup.liturgicalmusicplanner.org/). Les fichiers sont calculés dans le navigateur, aucune donnée n'est envoyée.

| Champ | Rôle |
| --- | --- |
| Adresse publique | adresse du site, sans chemin, par exemple `https://lmp.exemple.org` |
| HTTPS automatique | active le proxy fourni ; l'adresse doit commencer par `https://`, sans port |
| Écoute de l'application (Réglages avancés) | `adresse:port` sur le serveur, `127.0.0.1:8000` par défaut |
Cliquez sur « Générer les fichiers », puis téléchargez `compose.yaml` et `.env` et placez-les dans un même dossier. Si le navigateur a renommé `.env`, redonnez-lui ce nom.

`.env` contient le mot de passe de la base (`BASE_MDP`) et la clé secrète (`CLE_SECRETE`), tirés au hasard. Conservez-en une copie en lieu sûr. Sur une instance existante, ne remplacez jamais ces deux valeurs.

## 2. Démarrer

```
docker compose up -d
```

La base de données est initialisée au démarrage.

### Comptes de la base de données

Sur une nouvelle installation, l'application utilise le compte PostgreSQL `lmp`, sans droit d'administration. Pour administrer PostgreSQL :

```
docker compose exec base psql -U postgres
```

Le compte `postgres` n'a pas de mot de passe. Il ne sert que depuis le conteneur `base`.

Une mise à jour ne demande rien et ne change pas les comptes d'une installation existante. Celle-ci n'obtient le compte sans droits d'administration que si vous [restaurez sa sauvegarde](sauvegardes.md#depuis-le-navigateur-sur-une-instance-neuve) sur une installation neuve.

## 3. Suivre l'assistant d'installation

Ouvrez l'adresse indiquée dans `URL_PUBLIQUE`. Seul ce domaine est [accepté](configuration.md#domaine-accepté). Tant qu'aucun compte n'existe, toute page mène à l'assistant.

Il demande d'abord le jeton d'installation : la valeur de `JETON_INSTALLATION` dans `.env` (le générateur la crée et l'affiche) ou, si elle est vide, le jeton affiché par :

```
docker compose logs app
```

```{warning}
Le jeton d'installation vaut un accès au serveur. Ne le partagez jamais.
```

L'assistant pose une question par écran. Il propose d'abord « Nouvelle installation » ou « [Restaurer une sauvegarde](sauvegardes.md#depuis-le-navigateur-sur-une-instance-neuve) », puis demande le jeton.

Pour une nouvelle installation, il demande ensuite :

1. votre prénom et votre nom ;
2. votre adresse e-mail ;
3. votre mot de passe. Le compte administrateur, qui dispose de tous les droits, est créé à cette étape ;
4. le nom de l'organisation ;
5. la langue ;
6. le fuseau horaire.

Au dernier écran, « Configurer l'instance » ouvre l'[assistant de configuration](../administration/reglages.md#assistant-de-configuration). « Plus tard » mène à l'accueil. Le serveur d'e-mails et le calendrier liturgique se règlent dans l'assistant de configuration ou dans les réglages.

Après la création du compte, l'assistant d'installation répond 404 à toute autre personne. Si vous l'interrompez, terminez les réglages dans le menu Réglages.

## 4. Vérifier

Connectez-vous et ouvrez Réglages › Vue d'ensemble. Chaque avertissement a sa [page d'explication](../verifications/index.md). Le bouton « Tester les envois » essaie l'e-mail et la destination des sauvegardes. Configurez ensuite les [sauvegardes](sauvegardes.md).

## Plus aucun administrateur joignable

En secours, la commande [`create_admin`](commandes.md#create_admin), lancée sur le serveur, rend un compte administrateur ou en crée un.
