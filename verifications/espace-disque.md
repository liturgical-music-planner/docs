# Moins de 1 Go libre

Gravité : avertissement.

## Ce que cela signifie

Le disque qui contient les fichiers envoyés est presque plein.

## Comment corriger

Libérez de la place ou agrandissez le disque. `df -h` montre l'occupation ; `docker image prune` retire les images Docker inutilisées sans étiquette. Ne supprimez pas les volumes Docker : ils contiennent vos données.
