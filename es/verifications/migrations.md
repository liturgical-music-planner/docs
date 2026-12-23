# Base de datos sin actualizar

Gravedad: error.

## Qué significa

Hay migraciones de la base de datos sin aplicar.

## Cómo corregirlo

Se aplican al arrancar: reinicie la aplicación con `docker compose restart app`. Si no basta, ejecute `docker compose exec app python manage.py migrate` y consulte `docker compose logs app`.
