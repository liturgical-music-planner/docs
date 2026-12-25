# Configuración

El archivo `.env`, junto a `compose.yaml`, contiene los ajustes necesarios para el arranque. Aplique los cambios con `docker compose up -d`. Solo surten efecto las variables que `compose.yaml` transmite a la aplicación. Los demás ajustes (organización, zona horaria, servidor de correo, autenticación en dos pasos, conservación de datos, copias de seguridad) se hacen en la aplicación, menú Ajustes.

## Imprescindibles

| Variable | Valor predeterminado | Función |
| --- | --- | --- |
| `CLE_SECRETE` | ninguno (obligatoria) | secreto de la aplicación, 50 caracteres como mínimo |
| `BASE_MDP` | ninguno (obligatoria) | contraseña de la base de datos, 16 caracteres como mínimo |
| `URL_PUBLIQUE` | `http://localhost:8000` | dirección del sitio, usada en los correos y los códigos QR; solo se acepta su dominio |

Guarde una copia de `CLE_SECRETE` en un lugar seguro, separada de las copias de seguridad: estas no la contienen, y es útil para [restaurar en un servidor nuevo](sauvegardes.md#en-un-servidor-nuevo). Cifra los secretos de la autenticación en dos pasos, así como la contraseña del servidor de correo, los accesos a las ubicaciones de las copias y la frase secreta de las copias guardados en los ajustes. Si se pierde o se cambia, todos los usuarios se desconectan y hay que volver a introducir esos secretos.

## Copias de seguridad

| Variable | Valor predeterminado | Función |
| --- | --- | --- |
| `DOSSIER_HOTE_SAUVEGARDES` | vacía (volumen `sauvegardes`) | [carpeta del servidor](sauvegardes.md#carpeta-del-servidor) que recibe las copias; ruta que empieza por `/` o `./` |

## Primer arranque

| Variable | Valor predeterminado | Función |
| --- | --- | --- |
| `JETON_INSTALLATION` | vacía | token que pide el [asistente de instalación](docker-compose.md). Vacía: la aplicación calcula uno y lo muestra en `docker compose logs app` |

## Dominio aceptado

La aplicación solo responde a las peticiones dirigidas al dominio de `URL_PUBLIQUE`. Cualquier otro nombre, incluidos `localhost` o la dirección IP del servidor, recibe un error 400, salvo si `URL_PUBLIQUE` lo designa. Con el valor predeterminado, abra `http://localhost:8000` y no `http://127.0.0.1:8000`.

## Red y HTTPS

| Variable | Valor predeterminado | Función |
| --- | --- | --- |
| `ECOUTE` | `127.0.0.1:8000` | dirección y puerto en los que escucha la aplicación en el servidor |
| `COMPOSE_PROFILES` | vacía | `https`: arranca el proxy HTTPS incluido |
| `DOMAINE` | `localhost` | nombre de dominio del proxy incluido, idéntico al de `URL_PUBLIQUE` |
| `PROXYS_DE_CONFIANCE` | 1 si `URL_PUBLIQUE` está en https, si no 0 | número de proxys delante de la aplicación |
| `HSTS` | desactivado | duración en segundos durante la cual el navegador solo acepta HTTPS |
| `REDIRIGER_HTTPS` | desactivado | `1`: la aplicación redirige HTTP a HTTPS (inútil con el proxy incluido) |
| `CSP` | bloqueante | `signaler`: la política de contenido solo avisa en la consola del navegador. Reservado para el caso en que una pantalla deje de funcionar, que debe notificarse como anomalía. `appliquer` no tiene efecto |

`HSTS` y `REDIRIGER_HTTPS` solo actúan si `URL_PUBLIQUE` empieza por `https://`. Empiece por `HSTS=3600`, porque los navegadores que han recibido el encabezado lo conservan durante la duración anunciada. Con el HTTPS automático, el generador escribe `HSTS=31536000` (un año).

Deje `ECOUTE` en `127.0.0.1`. Con otra dirección, el puerto de la aplicación es accesible desde el exterior y un visitante puede falsificar su dirección IP. En ese caso, limite este puerto a su proxy con un cortafuegos o, sin proxy, defina `PROXYS_DE_CONFIANCE=0`.

## Variables heredadas de la 0.1

`SMTP_HOTE`, `SMTP_PORT`, `SMTP_UTILISATEUR`, `SMTP_MDP`, `SMTP_EXPEDITEUR` y `FUSEAU` se copian en la base de datos una sola vez, en el primer arranque, y después se ignoran. El generador no pide ni el servidor de correo ni la zona horaria. Si su `.env` ya contiene estas variables, se recogen durante la [actualización](mise-a-jour.md). El servidor de correo se configura en Ajustes › Servidor de correo, y la zona horaria en Ajustes › Idioma y calendario. `compose.yaml` sigue transmitiendo estas variables durante la 0.2.0.

## Introducción de los valores

El generador escribe los valores entre comillas y escapa `\`, `"` y `$` con una barra invertida. Si escribe a mano, ponga entre comillas simples todo valor que contenga `$` o `#`.

*Traducción automática, correcciones bienvenidas.*
