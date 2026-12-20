# HTTPS non reconnu

Gravité : erreur.

## Ce que cela signifie

`URL_PUBLIQUE` est en https, mais la requête arrive à l'application en http.

## Comment corriger

Le proxy doit transmettre l'en-tête `X-Forwarded-Proto` (voir [Proxy HTTPS](../installation/proxy-https.md)). Vérifiez aussi que vous n'accédez pas directement au port de l'application.
