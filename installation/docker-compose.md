# Installer avec Docker Compose

## 1. Préparer les fichiers

Ouvrez le [générateur](https://setup.liturgicalmusicplanner.org/). Les fichiers sont calculés dans le navigateur, aucune donnée n'est envoyée.

| Champ | Rôle |
| --- | --- |
| Adresse publique | adresse du site, sans chemin, par exemple `https://lmp.exemple.org` |
| HTTPS automatique | active le proxy fourni ; l'adresse doit commencer par `https://`, sans port |
| E-mails | facultatif : Serveur SMTP, Port, Identifiant, Mot de passe, Adresse d'expéditeur |
| Écoute de l'application (Réglages avancés) | `adresse:port` sur le serveur, `127.0.0.1:8000` par défaut |
| Fuseau horaire (Réglages avancés) | proposé d'après le navigateur |

Cliquez sur « Générer les fichiers », puis téléchargez `compose.yaml` et `.env` et placez-les dans un même dossier. Si le navigateur a renommé `.env`, redonnez-lui ce nom.

`.env` contient le mot de passe de la base (`BASE_MDP`) et la clé secrète (`CLE_SECRETE`), tirés au hasard. Conservez-en une copie en lieu sûr. Sur une instance existante, ne remplacez jamais ces deux valeurs.

## 2. Démarrer

```
docker compose up -d
```

La base de données est initialisée au démarrage.

## 3. Créer le premier compte

```
docker compose exec app python manage.py creer_responsable votre@email
```

La commande affiche un lien, valable 3 jours, pour choisir le mot de passe. Le compte créé est administrateur et dispose de tous les droits. Les options `--prenom` et `--nom` sont facultatives.

## 4. Vérifier

Connectez-vous et ouvrez Réglages › Vue d'ensemble. Chaque avertissement a sa [page d'explication](../verifications/index.md). Le bouton « Tester les envois » essaie l'e-mail et la destination des sauvegardes. Configurez ensuite les [sauvegardes](sauvegardes.md).

## Plus aucun administrateur joignable

Relancez `creer_responsable` avec l'adresse voulue. Un compte existant devient administrateur et est réactivé, une adresse inconnue crée le compte. Si la personne a perdu son second facteur, ajoutez `--retirer-double-auth`. L'opération est inscrite au journal.

```{note}
L'accès au serveur donne tous les droits sur l'application. Réservez-le à des personnes de confiance.
```
