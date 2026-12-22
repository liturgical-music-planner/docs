# Installer avec Docker Compose

## 1. Préparer les fichiers

Ouvrez le [générateur](https://setup.liturgicalmusicplanner.org/). Les fichiers sont calculés dans le navigateur, aucune donnée n'est envoyée.

| Champ | Rôle |
| --- | --- |
| Adresse publique | adresse du site, sans chemin, par exemple `https://lmp.exemple.org` |
| HTTPS automatique | active le proxy fourni ; l'adresse doit commencer par `https://`, sans port |
| E-mails | facultatif : Serveur SMTP, Port, Identifiant, Mot de passe, Adresse d'expéditeur ; repris au premier démarrage, modifiables ensuite dans Réglages |
| Écoute de l'application (Réglages avancés) | `adresse:port` sur le serveur, `127.0.0.1:8000` par défaut |
| Fuseau horaire (Réglages avancés) | proposé d'après le navigateur ; modifiable ensuite dans Réglages |

Cliquez sur « Générer les fichiers », puis téléchargez `compose.yaml` et `.env` et placez-les dans un même dossier. Si le navigateur a renommé `.env`, redonnez-lui ce nom.

`.env` contient le mot de passe de la base (`BASE_MDP`) et la clé secrète (`CLE_SECRETE`), tirés au hasard. Conservez-en une copie en lieu sûr. Sur une instance existante, ne remplacez jamais ces deux valeurs.

## 2. Démarrer

```
docker compose up -d
```

La base de données est initialisée au démarrage.

## 3. Suivre l'assistant d'installation

Ouvrez l'adresse indiquée dans `URL_PUBLIQUE`. Seul ce domaine est [accepté](configuration.md#domaine-accepté). Tant qu'aucun compte n'existe, toute page mène à l'assistant.

Il demande d'abord le jeton d'installation : la valeur de `JETON_INSTALLATION` dans `.env` (le générateur la crée et l'affiche) ou, si elle est vide, le jeton affiché par :

```
docker compose logs app
```

Étapes :

1. compte administrateur, qui dispose de tous les droits ;
2. nom de l'organisation et fuseau horaire ;
3. serveur d'e-mails, facultatif ;
4. fin.

Après la création du compte, l'assistant répond 404 à toute autre personne. Si vous l'interrompez, terminez les réglages dans le menu Réglages.

Le premier compte peut aussi être créé en ligne de commande :

```
docker compose exec app python manage.py creer_responsable votre@email
```

La commande affiche un lien, valable 3 jours, pour choisir le mot de passe. Le compte créé est administrateur. Les options `--prenom` et `--nom` sont facultatives.

## 4. Vérifier

Connectez-vous et ouvrez Réglages › Vue d'ensemble. Chaque avertissement a sa [page d'explication](../verifications/index.md). Le bouton « Tester les envois » essaie l'e-mail et la destination des sauvegardes. Configurez ensuite les [sauvegardes](sauvegardes.md).

## Plus aucun administrateur joignable

Lancez `creer_responsable` avec l'adresse voulue. Un compte existant devient administrateur et est réactivé, une adresse inconnue crée le compte. Si la personne a perdu son second facteur, ajoutez `--retirer-double-auth`. L'opération est inscrite au journal. L'assistant d'installation ne se rouvre pas.

```{note}
L'accès au serveur donne tous les droits sur l'application. Réservez-le à des personnes de confiance.
```
