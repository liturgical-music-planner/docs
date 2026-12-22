# Mise à jour

1. Lisez les [nouveautés](../nouveautes.md) de la version visée.
2. Faites une sauvegarde avec `docker compose exec -T app python manage.py sauvegarder`. Les [sauvegardes](sauvegardes.md) doivent avoir été configurées dans Réglages › Sauvegardes. Notez le nom du fichier affiché et le numéro de version actuel.
3. Dans `compose.yaml`, modifiez le numéro de version de l'image (ligne `image: ghcr.io/liturgical-music-planner/lmp:…`).
4. Téléchargez l'image et relancez :

```
docker compose pull
docker compose up -d
```

La base de données est migrée au démarrage. Vérifiez ensuite Réglages › Vue d'ensemble.

## Passer de la 0.1 à la 0.2.0

À l'étape 3, remplacez tout le fichier `compose.yaml` par celui de la 0.2.0, et pas seulement le numéro de version. Gardez votre fichier `.env` : ne le remplacez pas par un fichier généré. Si vous avez modifié `compose.yaml`, reportez vos modifications.

- Les variables `SMTP_*` et `FUSEAU` sont copiées en base au premier démarrage, puis ignorées. Vérifiez ensuite Réglages › Serveur d'e-mails et Réglages › Général.
- Seul le domaine de `URL_PUBLIQUE` est [accepté](configuration.md#domaine-accepté). Une connexion par `localhost`, par l'adresse IP ou par un autre nom donne une erreur 400. Avant la mise à jour, vérifiez `URL_PUBLIQUE`, `DOMAINE` avec le proxy fourni, ou la [transmission de l'en-tête `Host`](proxy-https.md#votre-propre-proxy) par votre proxy.
- Les [sauvegardes](sauvegardes.md) partent désormais sans visite. La destination actuelle devient un emplacement, sans ressaisie. Une ancienne ligne de `crontab` `sauvegarder --si-due` est devenue inutile.
- Le service `app` a un contrôle de santé, visible avec `docker compose ps`.

## Revenir à la version précédente

Remettre l'ancien numéro ne suffit pas, la structure de la base a pu changer. Il faut aussi restaurer la sauvegarde de l'étape 2 ; les données saisies depuis sont perdues. Remettez l'ancien numéro dans `compose.yaml`, puis :

```
docker compose pull
docker compose stop app
docker compose run --rm app python manage.py restaurer lmp-AAAAMMJJ-HHMMSS.sauvegarde
docker compose up -d
```

La commande demande de taper `RESTAURER`, puis la phrase secrète (voir [Restaurer](sauvegardes.md#restaurer)). Si l'application affiche ensuite que les envois sont suspendus, [reprenez-les](sauvegardes.md#reprendre-les-envois).
