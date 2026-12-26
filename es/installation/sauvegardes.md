# Copias de seguridad y restauración

Una copia de seguridad contiene la base de datos (sin las sesiones de conexión) y los archivos enviados, cifrados con una frase secreta. No contiene el archivo `.env`, que debe conservarse aparte.

```{warning}
La aplicación no conserva la frase secreta. Sin ella, las copias son ilegibles. Anótela fuera del servidor.
```

## Configurar

En Ajustes › Copias de seguridad (administradores), botón «Configurar las copias de seguridad» y después «Añadir una ubicación»:

1. Elija la ubicación.
2. Rellene sus campos. La aplicación escribe y después borra un archivo de prueba; no se guarda nada si la prueba falla.
3. La aplicación genera la frase secreta y la muestra una sola vez: cópiela, anótela fuera del servidor y marque la casilla. A continuación se hace la primera copia. Esta frase es única: vale para todas sus copias, incluidas las ubicaciones añadidas más tarde.

| Ubicación | Qué hay que indicar |
| --- | --- |
| Carpeta del servidor | solo la duración de conservación |
| Nextcloud | la dirección de su Nextcloud; después inicie sesión en su página y vuelva para pulsar «He autorizado, comprobar» |
| WebDAV | la dirección de la carpeta (debe existir), el identificador y la contraseña |
| kDrive (Infomaniak) | el número del kDrive, la carpeta, su correo y una contraseña de aplicación |
| pCloud | la región de la cuenta, la carpeta, su correo y su contraseña |
| Almacenamiento compatible con S3 | la dirección del servicio, la región, el nombre del espacio (debe existir), la carpeta, la clave de acceso y la clave secreta |
| Dropbox | la clave de [su propia aplicación Dropbox](#dropbox), la carpeta y después el código que muestra Dropbox |
| Google Drive | el ID de cliente y el código secreto de [su propia aplicación Google](#google-drive), la carpeta y después inicie sesión en la página de Google: el regreso es automático |

Puede añadir una de cada tipo: cada copia se envía a todas. La frecuencia es común y la duración de conservación (0: conservar todo) se configura por ubicación. Un fallo en una no impide las demás.

Con Nextcloud, Dropbox y Google Drive, no se escribe en la aplicación ninguna contraseña de esos servicios.

## Carpeta de las copias

Para Nextcloud, kDrive, pCloud, S3, Dropbox y Google Drive, la carpeta propuesta es `lmp-backup`. Puede elegir otra, con subcarpetas (`musique/sauvegardes`); se crea si no existe. Una ubicación ya configurada conserva su carpeta.

Dé una carpeta distinta a cada instalación: dos instalaciones en la misma carpeta borran las copias la una de la otra. Si la carpeta elegida ya contiene copias o la usa otra instalación, la aplicación le pide que marque una casilla antes de guardar. Después de una reinstalación, márquela si la carpeta es realmente la suya.

Para identificarse, cada instalación deja en su carpeta en línea un pequeño archivo `lmp-instance-….txt`. Consérvelo. Una ubicación configurada antes de esta versión lo recibe cuando la vuelve a guardar.

Durante una copia, una ubicación ya configurada no se puede modificar ni retirar: espere a que termine.

## kDrive (Infomaniak)

Puede que sea necesaria una oferta kDrive de pago (no confirmado).

1. En su cuenta de Infomaniak, cree una contraseña de aplicación (apartado de seguridad de la cuenta).
2. Abra kDrive en el navegador y anote el número que sigue a `/drive/` en la barra de direcciones.
3. En Ajustes › Copias de seguridad, añada «kDrive (Infomaniak)»: número, carpeta, correo, contraseña de aplicación.

## pCloud

Puede que sea necesaria una oferta pCloud de pago (no confirmado).

1. En Ajustes › Copias de seguridad, añada «pCloud».
2. Elija la región de su cuenta (Europa o Estados Unidos) y después la carpeta, su correo y su contraseña de pCloud.

## Almacenamiento compatible con S3

Para OVHcloud, Scaleway y los demás proveedores compatibles con S3.

1. En el proveedor, cree un espacio («bucket») privado, reservado a las copias. No active ni la conservación de versiones ni el bloqueo de archivos: las copias antiguas no se borrarían de verdad.
2. Cree una clave de acceso y su clave secreta, con permiso para listar, leer, escribir y borrar en ese espacio. Anote la clave secreta: a menudo solo se muestra una vez.
3. Anote la dirección del servicio («endpoint») sin el nombre del espacio, y la región. Por ejemplo `https://s3.gra.io.cloud.ovh.net` y `gra`, o `https://s3.fr-par.scw.cloud` y `fr-par`.
4. En Ajustes › Copias de seguridad, añada «Almacenamiento compatible con S3» y rellene los campos.

Si la prueba falla, el mensaje indica qué corregir. La clave secreta se guarda cifrada y no se vuelve a mostrar.

## Dropbox

Cada centro crea su propia aplicación Dropbox: es gratuita y solo tiene acceso a una carpeta reservada, no al resto de su Dropbox. Las pantallas de Dropbox están en inglés y sus textos pueden cambiar.

### Crear la aplicación Dropbox

1. Inicie sesión en la cuenta de Dropbox que recibirá las copias, abra [dropbox.com/developers/apps](https://www.dropbox.com/developers/apps) y pulse «Create app».
2. Elija «Scoped access» y después «App folder» (y no «Full Dropbox»).
3. Dé un nombre a la aplicación. Debe ser único en Dropbox; será también el nombre de la carpeta creada en «Aplicaciones» («Apps»). Confirme con «Create app».
4. En la pestaña «Permissions», marque `files.metadata.read`, `files.content.read` y `files.content.write`, y pulse «Submit». Hágalo antes de conectar la aplicación: un permiso marcado después obliga a conectarse de nuevo.
5. En la pestaña «Settings», compruebe que «Allow public clients (Implicit Grant & PKCE)» está en «Allow».
6. En la misma pestaña, copie «App key». No use «App secret». Deje «Redirect URIs» vacío y la aplicación en modo «Development».

### Conectar

1. En Ajustes › Copias de seguridad, añada «Dropbox»: pegue la clave de aplicación, elija la carpeta, escriba su contraseña de conexión a la aplicación y después «Continuar».
2. Pulse «Abrir Dropbox», inicie sesión en la misma cuenta y autorice la aplicación.
3. Copie el código que muestra Dropbox, vuelva a la página de ajustes, péguelo y pulse «Validar el código».

Las copias llegan a `Aplicaciones/nombre de su aplicación/lmp-backup`. Compruebe el espacio libre de su cuenta de Dropbox.

Los archivos borrados permanecen un tiempo en los archivos eliminados de Dropbox, según su oferta.

Si más adelante se rechaza el acceso, modifique la ubicación y marque «Volver a conectarme a Dropbox». Retirar la ubicación retira también el acceso; la aplicación Dropbox y las copias permanecen, y debe borrarlas usted mismo en dropbox.com si ya no las quiere.

## Google Drive

Cada centro crea su propia aplicación Google: es gratuita y solo ve los archivos que ha creado, no el resto de su Google Drive. Cuente con unos quince minutos, una sola vez. Los textos siguientes son los de la consola en inglés; pueden cambiar.

Google exige que la dirección de su instalación (`URL_PUBLIQUE`) esté en https con un nombre de dominio real: una dirección IP o un nombre interno se rechazan.

### Crear la aplicación Google

1. En Ajustes › Copias de seguridad, elija «Google Drive» y deje la página abierta: muestra la dirección de retorno que debe copiar en el paso 6. Se parece a `https://musique.exemple.org/settings/backups/google/return/`.
2. Abra [console.cloud.google.com](https://console.cloud.google.com/) y cree un proyecto («New project»), reservado a esta instalación.
3. Abra «APIs & Services» › «Library», busque «Google Drive API» y pulse «Enable».
4. Abra «Google Auth Platform» (u «OAuth consent screen») y pulse «Get started»: un nombre de aplicación, su correo y después «External». Con una cuenta de Google Workspace de su centro, «Internal» también sirve. Si Google ofrece «Personal», esta elección es definitiva y solo funciona con la cuenta de Google que crea el proyecto. En estos dos casos, el paso 5 es innecesario.
5. En «Audience», pulse «Publish app» para pasar a «In production». En modo «Testing», la conexión caduca a los 7 días y las copias se detienen.
6. En «Clients», pulse «Create client», tipo «Web application». En «Authorized redirect URIs», añada la dirección de retorno, copiada exactamente igual. Confirme.
7. Copie el ID de cliente («Client ID») y el código secreto («Client secret»). Puede que Google solo muestre el código secreto una vez.

La aplicación solo pide el permiso `drive.file`, que Google clasifica como no sensible.

### Conectar

1. En la página que dejó abierta, pegue el ID de cliente y el código secreto, elija la carpeta, escriba su contraseña de conexión a la aplicación y después «Continuar».
2. Pulse «Conectarme con Google», elija la cuenta que recibirá las copias y acepte el acceso. Google puede avisar de que la aplicación no está verificada: es la suya, puede continuar.
3. Volverá automáticamente a la aplicación, que hace la prueba y guarda.

| Mensaje de Google | Qué hacer |
| --- | --- |
| `redirect_uri_mismatch` | la dirección de retorno declarada en el paso 6 es distinta: cópiela de nuevo y espere unos minutos |
| `access_denied` | la aplicación sigue en «Testing»: repita el paso 5 |
| `org_internal` | la aplicación es «Internal» y esta cuenta no es de su centro: cambie de cuenta o elija «External» |

Compruebe el espacio libre de la cuenta de Google: se comparte con Gmail y Google Fotos.

Si más adelante se rechaza el acceso, modifique la ubicación y marque «Volver a conectarme a Google». Google también retira el acceso si no se ha usado durante seis meses: mantenga una frecuencia más corta.

Retirar la ubicación retira el acceso de todo el proyecto Google a esa cuenta. Por tanto, otra instalación que usara el mismo proyecto y la misma cuenta quedaría desconectada: cree un proyecto por instalación. Las copias permanecen en Google Drive; bórrelas usted mismo si ya no las quiere.

Conserve el proyecto Google: otra aplicación Google no vería las copias ya hechas. Siempre podría descargarlas desde drive.google.com y restaurarlas como un archivo.

## Cambio de frase secreta

En Ajustes › Copias de seguridad, «Regenerar la frase secreta» muestra una frase nueva, que debe anotar como la primera. Sustituye a la antigua en todas las ubicaciones.

Después de cambiar la frase, las copias antiguas de cada ubicación se borran en cuanto esta recibe una nueva.

## Carpeta del servidor

De forma predeterminada, las copias van al volumen Docker `sauvegardes`. Para elegir una carpeta del servidor, reservada a este uso, añada a `.env` (el [generador](docker-compose.md) también lo propone):

```
DOSSIER_HOTE_SAUVEGARDES=/srv/lmp-sauvegardes
```

Después permita que la aplicación escriba en ella (si no, la prueba falla) y vuelva a arrancar:

```
docker compose run --rm --no-deps -u root app chown app /sauvegardes
docker compose up -d
```

En una instancia existente, las copias ya hechas permanecen en el volumen: cópielas antes con `docker compose cp app:/sauvegardes ./copie`.

Esta carpeta no protege de una avería del servidor. Copie su contenido en otro sitio o añada una ubicación en otro servidor.

## Cuándo se envían

La aplicación comprueba cada hora si toca hacer una copia, incluso sin ninguna visita, según la frecuencia configurada. No hay que programar nada en el servidor.

Tras un fallo, se vuelve a intentar la ubicación al cabo de 6 horas; se avisa a los administradores como máximo una vez al día, en la aplicación y, si el correo está configurado, por correo.

Para una copia inmediata: «Hacer una copia ahora», o `docker compose exec -T app python manage.py backup`.

## Restaurar

```{warning}
Restaure únicamente sus propias copias: su contenido sustituye toda la base de datos, incluidas las cuentas de administrador.
```

La restauración sustituye toda la base de datos y todos los archivos. Pide que escriba `RESTAURER` y después la frase secreta: ejecútela en un terminal, sin la opción `-T`. Prevea espacio libre suficiente en el servidor: la copia se descomprime mientras todavía se conservan los archivos antiguos.

1. Detenga la aplicación, dejando la base de datos en marcha: `docker compose stop app`
2. Liste las copias: `docker compose run --rm app python manage.py restore`. Cada línea indica dónde está, por ejemplo `lmp-AAAAMMJJ-HHMMSS.sauvegarde  (local, webdav)`.
3. Restaure: `docker compose run --rm app python manage.py restore lmp-AAAAMMJJ-HHMMSS.sauvegarde`. Para elegir de dónde tomarla, añada `--destination local`, `nextcloud`, `webdav`, `kdrive`, `pcloud`, `s3`, `dropbox` o `google`.
4. Vuelva a arrancar: `docker compose up -d`
5. [Reanude los envíos](#reanudar-los-envíos) de copias.

Si la restauración se interrumpe, deje `app` detenida y vuelva a ejecutar el comando que se muestra. Los archivos anteriores se conservan en una carpeta `.restauration-anciens-…`. La copia tomada de una ubicación se conserva, siempre cifrada, en `.restauration-archive`. Ambos se borran tras el éxito. Hasta entonces no se hace ninguna copia.

### Reanudar los envíos

Después de una restauración, aunque se haya interrumpido, los envíos quedan suspendidos: no se hace ni se borra ninguna copia, y no se puede cambiar la frase secreta. Se puede seguir listando copias y restaurando. Una banda lo recuerda a los administradores.

Las ubicaciones y la frase secreta vuelven a ser las de la fecha de la copia. En la instancia real, compruebe las ubicaciones en Ajustes › Copias de seguridad, pulse «Reanudar los envíos» y escriba su contraseña de conexión. En una copia de prueba, [retírelas](#en-una-copia-de-prueba).

## Desde el navegador, en una instancia nueva

Mientras no exista ninguna cuenta, el [asistente de instalación](docker-compose.md) propone «Restaurar una copia de seguridad». Pide el token de instalación, el archivo `lmp-….sauvegarde` y la frase secreta.

- Copie primero la `CLE_SECRETE` del antiguo `.env`. Sin ella, se pierden las contraseñas de los servicios y la autenticación en dos pasos por aplicación.
- El archivo está limitado a 2 GB. El servidor debe tener libre al menos cuatro veces su tamaño. Por encima, use el [comando](#en-un-servidor-nuevo).
- La carpeta de los archivos enviados debe estar vacía.

Conéctese después con una cuenta de la copia y [reanude los envíos](#reanudar-los-envíos).

## En un servidor nuevo

1. Instale Docker y recupere `compose.yaml`.
2. Copie el antiguo `.env`. Si no lo tiene, cree uno con el generador; en ese caso habrá que volver a conectar Nextcloud, Dropbox y Google Drive (con su código secreto), o volver a escribir la contraseña o la clave secreta de los demás almacenamientos en línea, [reanudar los envíos](#reanudar-los-envíos), generar una frase nueva en los ajustes y volver a configurar los segundos factores.
3. Coloque la copia (desde Nextcloud o desde su propia copia) en una carpeta legible por todos, por ejemplo `./recup` (`chmod -R a+rX recup`).
4. Ejecute:

```
docker compose pull
docker compose up -d base
docker compose run --rm -v "$PWD/recup:/recup:ro" app python manage.py restore /recup/lmp-AAAAMMJJ-HHMMSS.sauvegarde
docker compose up -d
```

Después, [reanude los envíos](#reanudar-los-envíos).

## En una copia de prueba

Una copia restaurada recupera las ubicaciones de la instancia real. Como los [envíos están suspendidos](#reanudar-los-envíos), no puede escribir ni borrar copias en ellas. No pulse «Reanudar los envíos»: abra Ajustes › Copias de seguridad y retire cada ubicación.

Retirar o volver a conectar Nextcloud, Dropbox o Google Drive no revoca el acceso de la instancia real, ni siquiera después de «Reanudar los envíos». En la instancia real restaurada, el acceso antiguo tampoco se revoca: la aplicación indica cómo retirarlo usted mismo.

```{warning}
Guardar el cambio de una ubicación escribe pequeños archivos en ella, incluso con los envíos suspendidos. En una copia, retire la ubicación en lugar de modificarla.
```

Dé además a la copia su propia carpeta de copias de seguridad (`DOSSIER_HOTE_SAUVEGARDES`) si está en el mismo servidor.

## Después de una restauración

El borrado automático de datos se vuelve a lanzar. Repita las anonimizaciones y borrados manuales posteriores a la fecha de la copia. Todos los usuarios deben volver a conectarse. Los [asistentes](../administration/assistants.md) pierden el acceso: cada administrador debe autorizar de nuevo los suyos.
