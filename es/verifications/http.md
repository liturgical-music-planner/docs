# Sitio servido sin cifrado (http)

Gravedad: error.

## Qué significa

`URL_PUBLIQUE` empieza por `http://`: las contraseñas y los datos circulan sin cifrar.

## Cómo corregirlo

Ponga en marcha HTTPS (véase [Proxy HTTPS](../installation/proxy-https.md)) y después una dirección en `https://` en `URL_PUBLIQUE`. Aplíquelo con `docker compose up -d`.
