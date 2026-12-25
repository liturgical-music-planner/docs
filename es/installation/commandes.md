# Comandos en línea

Estos comandos se ejecutan en el servidor, en la carpeta que contiene `compose.yaml`. El uso habitual se hace en la aplicación: los comandos sirven para resolver averías, restaurar y crear scripts.

Con `docker compose exec app`, el comando se ejecuta en la aplicación en marcha. Con `docker compose run --rm app`, se ejecuta en un contenedor temporal que se suprime después.

```{note}
El acceso al servidor concede todos los permisos sobre la aplicación. Resérvelo a personas de confianza.
```

| Comando | Función |
| --- | --- |
| [`create_admin`](#create-admin) | convertir una cuenta en administradora, o crear una |
| [`backup`](#backup) | hacer una copia de seguridad |
| [`restore`](#restore) | listar las copias y restaurar una |
| [`erase_data`](#erase-data) | borrar los datos personales que han vencido |
| [`duplicate_emails`](#duplicate-emails) | listar los correos duplicados |
| [`import_calendar`](#import-calendar) | leer el calendario de AELF |
| [`check_version`](#check-version) | buscar una versión nueva |
| [`demo`](#demo) | reiniciar un sitio de demostración |

(create-admin)=
## create_admin

Recurso para cuando ningún administrador puede conectarse. La primera cuenta se crea con el [asistente de instalación](docker-compose.md).

```
docker compose exec app python manage.py create_admin prenom.nom@exemple.org
```

Una cuenta existente pasa a ser administradora y se reactiva. Una dirección desconocida crea la cuenta. El comando muestra un enlace de acceso, válido 3 días. La operación se anota en el diario. El asistente de instalación no se vuelve a abrir.

| Opción | Efecto |
| --- | --- |
| `--first-name` | nombre, usado solo al crear la cuenta |
| `--last-name` | apellido, usado solo al crear la cuenta |
| `--remove-two-factor` | retira además la autenticación en dos pasos de la cuenta |

Mientras un administrador pueda conectarse, use la página «Usuarios».

(backup)=
## backup

Hace una copia cifrada hacia cada ubicación configurada y muestra su nombre. Configure antes las [copias de seguridad](sauvegardes.md) en Ajustes › Copias de seguridad.

```
docker compose exec -T app python manage.py backup
```

| Opción | Efecto |
| --- | --- |
| `--if-due` | copia solo si la frecuencia configurada lo pide; la aplicación lo lanza ella misma cada hora |
| `--startup` | reservada al arranque de la aplicación: descarta una copia interrumpida por una parada, sin hacer ninguna. No lo lance a mano |
| `--new-passphrase` | lee una nueva frase secreta por la entrada estándar, hace una copia con ella y la instala |

```{warning}
Con `--new-passphrase`, cada ubicación borra sus copias antiguas en cuanto recibe una nueva.
```

En la aplicación, use «Hacer una copia ahora» (Ajustes › Copias de seguridad). La frase secreta también se cambia en esa página.

(restore)=
## restore

Sin argumentos, lista las copias. Con el nombre de una copia o la ruta de un archivo, sustituye la base de datos y los archivos enviados por su contenido.

```{warning}
La restauración sustituye todos los datos actuales. Lo introducido desde la copia se pierde. Detenga antes la aplicación y siga el [procedimiento de restauración](sauvegardes.md).
```

Con la aplicación detenida, use `run --rm` en lugar de `exec`, en un terminal y sin la opción `-T`:

```
docker compose stop app
docker compose run --rm app python manage.py restore
docker compose run --rm app python manage.py restore lmp-AAAAMMJJ-HHMMSS.sauvegarde
docker compose up -d
```

El comando pide que escriba `RESTAURER` y después la frase secreta. Después, los envíos de copias quedan [suspendidos](sauvegardes.md#reanudar-los-envíos). También ejecuta `erase_data`.

| Opción | Efecto |
| --- | --- |
| `--destination` | ubicación de donde tomar la copia: `local`, `nextcloud`, `webdav`, `kdrive`, `pcloud`, `s3`, `dropbox` o `google` |

(erase-data)=
## erase_data

Borra los datos personales que han superado los plazos configurados en Ajustes › Datos personales y muestra el número de elementos tratados. No tiene efecto mientras la vista previa no se haya validado en esa página.

```{warning}
El borrado es definitivo.
```

```
docker compose exec app python manage.py erase_data
```

No tiene opciones propias. La aplicación lo lanza ella misma una vez al día, en la primera visita de una persona conectada. Normalmente no tiene que ejecutarlo.

(duplicate-emails)=
## duplicate_emails

Lista las direcciones de correo que usan varias cuentas o personas externas, con sus nombres. No modifica nada. No muestra nada si no hay duplicados.

```
docker compose exec app python manage.py duplicate_emails
```

No tiene opciones propias. La página «Personas externas» muestra la misma advertencia.

(import-calendar)=
## import_calendar

Lee el calendario de AELF cuando se ha pedido un periodo o AELF ha publicado días nuevos. No cambia el calendario: las diferencias esperan su acuerdo en la aplicación.

```
docker compose exec app python manage.py import_calendar
```

No tiene opciones propias. La aplicación lo lanza ella misma cada hora. Normalmente no tiene que ejecutarlo.

(check-version)=
## check_version

Busca en GitHub si hay publicada una versión más reciente, una vez al día como máximo. No instala nada. No tiene efecto si la búsqueda está desactivada en Ajustes › Versiones nuevas.

```
docker compose exec app python manage.py check_version
```

No tiene opciones propias. La aplicación lo lanza ella misma cada hora. Normalmente no tiene que ejecutarlo.

(demo)=
## demo

Reservado a un sitio de demostración. Vuelve a crear datos inventados, fechados respecto al día en que se ejecuta.

```{warning}
Este comando borra toda la base de datos y los archivos enviados. No lo ejecute nunca en su instancia.
```

```
docker compose exec app python manage.py demo
```

No tiene opciones propias. Se niega a ejecutarse si el ajuste `DEMO` no está activado, o si la base contiene una cuenta cuya dirección no termina en `@exemple.org`. Ninguna página de la aplicación lo sustituye.

*Traducción automática, correcciones bienvenidas.*
