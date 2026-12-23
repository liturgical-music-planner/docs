# Política de seguridad de contenido no bloqueante

Gravedad: advertencia.

## Qué significa

`CSP=signaler` está presente en `.env`. Los contenidos prohibidos por la política de seguridad (`Content-Security-Policy`) se señalan en la consola del navegador, pero no se bloquean. De forma predeterminada, se bloquean.

## Cómo corregirlo

Quite `CSP=signaler` de `.env`. Aplíquelo con `docker compose up -d`. Si una pantalla deja de funcionar con la política bloqueante, notifíquelo como anomalía.
