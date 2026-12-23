# Contraseña de la base de datos demasiado corta

Gravedad: advertencia.

## Qué significa

La contraseña de PostgreSQL tiene menos de 16 caracteres.

## Cómo corregirlo

1. Cámbiela en la base de datos: `docker compose exec base psql -U lmp -d lmp`, después `\password lmp` y después `\q`.
2. Copie el mismo valor en `BASE_MDP` del archivo `.env`.
3. `docker compose up -d`
