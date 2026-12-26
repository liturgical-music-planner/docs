# Instalar con Docker Compose

## 1. Preparar los archivos

Abra el [generador](https://setup.liturgicalmusicplanner.org/) (en francés). Los archivos se calculan en el navegador, no se envía ningún dato.

| Campo | Función |
| --- | --- |
| Adresse publique (dirección pública) | dirección del sitio, sin ruta, por ejemplo `https://lmp.exemple.org` |
| HTTPS automatique (HTTPS automático) | activa el proxy incluido; la dirección debe empezar por `https://`, sin puerto |
| Écoute de l'application (Réglages avancés) (escucha de la aplicación, ajustes avanzados) | `dirección:puerto` en el servidor, `127.0.0.1:8000` de forma predeterminada |

Haga clic en «Générer les fichiers» (generar los archivos), después descargue `compose.yaml` y `.env` y colóquelos en una misma carpeta. Si el navegador ha cambiado el nombre de `.env`, vuelva a ponérselo.

`.env` contiene la contraseña de la base de datos (`BASE_MDP`) y la clave secreta (`CLE_SECRETE`), generadas al azar. Conserve una copia en un lugar seguro. En una instancia existente, no sustituya nunca estos dos valores.

## 2. Arrancar

```
docker compose up -d
```

La base de datos se inicializa al arrancar.

### Cuentas de la base de datos

En una instalación nueva, la aplicación usa la cuenta PostgreSQL `lmp`, sin permiso de administración. Para administrar PostgreSQL:

```
docker compose exec base psql -U postgres
```

La cuenta `postgres` no tiene contraseña. Solo sirve desde el contenedor `base`.

Una actualización no pide nada y no cambia las cuentas de una instalación existente. Esta solo obtiene la cuenta sin permisos de administración si [restaura su copia de seguridad](sauvegardes.md#desde-el-navegador-en-una-instancia-nueva) en una instalación nueva.

## 3. Seguir el asistente de instalación

Abra la dirección indicada en `URL_PUBLIQUE`. Solo se [acepta](configuration.md#dominio-aceptado) este dominio. Mientras no exista ninguna cuenta, cualquier página lleva al asistente.

```{warning}
El token de instalación equivale a un acceso al servidor. No lo comparta nunca.
```

El asistente hace una pregunta por pantalla. Primero propone «Instalación nueva» o «[Restaurar una copia de seguridad](sauvegardes.md#desde-el-navegador-en-una-instancia-nueva)» y después pide el token: el valor de `JETON_INSTALLATION` en `.env` (el generador lo crea y lo muestra) o, si está vacío, el token que muestra:

```
docker compose logs app
```

Para una instalación nueva, pide a continuación:

1. su nombre y sus apellidos;
2. su dirección de correo;
3. su contraseña. La cuenta de administrador, que dispone de todos los permisos, se crea en este paso;
4. el nombre de la organización;
5. el idioma;
6. la zona horaria.

En la última pantalla, «Configurar la instancia» abre el [asistente de configuración](../administration/reglages.md#asistente-de-configuración). «Más tarde» lleva al inicio. El servidor de correo y el calendario litúrgico se configuran en el asistente de configuración o en los ajustes.

Después de crear la cuenta, el asistente de instalación responde 404 a cualquier otra persona. Si lo interrumpe, termine los ajustes en el menú Ajustes.

## 4. Comprobar

Conéctese y abra Ajustes › Vista general. Cada advertencia tiene su [página de explicación](../verifications/index.md). El botón «Probar los envíos» prueba el correo y la ubicación de las copias de seguridad. Configure después las [copias de seguridad](sauvegardes.md).

## Ningún administrador puede conectarse

Como recurso, el comando [`create_admin`](commandes.md#create_admin), ejecutado en el servidor, convierte una cuenta en administradora o crea una.
