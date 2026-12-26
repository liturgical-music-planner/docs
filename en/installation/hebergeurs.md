# Installing with a hosting provider

Procedures for a few French and European hosting providers, for a Synology NAS and for the Elestio service.

```{warning}
These procedures have not been tested with LMP; they are taken from the providers' documentation, and their interfaces may have changed.
```

## What you need in every case

- A machine or service that runs Docker Compose with persistent volumes: VPS, NAS or managed service.
- A domain name pointing to that machine, and ports 80 and 443 open.
- A `.env` file with `BASE_MDP`, `CLE_SECRETE` and `URL_PUBLIQUE`, plus `COMPOSE_PROFILES=https` and `DOMAINE` for the built-in HTTPS. The [generator](docker-compose.md) produces it and each variable is described in [Configuration](configuration.md).
- For e-mails, an external SMTP service on port 587, set in the application.

## Choosing

| Provider | Country | Difficulty |
| --- | --- | --- |
| [Hostinger](#hostinger) | Lithuania | no command line, not confirmed |
| [OVHcloud](#ovhcloud) | France | recommended |
| [Scaleway](#scaleway) | France | SSH |
| [Infomaniak](#infomaniak) | Switzerland | SSH, Docker to be installed |
| [Hetzner](#hetzner) | Germany | SSH |
| [Synology NAS](#synology-nas) | your premises | no command line, network settings to make |
| [Elestio](#elestio) | managed server | no command line |

## Hostinger

The Docker Manager tool installs from the browser. Support for the built-in HTTPS of our `compose.yaml` is not confirmed.

1. In hPanel, open **VPS > Manage > OS & Panel > Operating System > Change OS > Docker**. This operation wipes the server.
2. Open **Docker Manager > Compose**, then "Compose manually" or "Compose from URL".
3. Enter the contents of `compose.yaml` and the variables from the `.env` file, then click **Deploy**.

The first account is created with the [installation wizard](docker-compose.md). Set `JETON_INSTALLATION` in the variables so that you do not have to read the logs. E-mail sending there is limited to 5 messages a minute.

Sources: [first container with Docker Manager](https://www.hostinger.com/support/12040815-how-to-deploy-your-first-container-with-hostinger-docker-manager/), [port 25 blocked](https://www.hostinger.com/support/7854530-is-smtp-port-25-blocked-on-hostinger-vps/).

## OVHcloud

1. Order a VPS with the pre-installed "Docker" application. It is not offered in "Local Zones".
2. Connect over SSH with the credentials received by e-mail.
3. Check that `docker compose version` shows a version number.
4. Follow [Installing with Docker Compose](docker-compose.md).

Sources: [first steps with a pre-installed application](https://docs.ovhcloud.com/en/guides/bare-metal-cloud/virtual-private-servers/apps-first-steps), [Docker on a VPS](https://docs.ovhcloud.com/en/guides/bare-metal-cloud/virtual-private-servers/install-docker-on-vps).

## Scaleway

1. Add your SSH key, then create an Instance with the Docker "InstantApps" image.
2. In **Security groups**, tick **Enable SMTP**. Sending is blocked by default, including on port 587.
3. Follow [Installing with Docker Compose](docker-compose.md).

These points were read only in extracts. Check them in the sources: [Docker InstantApp](https://www.scaleway.com/en/docs/tutorials/docker-instantapp/), [sending e-mails](https://www.scaleway.com/en/docs/instances/how-to/send-emails-from-your-instance/).

## Infomaniak

1. Order a "VPS Lite" or a "Cloud VPS".
2. Install Docker by following the [Docker documentation](https://docs.docker.com/engine/install/).
3. In the Manager, under **Firewall**, open ports 80 and 443.
4. Follow [Installing with Docker Compose](docker-compose.md). As port 25 is blocked, use 587 or 465 for e-mails.

Source: [opening ports in the firewall](https://www.infomaniak.com/en/support/faq/2822/vps-cloud-vps-lite-allow-incoming-and-outgoing-ports-in-the-firewall).

## Hetzner

1. On console.hetzner.com, create a server with the "Docker CE" application, which includes Docker and Docker Compose.
2. Add your SSH key.
3. Follow [Installing with Docker Compose](docker-compose.md). Ports 25 and 465 are blocked; use 587 for e-mails.

Sources: [Docker CE application](https://docs.hetzner.com/cloud/apps/list/docker-ce), [frequently asked questions](https://docs.hetzner.com/cloud/servers/faq/).

## Synology NAS

From DSM 7.2, Container Manager creates a project from a `compose.yaml` file.

Our file requires Docker Compose 2.23.1 or later. If Container Manager ships an older version, it will refuse it.

DSM already occupies ports 80 and 443. Do not turn on the built-in HTTPS: leave `COMPOSE_PROFILES` empty. HTTPS goes through DSM's reverse proxy. This setting is to be checked.

1. Install Container Manager.
2. Put `compose.yaml` and the `.env` file in the same folder on the NAS. In `.env`, `URL_PUBLIQUE` is the `https://` address of your domain.
3. In **Container Manager > Project**, create a project from that folder. Check that the variables in `.env` are taken into account.
4. In DSM's reverse proxy, direct your domain over HTTPS to `http://localhost:8000`. The proxy must meet the conditions described in [Your own proxy](proxy-https.md#your-own-proxy), in particular the headers and upload size.
5. On your router, forward ports 80 and 443 to the NAS.

For e-mails, use an external SMTP service on port 587.

Sources: [Container Manager release notes](https://www.synology.com/fr-fr/releaseNote/ContainerManager), [Container Manager package](https://www.synology.com/fr-fr/dsm/packages/ContainerManager), [Let's Encrypt certificate cannot be obtained or renewed](https://kb.synology.com/en-us/DSM/tutorial/What_should_I_do_if_cannot_add_renew_lets_encrypt).

## Elestio

Elestio deploys a `compose.yaml` file as it is on a server it manages, without a command line. LMP has not been tried there; the HTTPS setting and the `.env` variables are to be checked.

The built-in e-mail sending service is limited. Plan on an external SMTP service.

Sources: [deploying a compose file](https://elest.io/cicd), [e-mails](https://docs.elest.io/platform/security/smtp/), [prices](https://elest.io/pricing).

## Hosting that is not suitable

- Scalingo: files are [erased at restart](https://doc.scalingo.com/platform/app/filesystem).
- Clever Cloud in Docker mode: [neither Compose nor file storage](https://www.clever.cloud/developers/doc/deploy/applications/docker/).
- o2switch, shared hosting: [no Docker](https://faq.o2switch.fr/guides/webmastering/connexion-ssh/).
- alwaysdata, shared hosting: [Docker is reserved for the private Cloud](https://help.alwaysdata.com/fr/docs/developpement/docker/).
