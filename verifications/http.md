# Site servi sans chiffrement (http)

Gravité : erreur.

## Ce que cela signifie

`URL_PUBLIQUE` commence par `http://` : mots de passe et données circulent en clair.

## Comment corriger

Mettez en place le HTTPS (voir [Proxy HTTPS](../installation/proxy-https.md)), puis une adresse en `https://` dans `URL_PUBLIQUE`. Appliquez avec `docker compose up -d`.
