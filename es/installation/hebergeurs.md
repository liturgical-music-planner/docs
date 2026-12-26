# Instalar en un proveedor de alojamiento

Procedimientos para algunos proveedores franceses y europeos, para un NAS Synology y para el servicio Elestio.

```{warning}
Estos procedimientos no se han probado con LMP; proceden de la documentación de los proveedores, cuyas interfaces pueden haber cambiado.
```

## Lo que hace falta en todos los casos

- Una máquina o un servicio que ejecute Docker Compose con volúmenes persistentes: VPS (servidor virtual), NAS o servicio gestionado.
- Un nombre de dominio que apunte a esa máquina, y los puertos 80 y 443 abiertos.
- Un archivo `.env` con `BASE_MDP`, `CLE_SECRETE` y `URL_PUBLIQUE`, más `COMPOSE_PROFILES=https` y `DOMAINE` para el HTTPS integrado. El [generador](docker-compose.md) lo produce y cada variable se describe en [Configuración](configuration.md).
- Para los correos, un servicio SMTP externo en el puerto 587, configurado en la aplicación.

## Elegir

| Proveedor | País | Dificultad |
| --- | --- | --- |
| [Hostinger](#hostinger) | Lituania | sin línea de comandos, no confirmado |
| [OVHcloud](#ovhcloud) | Francia | recomendado |
| [Scaleway](#scaleway) | Francia | SSH |
| [Infomaniak](#infomaniak) | Suiza | SSH, hay que instalar Docker |
| [Hetzner](#hetzner) | Alemania | SSH |
| [NAS Synology](#nas-synology) | en su casa | sin línea de comandos, con ajustes de red |
| [Elestio](#elestio) | servidor gestionado | sin línea de comandos |

## Hostinger

La herramienta Docker Manager instala desde el navegador. No está confirmado que admita el HTTPS integrado de nuestro `compose.yaml`.

1. En hPanel, abra **VPS > Manage > OS & Panel > Operating System > Change OS > Docker**. Esta operación borra el servidor.
2. Abra **Docker Manager > Compose** y después «Compose manually» o «Compose from URL».
3. Indique el contenido de `compose.yaml` y las variables del archivo `.env`, y pulse **Deploy**.

La primera cuenta se crea con el [asistente de instalación](docker-compose.md). Defina `JETON_INSTALLATION` en las variables para no tener que leer los registros. El envío de correos está limitado a 5 mensajes por minuto.

Fuentes (en inglés): [primer contenedor con Docker Manager](https://www.hostinger.com/support/12040815-how-to-deploy-your-first-container-with-hostinger-docker-manager/), [puerto 25 bloqueado](https://www.hostinger.com/support/7854530-is-smtp-port-25-blocked-on-hostinger-vps/).

## OVHcloud

1. Contrate un VPS con la aplicación preinstalada «Docker». No se ofrece en las «Local Zones».
2. Conéctese por SSH con las credenciales recibidas por correo.
3. Compruebe que `docker compose version` muestra un número de versión.
4. Siga [Instalar con Docker Compose](docker-compose.md).

Fuentes (en inglés): [primeros pasos con una aplicación preinstalada](https://docs.ovhcloud.com/en/guides/bare-metal-cloud/virtual-private-servers/apps-first-steps), [Docker en un VPS](https://docs.ovhcloud.com/en/guides/bare-metal-cloud/virtual-private-servers/install-docker-on-vps).

## Scaleway

1. Añada su clave SSH y cree una Instance con la imagen «InstantApps» Docker.
2. En **Security groups**, marque **Enable SMTP**. El envío está bloqueado de forma predeterminada, incluso en el puerto 587.
3. Siga [Instalar con Docker Compose](docker-compose.md).

Estos puntos solo se han leído en extractos. Compruébelos en las fuentes (en inglés): [Docker InstantApp](https://www.scaleway.com/en/docs/tutorials/docker-instantapp/), [envío de correos](https://www.scaleway.com/en/docs/instances/how-to/send-emails-from-your-instance/).

## Infomaniak

1. Contrate un «VPS Lite» o un «Cloud VPS».
2. Instale Docker siguiendo la [documentación de Docker](https://docs.docker.com/engine/install/).
3. En el Manager, apartado **Firewall**, abra los puertos 80 y 443.
4. Siga [Instalar con Docker Compose](docker-compose.md). Como el puerto 25 está bloqueado, use el 587 o el 465 para los correos.

Fuente (en inglés): [abrir puertos en el cortafuegos](https://www.infomaniak.com/en/support/faq/2822/vps-cloud-vps-lite-allow-incoming-and-outgoing-ports-in-the-firewall).

## Hetzner

1. En console.hetzner.com, cree un servidor con la aplicación «Docker CE», que incluye Docker y Docker Compose.
2. Añada su clave SSH.
3. Siga [Instalar con Docker Compose](docker-compose.md). Los puertos 25 y 465 están bloqueados; use el 587 para los correos.

Fuentes (en inglés): [aplicación Docker CE](https://docs.hetzner.com/cloud/apps/list/docker-ce), [preguntas frecuentes](https://docs.hetzner.com/cloud/servers/faq/).

## NAS Synology

A partir de DSM 7.2, Container Manager crea un proyecto a partir de un archivo `compose.yaml`.

Nuestro archivo exige Docker Compose 2.23.1 o posterior. Si Container Manager incluye una versión anterior, lo rechazará.

DSM ya ocupa los puertos 80 y 443. No active el HTTPS integrado: deje `COMPOSE_PROFILES` vacío. El HTTPS pasa por el proxy inverso de DSM. Este ajuste está por comprobar.

1. Instale Container Manager.
2. Coloque `compose.yaml` y el archivo `.env` en una misma carpeta del NAS. En `.env`, `URL_PUBLIQUE` es la dirección en `https://` de su dominio.
3. En **Container Manager > Proyecto**, cree un proyecto a partir de esa carpeta. Compruebe que se tienen en cuenta las variables de `.env`.
4. En el proxy inverso de DSM, dirija su dominio en HTTPS a `http://localhost:8000`. El proxy debe cumplir las condiciones descritas en [Su propio proxy](proxy-https.md#su-propio-proxy), en particular las cabeceras y el tamaño de los envíos.
5. En su router, redirija los puertos 80 y 443 al NAS.

Para los correos, use un servicio SMTP externo en el puerto 587.

Fuentes: [notas de versión de Container Manager](https://www.synology.com/fr-fr/releaseNote/ContainerManager), [paquete Container Manager](https://www.synology.com/fr-fr/dsm/packages/ContainerManager) (en francés), [no se puede obtener o renovar el certificado Let's Encrypt](https://kb.synology.com/en-us/DSM/tutorial/What_should_I_do_if_cannot_add_renew_lets_encrypt) (en inglés).

## Elestio

Elestio despliega un archivo `compose.yaml` tal cual en un servidor que gestiona, sin línea de comandos. LMP no se ha probado allí; el ajuste del HTTPS y de las variables de `.env` está por comprobar.

El servicio de envío de correos integrado es limitado. Prevea un servicio SMTP externo.

Fuentes (en inglés): [despliegue de un compose](https://elest.io/cicd), [correos](https://docs.elest.io/platform/security/smtp/), [precios](https://elest.io/pricing).

## Alojamientos que no sirven

- Scalingo: los archivos se [borran al reiniciar](https://doc.scalingo.com/platform/app/filesystem).
- Clever Cloud en modo Docker: [ni Compose ni almacenamiento de archivos](https://www.clever.cloud/developers/doc/deploy/applications/docker/).
- o2switch, alojamiento compartido: [sin Docker](https://faq.o2switch.fr/guides/webmastering/connexion-ssh/).
- alwaysdata, alojamiento compartido: [Docker está reservado a la nube privada](https://help.alwaysdata.com/fr/docs/developpement/docker/).
