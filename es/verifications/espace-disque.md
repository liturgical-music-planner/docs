# Menos de 1 GB libre

Gravedad: advertencia.

## Qué significa

El disco que contiene los archivos enviados está casi lleno.

## Cómo corregirlo

Libere espacio o amplíe el disco. `df -h` muestra la ocupación; `docker image prune` elimina las imágenes Docker sin usar y sin etiqueta. No suprima los volúmenes Docker: contienen sus datos.
