# Contraseña del correo todavía en el archivo .env

Gravedad: advertencia.

## Qué significa

La variable `SMTP_MDP` sigue rellena aunque el servidor de correo está guardado en la aplicación. Las variables `SMTP_*` se recogieron una sola vez y después se ignoran: la contraseña queda sin cifrar para nada.

## Cómo corregirlo

Compruebe los valores en Ajustes › Servidor de correo, quite las líneas `SMTP_*` del archivo `.env` y ejecute `docker compose up -d` para reiniciar la aplicación.
