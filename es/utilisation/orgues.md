# Órganos

## Ocupación

**Ocupación** muestra una semana, para todos los órganos, los de un lugar o uno solo; elija en el menú, y una fecha para mostrar su semana. Las demás páginas se filtran igual: solicitudes y conflictos por órgano o lugar y por periodo, avisos por órgano o lugar, tipo y estado, fichas por lugar o mediante búsqueda.

Toda celebración no anulada ocupa todos los órganos de su lugar, incluso sin organista e incluso en borrador. También cuenta un evento en un [lugar vinculado](offices.md#lugares-vinculados) que ocupa el lugar del órgano. Las personas que no pueden ver la celebración leen «Ocupado». Una celebración sin lugar no ocupa nada. El tiempo ocupado antes y después de la celebración es ajustable.

A partir de seis horarios en un día, se muestran los cinco primeros; «Ver … más» despliega los demás y «Reducir» los pliega. Las casillas «celebraciones», «reservas internas», «reservas públicas» y «mantenimientos» se acumulan para filtrar por tipo; si no hay ninguna marcada se muestra todo.

### Cronograma por órgano

Dos botones con icono cambian de vista: «Semana en columnas» y «Cronograma por órgano». El cronograma tiene una línea por órgano, agrupada por lugar, y cada lugar se pliega. La escala es **Día**, **Semana** o **Mes**. Las celebraciones van en línea continua, las reservas en línea de puntos y los mantenimientos rayados. Pulsar en un horario libre abre la reserva de ese órgano en esa fecha.

## Reservar

Elija el órgano, el día y las horas; después vuelve a la página anterior. Según el ajuste, la reserva es inmediata o la solicitud espera una respuesta, sin retener el horario.

La gestión de los órganos reserva sin validación, para sí misma, para un usuario, para una persona externa o para un grupo cuyo nombre escribe. Pulsar en su propio horario lo abre para releerlo, modificarlo antes de su inicio o anularlo; la gestión de los órganos puede abrir todos los horarios. Cambiar de órgano o de hora vuelve a pasar los controles de una reserva nueva, y hace falta un nuevo acuerdo si las solicitudes están sujetas a validación.

Sin el permiso «Ver quién ha reservado un órgano» (o «Gestionar los órganos»), solo se muestran «Reservado» y el tipo de uso. Las notas y los contactos solo los ve la gestión.

## Solapamientos

El administrador elige entre tres reglas.

Celebración prioritaria
: Un horario ocupado no se puede reservar. Una celebración creada o desplazada después se acepta; la reserva pasa a estar «en conflicto», se avisa a la persona y a la gestión de los órganos, y «Solicitudes y conflictos» reúne estos casos.

Bloquear siempre
: La celebración también se rechaza, con la lista de las reservas que lo impiden. En una serie, un solo conflicto hace que se rechace el conjunto.

Solo avisar
: Todo está permitido, con un mensaje.

Cuando el lugar del órgano [ocupa otro](offices.md#lugares-vinculados) en el que ya hay un órgano reservado, la reserva se acepta con una advertencia. Las personas no conectadas no la ven.

## Reserva por una persona externa

Marque «puede reservar un órgano» en su ficha (casilla visible para la gestión de los órganos). La página de su enlace personal permite entonces reservar y anular, directamente o tras validación según el ajuste de los órganos. No se le avisa de la respuesta por correo, pero la ve en su página. Una solicitud rechazada permanece allí marcada como «Rechazada», con el motivo si lo hay, hasta el final del horario pedido. Para un horario ya ocupado, solo ve las horas (desde las 09:40, hasta las 12:15).

Su enlace muestra sus horarios futuros con las instrucciones del órgano. No recibe ninguna notificación: avísele de un conflicto o de una anulación.

## Solicitudes

### Responder

En «Solicitudes y conflictos», pulse «Aceptar» o «Rechazar», con un motivo opcional. Para conceder solo una parte del horario, reduzca las horas antes de aceptar, dentro de los límites del intervalo pedido. Se informa a la persona de las horas concedidas, las horas pedidas y el motivo.

Si la solicitud tiene una dirección de correo (formulario público, o reserva introducida por la gestión) y la instancia envía correos, la respuesta se envía con el texto configurado en Ajustes › Correos electrónicos (aceptación con las instrucciones del órgano, horario reducido, rechazo), y la página lo confirma. Si no, o en caso de fallo, una ventana recuerda el nombre, el correo y el teléfono para que avise usted a la persona. La anulación o el desplazamiento de una reserva funciona igual; el desplazamiento de una solicitud todavía pendiente no envía correo y solo muestra este recordatorio.

Como las instrucciones del órgano se adjuntan a los correos, se transmiten a personas externas.

### Solicitudes tramitadas

Debajo de «Solicitudes y conflictos», los bloques plegados «Tramitadas: formulario público» y «Tramitadas: usuarios y personas externas» enumeran las solicitudes aceptadas, rechazadas, sin respuesta o que no tuvieron lugar, con correo, teléfono y motivo, de la más reciente a la más antigua (50 como máximo; afine por fechas). Se aplican los filtros de órgano, «Del» y «Al», y los bloques se abren si se filtra una fecha. El contacto de una solicitud rechazada sigue disponible allí.

Una vez activado el borrado, los datos se borran después de los plazos configurados en Ajustes › Datos personales. En las solicitudes aceptadas, el correo y el teléfono se conservan mientras la persona vuelva. La nota desaparece a los 3 meses si no vuelve. El plazo parte de la última reserva aceptada con la misma dirección de correo, incluida una reserva futura. Las mayúsculas de la dirección no cuentan. Estas reglas valen para el formulario público y para las reservas introducidas por la gestión para un nombre escrito a mano; ambas se cuentan juntas para una misma dirección. Las reservas de una cuenta, de una persona externa registrada o de un mantenimiento no están afectadas. Una solicitud sin correo se trata sola. El nombre, conservado 12 meses, sigue la misma regla: mientras la persona vuelva antes del final del plazo, sus solicitudes antiguas conservan su nombre. Como el correo se borra antes que el nombre, la aplicación guarda una huella de la dirección: un código calculado con la clave secreta, que relaciona las solicitudes sin devolver la dirección. No se muestra en ningún sitio y se borra con el nombre. Si cambia la clave secreta, o si el correo ya se había borrado antes de la versión 0.2.0, la solicitud antigua se cuenta sola. La precisión, la nota y la nota a posteriori («no vino», por ejemplo) se borran solicitud por solicitud, a los 12 meses como máximo, aunque la persona vuelva. Las solicitudes rechazadas, sin respuesta o marcadas como «no tuvo lugar» no prolongan ningún plazo. El correo del formulario no se verifica: en caso de duda, compruébelo con el grupo antes de aceptar. El borrado del nombre lo retira también de los avisos vinculados y de las notificaciones antiguas.

### Borrar a un solicitante

Para un solicitante del formulario público o un nombre introducido por la gestión, el botón **Borrar a este solicitante** (permiso «Gestionar los órganos») enumera las reservas de la misma dirección de correo, todas marcadas. Desmarque las de otra persona: la dirección no se ha verificado. En las reservas marcadas, el nombre, el correo, el teléfono, la precisión y las notas se borran definitivamente. Los horarios permanecen: para liberar un horario futuro o avisar a la persona, hágalo antes. Sin dirección de correo, solo afecta a la reserva abierta.

### Formulario público

Destinado a grupos de paso, se activa en Ajustes › Órganos (desactivado de forma predeterminada). Su dirección se muestra entonces en «Solicitudes y conflictos», para comunicarla o publicarla en su sitio web. El grupo elige el órgano, las horas y el uso, y deja un nombre, una dirección de correo (obligatoria) y, si quiere, un teléfono. No se reserva nada antes de su acuerdo.

Los usos propuestos se gestionan en Ajustes › Órganos, apartado de usos (añadir, renombrar, suprimir, ordenar arrastrando). «Otro», siempre en último lugar, exige una precisión. La solicitud conserva el nombre elegido, aunque el uso se suprima.

Si la instancia envía correos, se envía de inmediato un acuse de recibo, sin reproducir el texto escrito. Una dirección de correo está limitada a tres solicitudes pendientes. El correo de contacto de la instancia puede figurar en el formulario y en el cartel, según los ajustes.

## Avisos

### Cartel para la tribuna

En la ficha de un órgano, la gestión activa una página pública de avisos e imprime su cartel (PDF de una página con el logotipo, el nombre de la instancia y el correo de contacto si el ajuste lo incluye) y su código QR. La persona que lo escanea avisa de un problema sin cuenta y sin foto. Si el órgano está reservado en ese momento, la página pregunta «¿Es usted la reserva…?» mostrando solo el horario y las iniciales; la respuesta no se verifica. Los envíos están limitados a tres por órgano y por hora. «Cambiar el código» invalida el cartel antiguo. La gestión puede suprimir un aviso procedente de esta página.

### Seguimiento

«Avisar» envía un problema, una necesidad o una observación a la gestión de los órganos, y se avisa al autor de cada novedad. Puede adjuntar cinco fotos (reducidas y sin su lugar de toma) y, si se ha introducido la composición del órgano, precisar los teclados, registros y notas. Un asunto resuelto se archiva y solo aparece con el filtro «Archivados». La sección «Seguimiento» de la ficha del órgano lo conserva todo, clasificado por estado; cada persona ve allí sus avisos y la gestión los ve todos.

### Fusionar

En «Seguir», «Mismo problema que…» vincula un aviso a un aviso principal del mismo órgano, o lo desvincula. No se borra nada; los avisos vinculados se leen debajo del principal, comparten su estado y se avisa a sus autores.

En la página pública, si el tipo y las precisiones elegidas (teclados, registros, notas) se parecen a un aviso abierto, la pregunta «¿Es el mismo problema?» solo muestra ese tipo y esas precisiones, nunca el texto, las notas ni el autor. Si se confirma, el aviso se vincula; si no, se crea aparte.

## Fichas de los órganos

Para un **nuevo órgano**, se propone primero la importación desde el Inventario nacional de órganos de Francia (la introducción manual está plegada), con un enlace al Inventario que se abre en una pestaña nueva; si se introduce un enlace, al guardar se pregunta «¿Quiere importar la información del Inventario?». Un órgano que ya se ha usado no se puede suprimir; **archívelo** después de anular sus reservas futuras.

### Inventario de órganos

La ficha puede llevar un enlace a [inventaire-des-orgues.fr](https://inventaire-des-orgues.fr/): pegue la dirección de la página en «Modificar». En la ficha, este enlace se abre en una pestaña nueva. El botón «Importar» rellena la composición, las características y el historial, y anota la fuente y la fecha. Corrija después con «Modificar». Una nueva importación sustituye estos tres textos tras confirmación; la información que no está en el Inventario se conserva. Las fotos no se copian.

### Composición

La ficha la presenta en columnas, una por teclado. La composición, las características y el historial aparecen plegados al abrir; pulse en su título para desplegarlos. Escriba un párrafo por teclado, separados por una línea vacía: el nombre del teclado y después un registro por línea, por ejemplo «Montre 8». Una observación se pone entre paréntesis al final de la línea. Un último párrafo «Accessoires :» los enumera, separados por comas. Un texto sin lista de registros se muestra tal cual.

## Mantenimiento

En la ficha de un órgano, «Añadir un mantenimiento». La fecha determina si es pasado o previsto («Previsto» se muestra mientras no se alcanza), y «hasta el» lo extiende a varios días. La gestión anota así los mantenimientos y su próximo vencimiento, que se recuerda al acercarse.

El organero se elige entre fichas (nombre, datos de contacto, modificables con el botón «Organeros») o se crea solo con su nombre dentro del mantenimiento. El objeto propone los valores ya introducidos. «Bloquear un horario» reserva el órgano, en uno o varios horarios, con los mismos controles que una reserva. Sin horario, el mantenimiento figura en la ocupación como un evento «Todo el día» que no bloquea nada.
