# Antes de instalar

Liturgical Music Planner, o LMP, es una aplicación web libre para planificar la música litúrgica: celebraciones, repertorio y partituras, órganos, directorio. Se instala en un servidor. Esta página ayuda a decidir si puede hacerlo.

## Probar primero

La demostración está en esta dirección: <https://demo.liturgicalmusicplanner.org>. No hay que instalar nada.

- La página de conexión muestra cuentas inventadas.
- La demostración se puede consultar. No se puede modificar nada.
- Los datos se restablecen cada noche a las 3, hora de París.

## Quién puede instalar

En general, la instalación exige escribir comandos en un servidor. Si nunca lo ha hecho, pida ayuda: un voluntario que administre servidores, un informático o el servicio de informática de la diócesis.

La persona que usa la aplicación no necesita ser quien la instala.

La persona que instala debe saber:

- conectarse al servidor a distancia y ejecutar comandos;
- configurar el nombre de dominio y los puertos de red;
- colocar en el servidor los dos archivos preparados por el [generador](https://setup.liturgicalmusicplanner.org/).

Algunos [proveedores de alojamiento](hebergeurs.md) permiten instalar sin línea de comandos. Estos procedimientos no se han probado con LMP.

## Qué hace falta

- Un servidor, es decir, un ordenador encendido permanentemente.
- Un nombre de dominio, es decir, la dirección del sitio, para acceder desde Internet.
- Una cuenta de envío de correos. Es opcional pero recomendable.
- Un almacenamiento en línea para las copias de seguridad, fuera del servidor. Es opcional.

El detalle técnico está en los [requisitos previos](prerequis.md).

### Memoria y disco

La aplicación y su base de datos usan unos 200 MB de memoria en reposo. No se ha medido el consumo con mucha carga. Prevea 2 GB de memoria.

Las imágenes Docker, es decir, los archivos del programa, ocupan aproximadamente 1 GB de disco. A ello se suman las partituras. Prevea 20 GB de disco.

## El coste y el tiempo

El programa es gratuito, con licencia AGPL-3.0. Los precios siguientes se consultaron el 25 de diciembre de 2026. Compruébelos antes de contratar.

| Gasto | Precio orientativo |
| --- | --- |
| Servidor pequeño | unos 5 a 12 € al mes, según el proveedor, el compromiso y el IVA |
| Nombre de dominio en `.fr` | unos 10 € al año |

Según el proveedor, el envío de correos también puede ser de pago.

La duración de una instalación y el tiempo de mantenimiento al mes aún no se han medido.

## Después de la instalación

Alguien tiene que ocuparse de la aplicación a lo largo del tiempo.

- Configurar las [copias de seguridad](sauvegardes.md). Van cifradas con una frase secreta. Sin esa frase, son ilegibles.
- Guardar fuera del servidor la frase secreta y el archivo de ajustes `.env`.
- Hacer las [actualizaciones](mise-a-jour.md), después de una copia de seguridad.
- [Restaurar](sauvegardes.md#restaurar) en caso de avería.
- Reservar el acceso al servidor a personas de confianza. Ese acceso da todos los permisos sobre la aplicación.

## Los datos personales

La aplicación guarda nombres y direcciones. Se aplica el RGPD, el reglamento europeo de protección de datos. Esta parte no es un asesoramiento jurídico.

Antes de abrir la aplicación a las personas:

1. Aclare con la diócesis quién es el responsable del tratamiento. Pregunte si hay un delegado de protección de datos (DPD). Es obligatorio sobre todo para los organismos públicos y los tratamientos a gran escala.
2. Inscriba el fichero en el [registro de actividades de tratamiento](https://www.cnil.fr/fr/RGPD-le-registre-des-activites-de-traitement) (en francés).
3. Informe a las personas. La CNIL, autoridad francesa de protección de datos, da [ejemplos de cláusulas informativas](https://www.cnil.fr/fr/passer-laction/rgpd-exemples-de-mentions-dinformation).
4. Elija la base jurídica, es decir, la razón que autoriza a guardar estos datos.
5. Trate como sensibles los datos que puedan revelar la religión.
6. Compruebe que un contrato de encargo del tratamiento le vincula con el proveedor de alojamiento (artículo 28 del RGPD). Suele figurar en sus condiciones.
7. Para los menores, recabe el consentimiento de los padres e introduzca lo mínimo. Vea la [recomendación de la CNIL sobre el consentimiento parental](https://www.cnil.fr/fr/recommandation-4-rechercher-le-consentement-dun-parent-pour-les-mineurs-de-moins-de-15-ans).

La aplicación permite redactar las páginas de aviso legal, datos personales y cookies (vea [Información y consentimiento](../administration/information-et-accord.md)). Permite además configurar las duraciones de conservación y anonimizar una cuenta. El borrado automático debe activarse en los ajustes.

## Si no puede instalarla

Pruebe la demostración para ver si la aplicación le conviene. Después busque una persona o un servicio que acepte alojarla para usted.


*Traducción automática, correcciones bienvenidas.*
