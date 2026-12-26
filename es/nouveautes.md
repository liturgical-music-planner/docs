# Novedades

Los cambios de cada versión están en la
[página de versiones](https://github.com/liturgical-music-planner/lmp/releases).

## 0.2.0

- Asistente de instalación en el navegador.
- Servidor de correo y zona horaria configurados en la aplicación.
- Solo se acepta el dominio de `URL_PUBLIQUE`.
- Copias de seguridad en varias ubicaciones, conexión con Nextcloud sin escribir contraseña, ejecución sin necesidad de visitas, carpeta del servidor a elegir.
- Los datos de contacto de una solicitud de órgano aceptada se conservan mientras la misma dirección de correo siga reservando.
- Desaparece el aviso «HSTS desactivado»; «borrado automático no activado» pasa a ser una advertencia.
- Los idiomas de las celebraciones pasan a ser una opción.
- Un momento puede reutilizar la partitura de otro, por ejemplo la aclamación la del salmo.
- Un programa hecho fuera de la aplicación se puede enviar en PDF.
- Lecturas de AELF en la página de la celebración.
- Calendario litúrgico: importación con vista previa y comparación con AELF.
- Comprobación de versiones nuevas, que se puede desactivar, con los comandos de actualización.
- Borrado automático ampliado a las reservas introducidas por la gestión, y botón «Borrar a este solicitante».
- Aplicación en francés, italiano, español, inglés, alemán y neerlandés (traducciones automáticas, correcciones bienvenidas).

### 0.2.0-alpha.13

- [Búsqueda de cantos por su letra](utilisation/repertoire.md), y búsqueda mientras se escribe para [fusionar](utilisation/repertoire.md#cantos) dos fichas.
- [Exportación del repertorio](utilisation/repertoire.md#exportar): «Exportar todo» y filtros plegados.
- [Asignación de funciones](utilisation/attribution.md): filtros, elección directa en la cuadrícula, carga en barras, vista «Por persona» por franjas, que sustituye a la asignación a varias celebraciones.
- [Asignaciones habituales](utilisation/attribution.md#asignaciones-habituales).
- [Preparar los programas](utilisation/preparer-programmes.md): vistas Componer, Lista y Resumen, elección en un calendario.
- Momentos del programa tipo y [puestos](utilisation/offices.md#puestos-según-el-día) ajustados según el día.
- [Repetición](utilisation/offices.md#3-crear-las-celebraciones) de una celebración revisada.
- [Programas en PDF](utilisation/programmes.md#programas-de-un-periodo): filtros y «Mis programas».
- [Ficha de cancionero](utilisation/repertoire.md#ficha-de-un-cancionero), portadas, [anexos](utilisation/repertoire.md#anexos) y [acciones sobre varios elementos](utilisation/repertoire.md#actuar-sobre-varios-elementos).
- [Lugares vinculados](utilisation/offices.md#lugares-vinculados) y [cronograma de los órganos](utilisation/orgues.md#cronograma-por-órgano).
- [Directorio](utilisation/annuaire.md): cada línea abre una ficha.
- [Personas externas](utilisation/exterieurs.md#suprimir-una-ficha): un solo botón «Suprimir».
- [Ajustes](administration/reglages.md) agrupados.
- [Creación de una celebración](utilisation/offices.md#3-crear-las-celebraciones): hora vacía, y serie de un año cuando «Hasta el» está vacío.
- Programa tipo: [sin Gloria el 2 de noviembre, y casilla para la octava de Pascua](utilisation/repertoire.md#días-de-un-momento).
- [Asignación de funciones](utilisation/attribution.md): vista «Por persona» por franjas, carga solo en barras, página retirada del menú.
- [Preparar los programas](utilisation/preparer-programmes.md): copia a las celebraciones similares del día, partitura en ventana, resumen de una semana con agrupación, partitura retomada contada como introducida.
- [Publicación de la planificación](utilisation/offices.md#4-publicar): casilla para publicar también los programas terminados.
- [Partitura predeterminada](utilisation/repertoire.md#partitura-predeterminada), campo «Ordinario de la misa», anexos retirados de la lista, portadas y cantos archivados (opcional) en la exportación.
- [Órganos](utilisation/orgues.md#solapamientos): advertencia cuando un lugar ocupado ya tiene un órgano reservado.
- [Personas externas](utilisation/exterieurs.md#suprimir-una-ficha): botón «Liberar» antes de la supresión.
- [«Olvidar mis dispositivos»](administration/double-authentification.md) retira además los asistentes conectados.
- Tarjeta «Volver a ejecutar el asistente de configuración» en los ajustes.
- [Asistentes conectados (MCP)](administration/assistants.md): disponibles también en versión estable, desactivados de forma predeterminada, reservados a los administradores.

### 0.2.0-alpha.12

- Pantalla de [asignación de funciones](utilisation/attribution.md), en cuadrícula o por persona, con alertas y envío agrupado de los avisos.
- Página [«Preparar los programas»](utilisation/preparer-programmes.md): tres vistas, misa completa, notas de reunión, publicación agrupada.
- Instalaciones nuevas: la aplicación ya no tiene [permisos de administración sobre la base de datos](installation/docker-compose.md#cuentas-de-la-base-de-datos).
- Página [«Antes de instalar»](installation/avant-d-installer.md).
- Umbrales [«Cantado recientemente» y «Bien conocido»](utilisation/preparer-programmes.md#componer-un-programa) ajustables en Ajustes › Repertorio (8 semanas y 5 veces de forma predeterminada).
- [Cambio de dirección de correo](administration/double-authentification.md#cambio-de-dirección-de-correo): se envía un aviso a la dirección antigua, salvo cuando un administrador cambia la de otra persona.
- [Lecturas](utilisation/programmes.md#lecturas-de-aelf): en las primeras vísperas, el encabezado indica «Primeras vísperas:» seguido del nombre del día siguiente.
- Páginas más rápidas.

### 0.2.0-alpha.11

- Campo [«Misa»](utilisation/repertoire.md#ordinario-de-la-misa) en los cantos.
- [Letras](utilisation/repertoire.md#letras) en negrita y cursiva; extracción desde las partituras mejorada.
- [Hoja de cantos](utilisation/programmes.md#hoja-de-cantos) con las letras, ajuste activado de forma predeterminada.
- Lista de cantos agrupada; categoría, orden y agrupación de los cancioneros.
- [Cantorales personalizados](utilisation/repertoire.md#cantorales-personalizados), en PDF simple o para imprimir en librito.
- [Encabezado de los programas](utilisation/programmes.md#encabezado-del-pdf) modificable, y [programas de un periodo](utilisation/programmes.md#programas-de-un-periodo) en un PDF.
- [Ajustes](administration/reglages.md) ordenados en tarjetas, con búsqueda.
- [Instalación](installation/docker-compose.md) con una pregunta por pantalla, con restauración de una copia de seguridad.
- [Asistente de configuración](administration/reglages.md#asistente-de-configuración).

### 0.2.0-alpha.10

- [Exportación del repertorio](utilisation/repertoire.md) con filtros; importación con vista previa, historial y supresión de una importación.
- Planificación del mes: selección de varias celebraciones para [asignar o suprimir](utilisation/affecter.md), y asignación en toda una serie.
- Servidor de correo: certificado de una autoridad interna, y «Probar la conexión».
- [Conector MCP para asistentes](administration/assistants.md), reservado a los administradores.

Antes de actualizar, lea [Pasar de la 0.1 a la 0.2.0](installation/mise-a-jour.md).

*Traducción automática, correcciones bienvenidas.*
