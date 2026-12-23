# HTTPS no reconocido

Gravedad: error.

## Qué significa

`URL_PUBLIQUE` está en https, pero la petición llega a la aplicación en http.

## Cómo corregirlo

El proxy debe transmitir el encabezado `X-Forwarded-Proto` (véase [Proxy HTTPS](../installation/proxy-https.md)). Compruebe también que no está accediendo directamente al puerto de la aplicación.
