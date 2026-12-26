# Asignación de funciones

Esta página sirve para asignar personas a varias celebraciones, por ejemplo en una reunión. Requiere el permiso de asignar. Ábrala con **Asignar funciones** en la planificación, para el periodo mostrado. No está en el menú.

Cada elección se guarda al instante. No se avisa a nadie antes del botón **Avisar**. Las reglas de [asignación](affecter.md) son las mismas que en la página de una celebración.

Se proponen dos vistas: **Cuadrícula** y **Por persona**. La aplicación recuerda la última elegida.

## Filtros

La página muestra al principio las cuatro próximas semanas. Las celebraciones pasadas o anuladas nunca se muestran.

- **Del** y **Al**: el periodo, de un año como máximo.
- **Celebraciones**: un grupo o un tipo de celebración.
- **Días**: «Todos» o «Domingos y fiestas». Una misa vespertina de la víspera cuenta para el día siguiente.
- **Ocultar las celebraciones completas**: activado de forma predeterminada, solo en la vista Cuadrícula. Una celebración está completa cuando cada puesto tiene un nombre.

Un filtro se aplica en cuanto lo cambia.

## Cuadrícula

La cuadrícula tiene una línea por celebración y una columna por función.

1. Pulse en un nombre o en «Por cubrir». Se abre la lista de personas. «Buscar un nombre» la reduce.
2. Pulse en una persona. La elección se guarda.

«Cancelar» deshace esta elección. Entonces pueden aparecer atajos en «También:» para dar a la misma persona las demás celebraciones de la serie, o las del mismo día a la misma hora. Vea [Atajos](#atajos).

El botón «x puestos por cubrir» resalta esos puestos. «?» después de un nombre significa que la presencia no está confirmada. «!» antes de un nombre señala una alerta.

### Carga

En la vista Cuadrícula, **Carga en el periodo** muestra con barras el número de celebraciones de cada persona para una función, y las [reglas de carga](affecter.md#reglas-de-carga) superadas. **Carga: función** elige la función.

## Por persona

1. Elija la **Función**.
2. Pulse en una persona de la lista. Una barra indica su número de celebraciones en el periodo.
3. Las celebraciones se agrupan por franja, es decir, un día de la semana y una hora, por ejemplo «Todos los martes a las 10:00». «Poner en todas» asigna a la persona a las fechas de la franja en las que es posible. «Quitar de todas» la retira de sus fechas, tras confirmación. Ambos se refieren al periodo mostrado.
4. Abra una franja para tratar las excepciones: al pulsar una fecha se pone o se quita a la persona.

Las franjas poco frecuentes en el periodo quedan plegadas bajo «Otras franjas».

| Signo | Significado |
|---|---|
| ✓ | La persona está prevista. |
| ○ | El puesto está libre. |
| ▨ | Asignación imposible; se escribe el motivo. |
| • | El puesto lo ocupa otra persona. |

«Mes anterior» y «Mes siguiente» cambian de mes.

En la planificación, marque celebraciones y pulse «Asignar a…»: la vista Por persona se abre en su periodo, con el atajo «Las celebraciones seleccionadas». En la página de una celebración de una serie, los enlaces «Asignar a alguien en toda la serie» abren la vista Por persona en el mes de esa celebración.

## Atajos

Un atajo asigna a la persona a varias celebraciones futuras: toda una serie, todas las celebraciones de un mismo día a la misma hora, los domingos y fiestas, o las celebraciones seleccionadas en la planificación. El botón anuncia el número de asignaciones posibles e imposibles y pide confirmación. «Ver las imposibles» da el motivo celebración por celebración. Un atajo añade a la persona en puestos libres; no sustituye a nadie.

## Asignaciones habituales

Una asignación habitual recuerda que una persona desempeña una función, por ejemplo en la misa del martes a las 10 h. Cubre de antemano los puestos vacíos de las celebraciones futuras, incluidas las creadas más tarde. No sustituye a nadie. Cada fecha se confirma como cualquier otra asignación.

Créela en la vista Por persona, en **Asignaciones habituales**, con «Nueva asignación habitual»: persona, función, tipo de celebración, día, hora, fecha de inicio y, si lo desea, fecha de fin. El enlace «Guardar como asignación habitual» de una franja rellena estos campos.

- La lista indica las fechas futuras que se han quedado sin la persona, con el motivo (una ausencia, por ejemplo).
- «Modificar» cambia las fechas afectadas. La persona y la función no cambian: cree otra asignación habitual.
- «Detener» suprime la asignación habitual. Las asignaciones ya hechas se mantienen, salvo si marca su retirada.

Cuando se crea o desplaza una celebración y no se puede aplicar una asignación habitual, el puesto queda vacío y la aplicación lo indica.

## Alertas

El recuadro **Alertas** enumera las ausencias, las asignaciones al mismo tiempo y las personas que tienen varias funciones en la misma celebración.

## Avisar

**Avisar (n)** envía a cada persona afectada una sola notificación, y un correo si la instancia los envía. Los nombres se indican después de «Aún sin avisar». La lista comprende los cambios pendientes en las celebraciones que usted ve, incluidos los hechos por otras personas. Un cambio anulado antes del envío no se anuncia. Las celebraciones en borrador se anuncian al publicarse.

*Traducción automática, correcciones bienvenidas.*
