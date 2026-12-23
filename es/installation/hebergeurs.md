# Instalar en un proveedor de alojamiento

Procedimientos para algunos proveedores franceses y europeos, ordenados del más sencillo al más técnico.

```{warning}
Estos procedimientos no se han probado con LMP; proceden de la documentación de los proveedores, cuyas interfaces pueden haber cambiado.
```

## Lo que hace falta en todos los casos

- Un VPS (servidor virtual) con Docker Compose y volúmenes persistentes.
- Un nombre de dominio con un registro DNS A hacia el servidor, y los puertos 80 y 443 abiertos.
- Un archivo `.env` con `BASE_MDP`, `CLE_SECRETE`, `COMPOSE_PROFILES=https`, `DOMAINE` y `URL_PUBLIQUE`. El [generador](docker-compose.md) lo produce y cada variable se describe en [Configuración](configuration.md).
- Para los correos, un servicio SMTP externo en el puerto 587, configurado en la aplicación.

## Elegir

| Proveedor | País | Dificultad |
| --- | --- | --- |
| [Hostinger](#hostinger) | Lituania | sin línea de comandos, no confirmado |
| [OVHcloud](#ovhcloud) | Francia | recomendado |
| [Scaleway](#scaleway) | Francia | SSH |
| [Infomaniak](#infomaniak) | Suiza | SSH, hay que instalar Docker |
| [Hetzner](#hetzner) | Alemania | SSH |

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

## Alojamientos que no sirven

- Scalingo: los archivos se [borran al reiniciar](https://doc.scalingo.com/platform/app/filesystem).
- Clever Cloud en modo Docker: [ni Compose ni almacenamiento de archivos](https://www.clever.cloud/developers/doc/deploy/applications/docker/).
