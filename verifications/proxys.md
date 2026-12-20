# Nombre de proxys incohérent

Gravité : avertissement.

## Ce que cela signifie

`PROXYS_DE_CONFIANCE` ne correspond pas aux proxys traversés par la requête :

- un proxy est présent mais la valeur est 0 : tous les visiteurs partagent la même limite d'essais ;
- il y a plus de proxys que la valeur réglée ;
- un proxy est attendu mais l'en-tête `X-Forwarded-For` manque.

## Comment corriger

Réglez dans `.env` le nombre réel de proxys (1 avec le proxy fourni, 2 avec un CDN devant, 0 sans proxy), ou faites transmettre `X-Forwarded-For` par votre proxy. Appliquez avec `docker compose up -d`.
