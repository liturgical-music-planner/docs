# Quién hace qué

Un modelo de permisos es una plantilla de permisos y funciones. Cada cuenta tiene sus propios permisos: asignar un modelo los copia en la cuenta conservando el vínculo de origen, y después se pueden completar o restringir persona por persona. Modificar un modelo no cambia ninguna cuenta sin una petición expresa (véase más abajo).

## Apellido y nombre

Son obligatorios. El asistente de instalación los pide al primer administrador. Una cuenta creada con `create_admin` sin las opciones `--first-name` y `--last-name` tiene los campos vacíos y debe completarlos al conectarse antes de acceder al resto. Lo mismo ocurre si el apellido o el nombre siguen siendo «Apellido» o «Nombre». Solo quedan accesibles el cierre de sesión, la autenticación en dos pasos y el logotipo.

## Administrador

La casilla «Administrador: todos los permisos» de la página Permisos concede todo el catálogo, sean cuales sean los permisos propios de la cuenta. Solo un administrador puede nombrar a otro, o ver y modificar los permisos de un administrador. El último administrador activo no se puede retirar ni desactivar. Los permisos se siguen pudiendo asignar uno a uno a las demás cuentas.

La obligación de autenticación en dos pasos para «administradores» solo afecta a las cuentas que tienen esta casilla, y solo un administrador puede cambiar el ajuste «autenticación en dos pasos obligatoria para». Nombrar administrador caduca los enlaces de acceso ya enviados a esa cuenta.

## Asignar permisos

En la página **Permisos** de una persona, las casillas marcadas son sus permisos. Elegir un modelo marca los permisos que concede; nada se guarda antes de «Guardar». «Añadido» y «retirado» señalan una diferencia respecto a sus modelos, y un cambio posterior de un modelo no cambia la cuenta. «Marcar todo» actúa sobre una categoría o sobre el conjunto.

| Modelo de partida | Qué permite |
|---|---|
| Administrador técnico | Cuentas, diario, ajustes de la instancia. |
| Maestro de capilla | Todo, salvo los ajustes de la instancia. |
| Organista, Cantor | Ver la planificación publicada, ofrecerse, ver las partituras. El organista puede además ver y reservar los órganos, y avisar de un problema. |
| Gestión de los órganos | Fichas de los órganos, reservas, solicitudes, mantenimiento, avisos. |

Sin ningún permiso, una persona ve su página de inicio, sus notificaciones, sus ausencias y las celebraciones publicadas en las que está asignada.
