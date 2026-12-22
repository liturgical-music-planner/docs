# Proxy HTTPS

L'application sert du HTTP. Pour l'exposer sur Internet, placez devant elle un proxy inverse qui assure le HTTPS.

## Proxy fourni (Caddy)

Dans `.env` :

```
URL_PUBLIQUE=https://lmp.exemple.org
COMPOSE_PROFILES=https
DOMAINE=lmp.exemple.org
```

`DOMAINE` doit être le domaine de `URL_PUBLIQUE`, sinon l'application répond par une erreur 400.

Lancez `docker compose up -d`. Le certificat est obtenu et renouvelé automatiquement, les ports 80 et 443 devant être ouverts sur Internet. Pendant un redémarrage de l'application, le proxy affiche une page « Indisponible » qui se recharge seule.

Le [générateur](https://setup.liturgicalmusicplanner.org/) ajoute `HSTS=31536000`. Les navigateurs qui ont reçu cet en-tête n'utiliseront que le HTTPS pendant un an, sans retour possible.

## HSTS avec votre propre proxy

HSTS est désactivé par défaut. Une fois le HTTPS stable, activez-le [dans `.env`](../verifications/hsts.md) ou sur votre proxy.

## Votre propre proxy

Laissez `COMPOSE_PROFILES` vide et indiquez l'adresse en https dans `URL_PUBLIQUE`. Le proxy doit :

- transmettre l'en-tête `Host` avec le domaine de `URL_PUBLIQUE`, sinon l'application répond par une erreur 400 ;
- remplacer l'en-tête `X-Forwarded-Proto` (ne pas reprendre celui du visiteur) ;
- ajouter l'adresse du visiteur à `X-Forwarded-For` ;
- accepter de gros envois (un PDF peut peser 500 Mo par défaut, 1 000 Mo au plus, et plusieurs peuvent être déposés d'un coup).

Exemple nginx, à adapter et à placer dans le bloc `server` en https :

```nginx
location / {
    proxy_pass http://127.0.0.1:8000;
    proxy_set_header Host $host;
    proxy_set_header X-Forwarded-Proto $scheme;
    proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
    client_max_body_size 1100m;
}
```

Si le proxy est sur une autre machine, modifiez `ECOUTE` pour qu'il puisse joindre l'application et limitez ce port au proxy avec un pare-feu. Si le port est ouvert sans proxy devant, définissez `PROXYS_DE_CONFIANCE=0`.

## Nombre de proxys

La connexion, le mot de passe oublié et les pages publiques limitent le nombre d'essais par adresse IP. `PROXYS_DE_CONFIANCE` indique combien de proxys croire pour déterminer cette adresse, par exemple 2 si un CDN ou un second proxy précède le premier.

- Valeur trop petite : tous les visiteurs partagent la même limite.
- Valeur trop grande, ou port de l'application ouvert à Internet à côté du proxy : un visiteur peut falsifier son adresse.
