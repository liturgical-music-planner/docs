# Clave secreta demasiado corta

Gravedad: error.

## Qué significa

`CLE_SECRETE` tiene menos de 50 caracteres.

## Cómo corregirlo

Defina en `.env` un valor aleatorio largo, por ejemplo el resultado de `openssl rand -hex 32`. Aplíquelo con `docker compose up -d`.

```{warning}
Cambiar la clave desconecta a todos los usuarios y vuelve ilegibles los secretos guardados (autenticación en dos pasos, contraseña del servidor de correo, contraseña del destino y frase secreta de las copias de seguridad), que hay que volver a introducir.
```

Para un administrador bloqueado: `docker compose exec app python manage.py create_admin son@email --remove-two-factor`.
