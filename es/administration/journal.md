# Diario

La página **Diario** está disponible para las personas que tienen el permiso correspondiente. Cada línea corresponde a una acción: fecha, nivel, usuario, módulo, acción, elemento, detalle. Permite buscar por palabra, filtrar por nivel (el elegido y los más graves) o por módulo, y ordenar por columna.

| Nivel | Qué se anota | Conservación predeterminada |
|---|---|---|
| Critical | Página con error (detalle técnico en `docker compose logs app`), conexión bloqueada tras demasiadas contraseñas erróneas. | 180 días |
| Warning | Además: permisos, enlaces de acceso, cuentas desactivadas, supresiones y cualquier cambio de un elemento pasado (con el valor anterior). | 90 días |
| Info | Además: publicaciones, anulaciones, cambios de ajustes, cuentas creadas. Nivel predeterminado. | 30 días |
| Debug | Además: cada creación, modificación y asignación. El diario crece deprisa. | 15 días |

El nivel se elige en Ajustes, «Registro y depuración». Solo se aplica a las líneas nuevas, y los niveles inferiores no se muestran. Las contraseñas, teléfonos, motivos de ausencia y contactos nunca se copian; solo se anota que han cambiado.

Las duraciones de conservación se configuran en el mismo sitio, en días, una por nivel (0: no se borra nunca), sin límite común. La CNIL (autoridad francesa de protección de datos) recomienda conservar un diario entre 6 meses y 1 año. Las líneas caducadas se borran una vez al día, en la primera visita. El diario se guarda en la base de datos y se incluye en las copias de seguridad; no hay que prever ninguna rotación de archivos.

*Traducción automática, correcciones bienvenidas.*
