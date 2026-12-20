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

## Revenir à la version précédente

Remettre l'ancien numéro ne suffit pas, la structure de la base a pu changer. Il faut aussi restaurer la sauvegarde de l'étape 2 ; les données saisies depuis sont perdues. Remettez l'ancien numéro dans `compose.yaml`, puis :

```
docker compose pull
docker compose stop app
docker compose run --rm app python manage.py restaurer lmp-AAAAMMJJ-HHMMSS.sauvegarde
docker compose up -d
```

La commande demande de taper `RESTAURER`, puis la phrase secrète (voir [Restaurer](sauvegardes.md#restaurer)).
