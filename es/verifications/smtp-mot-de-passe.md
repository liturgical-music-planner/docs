# Contraseña del servidor de correo ilegible

Gravedad: error.

## Qué significa

La contraseña guardada ya no se puede descifrar, porque la clave secreta (`CLE_SECRETE`) ha cambiado desde que se guardó. Es posible que los correos dejen de enviarse.

## Cómo corregirlo

Vuelva a escribir la contraseña en Ajustes › Servidor de correo y guarde. También puede volver a poner el valor anterior de `CLE_SECRETE` en `.env` y ejecutar `docker compose up -d`.
