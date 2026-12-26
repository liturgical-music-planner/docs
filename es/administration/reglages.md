# Ajustes de la instancia

La página **Ajustes** presenta una tarjeta por sección. «Vista general» va en cabeza. Las demás tarjetas están agrupadas: Aplicación, Módulos, Personas y datos, Envíos, Mantenimiento. Los administradores tienen además la tarjeta «Volver a ejecutar el asistente de configuración», en cabeza.

Pulse en una tarjeta para abrir su página. El campo «Buscar un ajuste» encuentra una sección o un ajuste por su nombre o por palabras cercanas y lleva a su página.

Cada sección está sujeta a un permiso: se puede confiar «Identidad» a alguien sin abrirle el resto. «Idioma y calendario», «Personas y confirmaciones», «Correos electrónicos», «Datos personales», «Seguridad», «Registro y depuración» y «Versiones nuevas» comparten el mismo permiso. Los administradores tienen además «Vista general», «[Asistente de configuración](#asistente-de-configuración)», «Servidor de correo» y «Copias de seguridad».

| Sección | Contenido |
|---|---|
| Identidad | Nombre, nombre del servicio, logotipo, icono de pestaña, parte superior del menú, parte superior de la página de conexión (distinta si hace falta), colores. |
| Idioma y calendario | Idioma de la aplicación, inicio de semana de las cuentas nuevas, zona horaria, idiomas de las celebraciones, zona AELF y comparación del calendario. |
| Personas y confirmaciones | Orden de las personas (apellido o nombre), «Escribir a», acciones que piden confirmación. |
| Planificación | Modo de asignación, varios puestos por persona, reglas de carga, plazos de urgencia y recordatorios, duración de los enlaces de los externos (90 días de forma predeterminada). |
| Repertorio | Conservación de la última partitura de un canto ya cantado, tamaño máximo de un PDF (500 MB de forma predeterminada, 1 000 como máximo), formato de la hoja de cantos (A4 apaisado plegado en librito de forma predeterminada, A4 o A5 vertical), importación de las referencias de las lecturas, letra impresa en la hoja de cantos (activado de forma predeterminada), aviso al equipo cuando un programa vuelve a borrador, contenido de la portada, [encabezado de los programas](../utilisation/programmes.md#encabezado-del-pdf), [portada de los cantorales personalizados](../utilisation/repertoire.md#portada). |
| Órganos | Reserva directa o sujeta a validación (configurada por separado para usuarios y externos), solapamientos, tiempo ocupado antes y después de una celebración (20 y 0 minutos de forma predeterminada), plazo de los recordatorios de mantenimiento (30 días). |
| Correos electrónicos | Diseño, pie de página, textos y envíos de los correos. |
| Datos personales | Páginas legales, consentimiento, duraciones de conservación. |
| Seguridad | Autenticación en dos pasos obligatoria. |
| Registro y depuración | Nivel del diario, duración de conservación de cada nivel, copia de depuración de los correos. |
| Versiones nuevas | Búsqueda de versiones nuevas y versiones anunciadas. |

Solo un administrador puede cambiar el idioma de la aplicación, la zona horaria, la autenticación en dos pasos obligatoria y los ajustes de las versiones nuevas.

## Asistente de configuración

El asistente de configuración hace preguntas una a una y después prepara los ajustes y una parte del contenido. Está reservado a los administradores. Ábralo con la tarjeta «Volver a ejecutar el asistente de configuración» de los Ajustes, o al final de la [instalación](../installation/docker-compose.md). Puede volver a ejecutarlo en cualquier momento.

Las preguntas tratan sobre:

- el nombre, el logotipo y el color;
- los lugares, los puestos, las celebraciones habituales y el número de personas en cada celebración;
- las asignaciones, los límites de carga, los recordatorios, las personas externas y los menores;
- la preparación de los cantos, los órganos y el calendario litúrgico;
- el servidor de correo y las copias de seguridad;
- el contacto para los datos personales, las duraciones de conservación y las menciones legales.

«Omitir» deja una pregunta sin respuesta. «Anterior» vuelve a la pregunta de antes. «Empezar» vuelve a partir sin las respuestas anteriores.

La última pantalla enumera los cambios. **No se guarda nada antes de «Aplicar»**, salvo el servidor de correo y las copias de seguridad: esas dos pantallas llevan a su página de los ajustes, donde el guardado es inmediato.

El asistente no suprime nada. Los lugares y los puestos se pueden renombrar o añadir.

Las celebraciones habituales crean los tipos de celebración que faltan. La planificación solo se prepara si lo pide con «Preparar también la planificación»: 4, 13, 26 o 52 semanas, en borrador. Las celebraciones ya presentes no se duplican.

Las duraciones de conservación no borran nada mientras el borrado no se valide en Ajustes › Datos personales.

## Identidad

El logotipo es una imagen PNG, JPEG o WebP de 1 MB como máximo, visible desde la página de conexión. Se guarda con los archivos enviados y no en la base de datos; las [copias de seguridad](../installation/sauvegardes.md) lo contienen.

El icono de pestaña, que el navegador muestra junto al título de la página, se puede sustituir por una imagen PNG, JPEG o WebP de 1 MB como máximo, preferiblemente cuadrada. Los archivos SVG y .ico se rechazan. «Volver al icono predeterminado» lo quita. El icono de la aplicación en la pantalla de inicio del teléfono no cambia.

El campo «Nombre / servicio» se muestra encima del nombre de la organización («Servicio // Organización») en el menú, los correos y los PDF. Está vacío de forma predeterminada.

## Personas y confirmaciones

Salir de una página con un cambio sin guardar pide confirmación, en toda la aplicación. Cerrar la pestaña o volver atrás muestran la pregunta del navegador. «Cancelar» en un formulario abandona sin confirmación.

Una acción cuya confirmación está desmarcada se ejecuta al pulsar. Algunas supresiones piden siempre confirmación: vaciar un equipo, suprimir varias fechas de una serie, las celebraciones de un tipo, una partitura, un cancionero o una línea de su índice.

## Idioma y calendario

La zona horaria se aplica a las horas mostradas y enviadas por correo. Después de cambiarla, las celebraciones ya introducidas se muestran desplazadas.

Cada persona puede cambiar su inicio de semana (lunes o domingo) en su perfil.

### Idioma de la aplicación

La aplicación existe en francés, italiano, español, inglés, alemán y neerlandés. El administrador elige el «Idioma de la aplicación» en el asistente de instalación, y después en Ajustes › Idioma y calendario. Cada persona puede elegir otro en [Mi perfil](../utilisation/menu.md).

Las páginas que se abren sin conexión, incluidos los enlaces privados, siguen el idioma del navegador. Si la aplicación no lo conoce, usan el idioma configurado por el administrador. Las notificaciones y los correos se envían en el idioma del destinatario.

En la instalación, los momentos, las funciones, los tipos de celebración, los modelos de permisos y el calendario se crean en el idioma elegido. Cambiar de idioma después no les cambia el nombre. Una instancia ya instalada conserva sus nombres.

Los textos de AELF siguen en francés. Las traducciones son automáticas, correcciones bienvenidas.

### Idiomas de las celebraciones

La casilla «celebraciones en varios idiomas» permite elegir los idiomas de cada celebración y de cada tipo de celebración. Si está desmarcada (caso de una instalación nueva), los idiomas no se piden ni se muestran, y cada celebración nueva recibe el «Idioma de las celebraciones» elegido debajo. Los idiomas ya anotados se conservan. Cuando marca la casilla, los tipos de celebración sin idioma reciben ese idioma. El repertorio no se ve afectado. Después de una actualización, la casilla está marcada.

### AELF

La **zona del calendario AELF** (Francia de forma predeterminada) sirve para las [lecturas](../utilisation/programmes.md#lecturas-de-aelf) y el [calendario litúrgico](../utilisation/calendrier-liturgique.md#comparar-con-aelf). La comparación diaria del calendario con AELF está marcada de forma predeterminada.

## Seguridad

La autenticación en dos pasos puede ser opcional o exigida. Véase [Autenticación en dos pasos](double-authentification.md).

## Versiones nuevas

La aplicación busca una vez al día, en la lista pública de versiones de GitHub, si se ha publicado una versión nueva, sin enviar datos de la instancia. Desmarque «comprobar cada día si se ha publicado una versión nueva» para detenerlo.

«Versiones anunciadas» (Estable, Beta o Alfa) solo cambia las versiones anunciadas y los comandos que hay que copiar en la vista general. Nada se instala solo. Beta y alfa sirven para las pruebas.

## Planificación

### Modo de asignación

| Modo | Desarrollo |
|---|---|
| De oficio | La persona asignada se considera presente. |
| Por confirmar | Responde desde la página de inicio o la página de la celebración. |
| Voluntariado | Se ofrece y un responsable elige. |

En voluntariado, un responsable también puede asignar a alguien que no se ha ofrecido; esa persona debe entonces confirmar. En cada propuesta (página de la celebración, o tarjeta «Propuestas pendientes» de la página de inicio), **Aceptar** asigna a la persona, confirmada, y le avisa. **Rechazar** retira la propuesta sin avisarle. Tras un cambio de modo, las propuestas ya hechas permanecen y se pueden aceptar, rechazar o retirar, pero no se puede añadir ninguna fuera del voluntariado.

Cambiar de modo no modifica las asignaciones existentes. Tras pasar a «De oficio», las respuestas esperadas lo siguen siendo y las asignaciones nuevas se confirman de inmediato.

### Urgencias y recordatorios

Tres plazos, en días antes de la celebración, definen las urgencias: puestos por cubrir (7), borradores (14), respuestas esperadas (3). El valor 0 desactiva el aviso. La página de inicio muestra las urgencias en rojo. Si la opción está marcada, también se envía una notificación, una sola vez por celebración, a los responsables en el caso de los puestos y borradores, y a la persona en el caso de su respuesta. Se genera en la primera visita del día, sea quien sea el visitante.

## Correos electrónicos

Se requiere el permiso «Modificar los ajustes generales». Todos los correos (los seis de órgano y los de cuenta: enlace de acceso, contraseña olvidada, código de verificación, aviso de autenticación en dos pasos) usan el mismo diseño HTML, con una versión de texto. Si el diseño falla, el correo se envía solo en texto y el incidente se anota en los registros, sin enlace, código ni dirección.

Los correos de cuenta no tienen texto modificable y se envían siempre. Su botón abre el enlace, que también está escrito debajo y en la versión de texto.

### Diseño

Los ajustes comunes son el color de acento (vacío: el de la instancia), el fondo, la posición y el tamaño del logotipo (o sin logotipo), el ancho, el estilo del botón (relleno o contorno, redondeado o no) y un color por correo de órgano (de forma predeterminada: aceptado en verde, modificado en naranja, rechazado o anulado en rojo). Ese color es el de la línea junto al resumen; la línea superior conserva el acento. El texto sigue siendo legible sobre el color y el estado siempre se escribe con todas las letras. «Restablecer el diseño original» borra, tras confirmación, estos ajustes y el pie de página, pero no los textos.

El pie de página (vacío de forma predeterminada) incluye un texto corto y hasta cinco enlaces (etiqueta, dirección en https, http o mailto, imagen opcional). Todo se muestra como texto, nunca como HTML.

La biblioteca de imágenes, accesible mediante un enlace de esta página, acepta PNG, JPEG y GIF de 2 MB y 4 000 píxeles como máximo, verificados según su contenido (nunca SVG) y reescritos en PNG de 600 píxeles como máximo. Una imagen usada en el pie de página no se puede suprimir. Las imágenes se adjuntan al correo, nunca se cargan desde una dirección exterior, y, como el logotipo, se incluyen en las copias de seguridad.

### Vista previa y prueba

«Vista previa», disponible para cada correo y para un correo de cuenta, muestra lo que está escribiendo sin guardarlo, en un marco aislado (sin scripts, imágenes en `data:`, encabezado de seguridad estricto). «Enviarme una prueba» envía lo escrito, con datos de ejemplo, únicamente a la dirección de la cuenta conectada (5 pruebas cada 10 minutos). Este botón no aparece si la instancia no envía correos.

### Acciones

Los correos de un módulo se configuran en un grupo plegado por módulo (actualmente: Órganos).

- «Enviar este correo»: si se desmarca, no se envía nada ni ningún modelo asociado, y se invita a la gestión a avisar por sí misma.
- «Pedir una confirmación antes del envío» (aceptada, reducida, rechazada): después de «Aceptar» o «Rechazar», una página propone, sin mostrar el correo e incluso sin JavaScript, «Decidir y enviar el correo», «Decidir sin enviar» (se invita a la gestión a avisar por sí misma) o «Cancelar» (no se decide nada).

De forma predeterminada, todo se envía sin confirmación.

### HTML libre

Se requiere el permiso «Escribir el HTML libre de los correos», concedido solo a los administradores. Sin él, el campo no se muestra ni se puede modificar: el valor enviado se ignora y «Restablecer el diseño» conserva el HTML libre.

El HTML sustituye al diseño visual y al pie de página de todos los correos. El marcador `{contenu}` recibe el texto del correo con sus recuadros y su botón. Debe aparecer una sola vez, en un texto y no en un atributo.

El HTML se comprueba al guardar (`verifier_html`, biblioteca estándar):

- 20 000 caracteres como máximo;
- etiquetas permitidas: tablas, div, span, p, br, hr, a, b, strong, i, em, u, small, center, h1 a h4, listas;
- atributos permitidos: style, class, diseño de tabla, `href` en https, http o mailto;
- rechazados: script, iframe, object, embed, form, style, link, meta, base, img (ninguna imagen), manejadores `on…`, `javascript:` y `data:`, `url(` en un estilo, comentarios, etiqueta mal formada.

La comprobación se repite en cada envío. Si el HTML no es válido o su representación falla, el correo se envía con el diseño visual (fallo anotado en los registros) y, si este también falla, solo en texto. La vista previa aislada refleja el HTML libre, con el mismo encabezado de seguridad. Cada cambio se anota en el diario.

## Servidor de correo

Reservada a los administradores. Sin servidor, no se envía ningún correo.

| Campo | Contenido |
|---|---|
| Servidor | Nombre del servidor SMTP. Vacío: ningún envío. |
| Puerto | 587 de forma predeterminada. 465 usa SSL; en los demás puertos, TLS se activa cuando se indica un identificador o un certificado de autoridad. |
| Identificador | Opcional. |
| Contraseña | Cifrada en la base de datos, nunca se vuelve a mostrar. Vacío: se conserva la contraseña guardada. Si cambia el servidor o el puerto, hay que volver a escribirla o borrarla. |
| Remitente | Una dirección, o `Nombre <direccion>`. Vacío: el identificador; si no, `webmaster@localhost`. |
| Certificado de autoridad | Opcional, en formato PEM. Véase más abajo. |

Rellene **Certificado de autoridad** solo si una autoridad interna ha emitido el certificado del servidor. Pegue el certificado de esa autoridad, de `-----BEGIN CERTIFICATE-----` a `-----END CERTIFICATE-----`, sin clave privada. Se añade a las autoridades habituales, solo para los correos. La conexión va entonces siempre cifrada, incluso sin identificador.

«Probar la conexión» comprueba, con lo escrito, la conexión, la autenticación y que el servidor acepta el remitente y su dirección. No se envía ningún mensaje. «Enviar una prueba» envía un correo a la dirección de la cuenta conectada. Estos dos botones no guardan nada y comparten el límite de pruebas de «Probar los envíos». Las tres acciones piden la contraseña de la cuenta.

## Registro y depuración

Véase [Diario](journal.md) para los niveles y la conservación.

### Copia de depuración

Este ajuste (Ajustes › Registro y depuración) requiere el permiso «Configurar la copia de depuración de los correos», concedido solo a los administradores. La dirección indicada recibe en copia oculta los correos de órgano, nunca los de cuenta (códigos, enlaces de acceso, contraseña olvidada). Está vacía de forma predeterminada. Una banda avisa de la copia en los ajustes; cada cambio de dirección y cada copia se anotan en el diario.

## Vista general

Reservada a los administradores, es la primera tarjeta de los Ajustes. Enumera las advertencias de seguridad y configuración, de la más grave a la menos grave (error, advertencia, información): depuración, clave secreta y contraseña de la base de datos, HTTPS, dirección pública y proxys, correos, autenticación en dos pasos y número de administradores, copias de seguridad y `pg_dump`, migraciones, carpeta y espacio de los archivos, borrado automático de los datos. Solo se muestran los problemas detectados, y cada uno tiene su [página de explicación](../verifications/index.md).

La parte «Versión de la aplicación» muestra la versión instalada. Si existe una más reciente, muestra sus novedades y los comandos que hay que copiar para [actualizar](../installation/mise-a-jour.md). La aplicación nunca se actualiza sola. Las versiones alfa y beta solo se proponen a una instancia que ya usa una.

«Probar los envíos» envía un correo de prueba al administrador conectado y prueba las ubicaciones de las copias de seguridad (5 pruebas cada 10 minutos). El simple hecho de mostrar la página no contacta con ningún servicio.

## Asistentes conectados (MCP)

Página reservada a los administradores, en Mantenimiento. Activa el [conector para asistentes](assistants.md), desactivado de forma predeterminada.

## Copias de seguridad

Reservada a los administradores. En ella se añaden una o varias ubicaciones (carpeta del servidor, Nextcloud, WebDAV), cada una probada antes de guardarla, y después la frase secreta. La frecuencia es común y la conservación se configura por ubicación. Véase [Copias de seguridad y restauración](../installation/sauvegardes.md).

La frase no se conserva. Sin ella, las copias son ilegibles: anótela fuera del servidor y conserve también `.env`. Cada paso vuelve a pedir la contraseña de la cuenta. Regenerar la frase borra todas las copias antiguas en cuanto una nueva se ha completado.

La página muestra, por ubicación, el último éxito, el último fallo y la lista de copias, además del botón «Hacer una copia ahora». La copia se ejecuta en segundo plano: actualice la página. Los administradores ven una banda mientras no haya nada configurado, después de un fallo, o cuando el último éxito es más antiguo que la frecuencia más un día. Un fallo les envía además una notificación y, si la instancia envía correos, un correo. La [restauración](../installation/sauvegardes.md) se hace en línea de comandos.

*Traducción automática, correcciones bienvenidas.*
