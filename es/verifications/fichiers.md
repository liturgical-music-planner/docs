# Carpeta de archivos sin permiso de escritura

Gravedad: error.

## Qué significa

La aplicación no puede escribir en `/fichiers`: no funciona ningún envío de archivos.

## Cómo corregirlo

Compruebe que el volumen está bien montado y pertenece al usuario `app` del contenedor: `docker compose exec -u root app chown -R app /fichiers`.
