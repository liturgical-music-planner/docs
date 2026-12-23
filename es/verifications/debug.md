# Modo de depuración activo

Gravedad: error.

## Qué significa

La variable `DEBUG` vale `1`: las páginas de error muestran el código y los ajustes.

## Cómo corregirlo

El `compose.yaml` incluido no transmite esta variable: se ha añadido. Quite la línea `DEBUG` de `compose.yaml` (y de `.env` si está allí). Aplíquelo con `docker compose up -d`.
