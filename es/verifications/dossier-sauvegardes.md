# Carpeta de copias de seguridad sin permiso de escritura

Gravedad: error.

## Qué significa

La aplicación no puede escribir en `/sauvegardes`: la ubicación «Carpeta del servidor» no funciona.

## Cómo corregirlo

Compruebe que el volumen está bien montado y pertenece al usuario `app` del contenedor: `docker compose exec -u root app chown -R app /sauvegardes`.
