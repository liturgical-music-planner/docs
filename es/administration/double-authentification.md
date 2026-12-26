# Autenticación en dos pasos

Cada usuario puede activarla en **Mi perfil › Autenticación en dos pasos**.

## Medios

Después de la contraseña se pide un código. Lo proporciona una aplicación generadora de códigos (código QR o clave) o se envía por correo electrónico, si la instancia envía correos. Uno, otro o ambos pueden estar activos, y basta un solo código para conectarse. Si la aplicación está activa, no se envía ningún correo automáticamente; el botón «Recibir un código por correo electrónico» envía uno cuando el correo también está activo.

El correo contiene además un enlace, que debe abrirse en el mismo navegador. Al conectarse, rellena el código de antemano. Al añadir este medio, lleva a una pantalla que no valida nada antes de pulsar «Entrar en la aplicación», con la casilla «No volver a pedirme un código en este dispositivo durante 30 días».

## Añadir, retirar, sustituir

Cada medio se añade y se retira por separado, y la aplicación se puede sustituir (teléfono nuevo). Añadir, retirar, sustituir y regenerar los códigos piden la contraseña actual. Retirar el último medio desactiva la autenticación en dos pasos, salvo si es obligatoria.

Cada medio muestra «activado desde el [fecha]», salvo los activados antes de que se registraran las fechas. La aplicación puede recibir un nombre opcional (40 caracteres), que se puede cambiar en esta página y se borra al retirarla o al cambiar de teléfono.

En cada activación, adición, retirada, sustitución, regeneración de códigos o retirada por un administrador, la persona recibe un correo de aviso sin código ni secreto, si la instancia envía correos. La activación, la adición o la sustitución de un medio y «Olvidar mis dispositivos» cierran sus demás sesiones; la sesión en curso permanece abierta.

## Códigos de emergencia y dispositivos recordados

- El kit de seguridad incluye diez códigos de emergencia de un solo uso, que se muestran una sola vez al activar o al regenerar. Imprímalos. El botón «Copiar» copia un código por línea, sin nada más; los códigos no están numerados.
- Al conectarse, «No tengo acceso a este medio» propone el otro medio activo y después los códigos de emergencia, que no se mencionan en ningún sitio antes.
- La casilla «Recordar este dispositivo durante 30 días» evita pedir el código durante ese tiempo. «Olvidar mis dispositivos» anula esta dispensa y cierra las demás sesiones, igual que cualquier cambio de contraseña o adición de un medio. Este botón retira además los [asistentes conectados](assistants.md) a la cuenta.

## Obligación

Se configura en Ajustes › Seguridad (persona, administradores, todos). Las personas afectadas ven un recordatorio durante 14 días a partir de su primera página vista; después solo queda accesible la activación. Los externos no están afectados.

Un administrador sujeto a la obligación debe tener la aplicación y no puede retirarla. El correo solo no basta, pero puede añadirse a ella: un administrador que solo tiene el correo se sigue conectando con un código por correo y, pasado el plazo, solo accede a la página para añadir la aplicación. Para las demás cuentas basta cualquiera de los dos medios. Sin obligación, un administrador puede elegir.

## Cambio de dirección de correo

Cambiar la dirección de una cuenta que recibe sus códigos por correo exige además el permiso «Asignar permisos». Para cambiar la suya, retire primero el medio por correo, después de haber añadido la aplicación si es el único que tiene.

Después de un cambio de dirección, se envía un aviso a la dirección antigua, si la instancia envía correos. No lo hay cuando un administrador cambia la dirección de otra persona.

## Bloqueo y recuperación

- Tras 10 códigos erróneos, la cuenta se bloquea 5 minutos, sea cual sea la sesión. El bloqueo se anota en el diario.
- Tras 30 códigos rechazados en 24 horas, la cuenta se bloquea 24 horas. La persona recibe un correo en el primer bloqueo. «He olvidado la contraseña» (contraseña nueva) levanta el bloqueo.
- Si la persona ya no tiene acceso a su cuenta, un administrador (permiso «Asignar permisos») pulsa «Retirar la autenticación en dos pasos» en Usuarios y después envía un nuevo enlace de acceso.
- Para el último administrador, ejecute en el servidor el comando siguiente, que además hace administradora la cuenta: `docker compose exec app python manage.py create_admin adresse --remove-two-factor`.

*Traducción automática, correcciones bienvenidas.*
