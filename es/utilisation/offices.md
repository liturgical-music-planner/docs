# Preparar las celebraciones

Cree primero los lugares, los tipos de celebración y las funciones, después las celebraciones, y publíquelas.

## 1. Lugares, tipos de celebración y funciones

Cree los **Lugares** y después los tipos en **Estructura de las celebraciones**, pestaña **Tipos de celebración**. Un tipo fija la duración, el lugar, las necesidades predeterminadas y, si está marcada la opción [celebraciones en varios idiomas](../administration/reglages.md#idiomas-de-las-celebraciones), los idiomas. Su campo **oficio AELF** (Misa, Oficio de lecturas, Laudes, Tercia, Sexta, Nona, Vísperas, Completas o Ninguno) indica los textos que propone el botón [«Lecturas»](programmes.md#lecturas-de-aelf) de sus celebraciones. Modificarlo no cambia las celebraciones existentes. Al crear un tipo, «Nuevo grupo» crea un grupo y vuelve al formulario. Lo que ya había escrito no se conserva: cree el grupo antes de rellenar el resto. Las celebraciones equivalentes (procesión o adoración eucarística) pueden compartir un tipo; el campo **Título** de la celebración precisa cuál.

Para reunir dos tipos usados, **Transferir** pasa todas las celebraciones de uno al otro tras confirmación, sin cambiar los equipos. El tipo vaciado se puede suprimir después.

Los **grupos** reúnen varios tipos en una pestaña de la planificación. Añada un tipo a un grupo con el botón «+» del grupo, que también permite crear uno, o arrastrándolo dentro con el ratón.

### Puestos según el día

En la ficha de un tipo de celebración, **Según el día**, debajo de cada número de personas, reserva ese número a ciertos días: «Domingos», «Domingos y solemnidades», «Domingos, solemnidades y fiestas» o «Entre semana (salvo solemnidades y fiestas)». También puede excluir el Adviento o la Cuaresma, e indicar el **número los demás días**. Por ejemplo: un organista el domingo, ninguno entre semana.

«Salvo durante el Adviento» y «salvo durante la Cuaresma» no se aplican a las solemnidades ni a las fiestas. La Semana Santa cuenta con la Cuaresma.

Las mismas opciones existen para los [momentos del programa tipo](repertoire.md#momentos-tiempos-y-programas-tipo).

La página **Funciones** enumera las competencias (organista, cantor…). Su orden es el de la visualización y se modifica con el asidero o con las flechas del teclado. En una pantalla pequeña, los botones Modificar, Transferir y Suprimir solo muestran su icono. Las dos primeras siguen visibles cuando falta sitio en la planificación del mes. Una instancia nueva solo contiene el tipo «Misa» y las funciones «Animador» y «Organista».

## 2. Atribuir las funciones

Marque las funciones de cada persona en Usuarios o Personas externas. Sin función, nadie se propone para una asignación.

Una función puede incluir otras. Si «director de coro» incluye «cantor», un director se propone para los puestos de cantor, pero un cantor no se propone para dirigir si esa función no está marcada.

### Funciones otorgadas por los modelos de permisos

El campo «Funciones otorgadas» de un modelo enumera las funciones que aporta (de forma predeterminada, el modelo «Organista» lleva la función del mismo nombre). Asignar el modelo a una cuenta le da esas funciones, necesarias para ofrecerse. Si una cuenta tiene el permiso de ofrecerse sin tener la función, la página de la celebración lo indica.

Retirar el modelo solo retira las funciones que había dado y que ningún otro modelo de la cuenta lleva. Una función marcada a mano permanece, y desmarcar a mano una función dada por un modelo la desvincula de él.

La modificación de un modelo asignado propone aplicarlo a los x usuarios que lo tienen. La lista, plegada, tiene una casilla por persona; las que tienen permisos personalizados a mano se señalan y aparecen desmarcadas. «Guardar y aplicar a» traslada a ellas solo los cambios (permisos y funciones). «Guardar sin tocar a los usuarios» solo afecta a las futuras asignaciones. Para abandonar un modelo usado, **Transferir** pasa las personas, los puestos y los tipos de celebración a otro y después lo suprime.

## 3. Crear las celebraciones

**Nueva celebración** crea una celebración sola o repetida, durante un año como máximo. Cada fecha es una celebración independiente.

En **Repetición**, elija:

- **Una vez**;
- **Ciertos días**: marque los días de la semana, o use «Todos» o «Semana» (de lunes a sábado). «Cada» espacia las semanas;
- **Cada mes**: el mismo día del mes, el mismo día de la semana (el 2.º domingo) o el último.

La serie termina en la fecha «Hasta el» o tras el número de celebraciones indicado. Si «Hasta el» está vacío, se toma la fecha de un año después de la primera. La aplicación muestra el número de celebraciones que se crearán y los momentos del programa previstos solo ciertos días.

Una sola serie basta para una misa diaria: el programa y los puestos de cada fecha siguen los ajustes del tipo para ese día.

En una serie de misas, no se crea ninguna celebración el Viernes Santo ni el Sábado Santo, salvo si marca el día.

Las [asignaciones habituales](attribution.md#asignaciones-habituales) cubren los puestos vacíos de las nuevas celebraciones.

Los valores del tipo elegido (duración, necesidades de personas, programa tipo) se muestran como texto indicativo. Un valor introducido se aplica a toda la serie; para el programa tipo, marque al menos un momento. La hora nunca se propone: escríbala. En la planificación, el «+» de una casilla abre la creación con la fecha y el tipo rellenados.

Cuando la opción «celebraciones en varios idiomas» está desmarcada, los idiomas no se piden ni se muestran. Cuando está marcada, los **idiomas** se marcan en la lista del botón «+ Idiomas», que permite buscar; sin elección, se aplican los del tipo. Sus iniciales siguen al nombre de la celebración, por ejemplo «Misa (FR, IT)». La planificación solo los muestra si difieren de los del tipo.

## Lugares vinculados

En la ficha de un lugar, **un evento aquí ocupa también** designa los lugares ocupados al mismo tiempo, por ejemplo una capilla abierta a la nave. El vínculo funciona en un solo sentido: para lo inverso, márquelo también en el otro lugar. Los vínculos no se encadenan: si A ocupa B y B ocupa C, A no ocupa C.

Cuando se crea, desplaza o restablece una celebración mientras otra ocupa al mismo tiempo el mismo lugar o un lugar vinculado, la aplicación avisa sin bloquear. Los [órganos](orgues.md#ocupación) tienen en cuenta estos vínculos.

## 4. Publicar

**Publicar** un periodo. La vista previa enumera las celebraciones afectadas, los puestos por cubrir y las personas a las que se avisará. Antes de publicarse, las celebraciones son borradores, invisibles para los cantores y organistas, y no se avisa a nadie.

Cuando hay programas del periodo terminados (todos los momentos rellenados) pero aún en borrador, aparece la casilla «Publicar también … programas terminados». Está desmarcada. Solo cuenta los programas que usted puede componer, incluidos los de celebraciones ya publicadas. Vale para todo el periodo elegido.

## Modificar y suprimir

- La modificación de una celebración de una serie solo afecta a ella, salvo si está marcada la opción «Trasladar estos cambios a las siguientes de la serie»; solo se trasladan los campos modificados.
- Cambiar la fecha o la hora pide una nueva confirmación a las personas asignadas, salvo en modo «De oficio».
- Retirar un puesto retira a la persona que lo ocupaba. Los puestos vacíos se retiran primero.
- **Suprimir** se aplica, desde una celebración, a esa fecha, a las siguientes o a toda la serie; desde la planificación, a todas las celebraciones de uno o varios tipos (botón «Todos los tipos») en un periodo, con la lista para comprobar. La supresión es definitiva.
- Un tipo, una función, un lugar o una persona externa en uso no se puede suprimir, pero se puede renombrar.
- Si se modifica una celebración a la vez desde dos sitios, gana el último guardado.
