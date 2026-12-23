# pg_dump ausente o demasiado antiguo

Gravedad: error.

## Qué significa

`pg_dump` no está o es más antiguo que el servidor PostgreSQL. No es posible ninguna copia de seguridad.

## Cómo corregirlo

Mantenga el servicio `base` en la versión de PostgreSQL prevista por el `compose.yaml` publicado. Con la imagen publicada: `docker compose pull` y después `docker compose up -d`. Si ha construido usted la imagen: reconstrúyala con un cliente PostgreSQL al menos igual de reciente.
