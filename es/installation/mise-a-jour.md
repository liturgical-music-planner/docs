# Actualización

1. Lea las [novedades](../nouveautes.md) de la versión que quiere instalar.
2. Haga una copia de seguridad con `docker compose exec -T app python manage.py backup`. Las [copias de seguridad](sauvegardes.md) deben haberse configurado antes en Ajustes › Copias de seguridad. Anote el nombre del archivo que se muestra y el número de versión actual.
3. En `compose.yaml`, cambie el número de versión de la imagen (línea `image: ghcr.io/liturgical-music-planner/lmp:…`).
4. Descargue la imagen y vuelva a arrancar:

```
docker compose pull
docker compose up -d
```

La base de datos se migra al arrancar. Compruebe después Ajustes › Vista general.

## Pasar de la 0.1 a la 0.2.0

> 0.2.0: los comandos tienen nombres en inglés; modifique las tareas programadas que llamen a los nombres antiguos.

| Antiguo | Nuevo |
| --- | --- |
| `sauvegarder` | `backup` |
| `--si-due` | `--if-due` |
| `--demarrage` | `--startup` |
| `--nouvelle-phrase` | `--new-passphrase` |
| `restaurer` | `restore` |
| `--emplacement` | `--destination` |
| `creer_responsable` | `create_admin` |
| `--prenom` | `--first-name` |
| `--nom` | `--last-name` |
| `--retirer-double-auth` | `--remove-two-factor` |
| `effacer_donnees` | `erase_data` |
| `doublons_email` | `duplicate_emails` |

En el paso 3, sustituya todo el archivo `compose.yaml` por el de la 0.2.0, y no solo el número de versión. Conserve su archivo `.env`: no lo sustituya por un archivo generado. Si había modificado `compose.yaml`, traslade sus cambios.

- Las variables `SMTP_*` y `FUSEAU` se copian en la base de datos en el primer arranque y después se ignoran. Compruebe después Ajustes › Servidor de correo y Ajustes › Idioma y calendario.
- Solo se [acepta](configuration.md#dominio-aceptado) el dominio de `URL_PUBLIQUE`. Una conexión por `localhost`, por la dirección IP o por otro nombre da un error 400. Antes de actualizar, compruebe `URL_PUBLIQUE`, `DOMAINE` con el proxy incluido, o la [transmisión del encabezado `Host`](proxy-https.md#su-propio-proxy) por su proxy.
- Las [copias de seguridad](sauvegardes.md) se envían ahora sin necesidad de visitas. El destino actual pasa a ser una ubicación, sin volver a introducir nada. Una antigua línea de `crontab` `backup --if-due` ha dejado de ser necesaria.
- El servicio `app` tiene un control de salud, visible con `docker compose ps`.
- La opción [celebraciones en varios idiomas](../administration/reglages.md#idiomas-de-las-celebraciones) queda marcada.
- Si la gestión de los órganos ha introducido reservas para un nombre escrito a mano, el borrado automático de las solicitudes de órgano se detiene. Revise la lista «Se borrarán próximamente» y actívelo de nuevo en Ajustes › Datos personales.
- El campo **oficio AELF** se rellena para los tipos de celebración cuyo nombre empieza por misa, laudes, vísperas, completas… Compruébelo.
- Para el salmo y la aclamación, configure «retoma la partitura de» en el momento.
- El servidor debe poder llegar a `api.aelf.org` (lecturas y calendario) y a GitHub (búsqueda de versiones nuevas).

## Volver a la versión anterior

Volver a poner el número antiguo no basta, porque la estructura de la base de datos puede haber cambiado. También hay que restaurar la copia del paso 2; los datos introducidos desde entonces se pierden. Vuelva a poner el número antiguo en `compose.yaml` y después:

```
docker compose pull
docker compose stop app
docker compose run --rm app python manage.py restore lmp-AAAAMMJJ-HHMMSS.sauvegarde
docker compose up -d
```

El comando pide que escriba `RESTAURER` y después la frase secreta (véase [Restaurar](sauvegardes.md#restaurar)). Si la aplicación indica después que los envíos están suspendidos, [reanúdelos](sauvegardes.md#reanudar-los-envíos).

*Traducción automática, correcciones bienvenidas.*
