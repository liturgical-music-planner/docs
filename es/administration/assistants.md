# Asistentes conectados (MCP)

El conector permite que un asistente de inteligencia artificial, por ejemplo Claude o ChatGPT, consulte la aplicación y, si usted lo autoriza, la modifique. Utiliza el protocolo MCP (*Model Context Protocol*), que sirve para conectar un asistente a una aplicación.

```{warning}
El conector transmite datos a un servicio exterior y puede permitir modificarlos. Haga una [copia de seguridad](../installation/sauvegardes.md) antes de autorizar la escritura.

- El asistente lee todo lo que ve la cuenta que lo autoriza, incluidos los nombres. Lo que lee va a parar a su editor, según las condiciones de este.
- Puede equivocarse, o seguir una instrucción oculta en un texto.
- Con la escritura, puede modificar o suprimir muchos elementos en pocos segundos.
```

El conector está disponible también en las versiones estables. Está desactivado de forma predeterminada y reservado a los administradores.

## Activar

1. Abra Ajustes › **Asistentes conectados (MCP)**.
2. Marque «Activar el conector para asistentes (MCP)».
3. La escritura se ajusta aparte, con «Autorizar la escritura por los asistentes». Déjela desmarcada para un asistente que solo lea.
4. Guarde. La página muestra la **Dirección que hay que dar al asistente**: es la dirección de su instancia seguida de `/mcp`.

## Conectar Claude o ChatGPT

1. En el asistente, añada un conector MCP y pegue la dirección. El lugar de este ajuste depende del asistente y de su suscripción: consulte su documentación.
2. El asistente abre su aplicación. Conéctese con una cuenta de administrador.
3. La página **Autorizar un asistente** indica el nombre de la aplicación que pide el acceso y la dirección de retorno. Ese nombre lo da la propia aplicación, no está verificado. Acepte solo si acaba de lanzar usted esta solicitud.
4. Si el asistente pide también escribir, aparece la casilla «Autorizar también la escritura». Está desmarcada. La escritura solo es posible si además está autorizada en los ajustes.
5. Pulse «Autorizar».

La aplicación usa OAuth: usted no copia ni contraseña ni token en el asistente.

Un asistente en línea debe poder llegar a su instancia por Internet. El acceso se deniega mientras la cuenta todavía tenga que activar la autenticación en dos pasos obligatoria o aceptar el uso de sus datos.

## Qué puede hacer el asistente

Actúa en nombre de la cuenta que lo ha autorizado, con sus permisos. Para crear una serie de celebraciones, debe dar una fecha de fin o un número de celebraciones.

| Ámbito | Lectura | Con la escritura |
|---|---|---|
| Repertorio | Buscar y ver los cantos. | Crear, modificar, archivar y suprimir un canto. |
| Cancioneros | Ver los cancioneros y su índice, leer las páginas del PDF. | Crear, modificar y suprimir un cancionero; completar y corregir su índice. |
| Planificación | Ver las celebraciones, los puestos y los voluntarios; proponer personas; mostrar la vista previa de una asignación o de una supresión. | Crear, modificar, anular, publicar y suprimir celebraciones; asignar; responder a un voluntario. |
| Programas | Ver un programa, proponer cantos, enumerar las partituras propuestas. | Componer y publicar un programa; responder a una partitura propuesta. |
| Órganos | Ver los órganos, las reservas y las solicitudes. | Reservar, modificar, anular; responder a una solicitud. |

Se avisa a las personas afectadas como cuando usted actúa en la aplicación. La publicación de celebraciones no se deshace. Después de una respuesta a una solicitud de órgano hecha por un asistente, no sale ningún correo: avise usted al solicitante sin cuenta.

## Qué no puede hacer

- Enviar un archivo PDF: las partituras y los cancioneros se depositan en la aplicación.
- Gestionar las cuentas, los roles o los ajustes.
- Exportar o importar el repertorio.

## Introducir el índice de un cancionero

1. En la aplicación, cree el cancionero o ábralo y después «Modificar» para depositar su PDF.
2. Autorice el asistente con la escritura.
3. Pídale que complete el índice de ese cancionero. Lee las páginas en grupos de 4 como máximo y añade las líneas en lotes de 30 como máximo.
4. Relea el índice. El texto de una página escaneada se reconoce automáticamente y puede contener errores. Las páginas del índice son las del PDF, no los números impresos.

## Retirar un acceso

- **Mi perfil › Asistentes autorizados**: «Retirar el acceso». Cada administrador ve allí los suyos.
- Cambiar de contraseña o pulsar «[Olvidar mis dispositivos](double-authentification.md)» retira todos los asistentes de la cuenta. Desactivar la cuenta o retirarle la condición de administrador, también.
- Desmarcar «Activar el conector» retira las autorizaciones de todos.
- Después de una [restauración](../installation/sauvegardes.md), hay que volver a autorizar los asistentes.

Las autorizaciones, las retiradas y cada escritura se anotan en el [diario](journal.md).


*Traducción automática, correcciones bienvenidas.*
