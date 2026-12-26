# Installeren bij een hostingbedrijf

Werkwijzen voor enkele Franse en Europese hostingbedrijven, voor een Synology-NAS en voor de dienst Elestio.

```{warning}
Deze werkwijzen zijn niet met LMP getest; ze komen uit de documentatie van de hostingbedrijven, waarvan de schermen veranderd kunnen zijn.
```

## Wat u altijd nodig hebt

- Een machine of dienst die Docker Compose met blijvende volumes uitvoert: VPS, NAS of beheerde dienst.
- Een domeinnaam die naar die machine wijst, en de poorten 80 en 443 open.
- Een bestand `.env` met `BASE_MDP`, `CLE_SECRETE` en `URL_PUBLIQUE`, plus `COMPOSE_PROFILES=https` en `DOMAINE` voor de ingebouwde HTTPS. De [generator](docker-compose.md) maakt het en elke variabele is beschreven bij [Configuratie](configuration.md).
- Voor de e-mails een externe SMTP-dienst op poort 587, in te stellen in de toepassing.

## Kiezen

| Hostingbedrijf | Land | Moeilijkheid |
| --- | --- | --- |
| [Hostinger](#hostinger) | Litouwen | zonder opdrachtregel, niet bevestigd |
| [OVHcloud](#ovhcloud) | Frankrijk | aanbevolen |
| [Scaleway](#scaleway) | Frankrijk | SSH |
| [Infomaniak](#infomaniak) | Zwitserland | SSH, Docker zelf installeren |
| [Hetzner](#hetzner) | Duitsland | SSH |
| [Synology-NAS](#synology-nas) | bij u thuis | zonder opdrachtregel, netwerkinstellingen nodig |
| [Elestio](#elestio) | beheerde server | zonder opdrachtregel |

## Hostinger

Het hulpmiddel Docker Manager installeert vanuit de browser. Dat de ingebouwde HTTPS van ons `compose.yaml` werkt, is niet bevestigd.

1. Open in hPanel **VPS > Manage > OS & Panel > Operating System > Change OS > Docker**. Dit wist de server.
2. Open **Docker Manager > Compose**, dan ‘Compose manually’ of ‘Compose from URL’.
3. Geef de inhoud van `compose.yaml` en de variabelen van `.env` op en klik op **Deploy**.

Het eerste account maakt u aan met de [installatieassistent](docker-compose.md). Stel `JETON_INSTALLATION` in bij de variabelen, zodat u de logs niet hoeft te lezen. Het versturen van e-mails is er beperkt tot 5 berichten per minuut.

Bronnen (in het Engels): [eerste container met Docker Manager](https://www.hostinger.com/support/12040815-how-to-deploy-your-first-container-with-hostinger-docker-manager/), [poort 25 geblokkeerd](https://www.hostinger.com/support/7854530-is-smtp-port-25-blocked-on-hostinger-vps/).

## OVHcloud

1. Bestel een VPS met de vooraf geïnstalleerde toepassing ‘Docker’. Die wordt niet aangeboden in de ‘Local Zones’.
2. Meld u via SSH aan met de gegevens die u per e-mail hebt gekregen.
3. Controleer dat `docker compose version` een versienummer toont.
4. Volg [Installeren met Docker Compose](docker-compose.md).

Bronnen (in het Engels): [eerste stappen met een vooraf geïnstalleerde toepassing](https://docs.ovhcloud.com/en/guides/bare-metal-cloud/virtual-private-servers/apps-first-steps), [Docker op een VPS](https://docs.ovhcloud.com/en/guides/bare-metal-cloud/virtual-private-servers/install-docker-on-vps).

## Scaleway

1. Voeg uw SSH-sleutel toe en maak een Instance aan met het image ‘InstantApps’ Docker.
2. Vink bij **Security groups** **Enable SMTP** aan. Verzenden is standaard geblokkeerd, ook op poort 587.
3. Volg [Installeren met Docker Compose](docker-compose.md).

Deze punten zijn alleen uit fragmenten gelezen. Controleer ze in de bronnen (in het Engels): [Docker InstantApp](https://www.scaleway.com/en/docs/tutorials/docker-instantapp/), [e-mails versturen](https://www.scaleway.com/en/docs/instances/how-to/send-emails-from-your-instance/).

## Infomaniak

1. Bestel een ‘VPS Lite’ of een ‘Cloud VPS’.
2. Installeer Docker volgens de [documentatie van Docker](https://docs.docker.com/engine/install/).
3. Open in de Manager, rubriek **Firewall**, de poorten 80 en 443.
4. Volg [Installeren met Docker Compose](docker-compose.md). Omdat poort 25 geblokkeerd is, gebruikt u 587 of 465 voor de e-mails.

Bron (in het Engels): [poorten openen in de firewall](https://www.infomaniak.com/en/support/faq/2822/vps-cloud-vps-lite-allow-incoming-and-outgoing-ports-in-the-firewall).

## Hetzner

1. Maak op console.hetzner.com een server aan met de toepassing ‘Docker CE’, die Docker en Docker Compose bevat.
2. Voeg uw SSH-sleutel toe.
3. Volg [Installeren met Docker Compose](docker-compose.md). De poorten 25 en 465 zijn geblokkeerd, gebruik 587 voor de e-mails.

Bronnen (in het Engels): [toepassing Docker CE](https://docs.hetzner.com/cloud/apps/list/docker-ce), [veelgestelde vragen](https://docs.hetzner.com/cloud/servers/faq/).

## Synology-NAS

Vanaf DSM 7.2 maakt Container Manager een project aan vanuit een `compose.yaml`-bestand.

Ons bestand vraagt Docker Compose 2.23.1 of recenter. Als Container Manager een oudere versie bevat, weigert hij het.

DSM gebruikt de poorten 80 en 443 al. Zet de ingebouwde HTTPS niet aan: laat `COMPOSE_PROFILES` leeg. HTTPS loopt via de omgekeerde proxy van DSM. Deze instelling moet worden nagegaan.

1. Installeer Container Manager.
2. Zet `compose.yaml` en het bestand `.env` in dezelfde map op de NAS. In `.env` is `URL_PUBLIQUE` het `https://`-adres van uw domein.
3. Maak in **Container Manager > Project** een project aan vanuit deze map. Controleer dat de variabelen van `.env` worden overgenomen.
4. Stuur in de omgekeerde proxy van DSM uw domein in HTTPS door naar `http://localhost:8000`. De proxy moet voldoen aan de voorwaarden in [Uw eigen proxy](proxy-https.md#uw-eigen-proxy), in het bijzonder voor de headers en de grootte van uploads.
5. Stuur op uw modem de poorten 80 en 443 door naar de NAS.

Gebruik voor de e-mails een externe SMTP-dienst op poort 587.

Bronnen: [releasenotes van Container Manager](https://www.synology.com/fr-fr/releaseNote/ContainerManager), [pakket Container Manager](https://www.synology.com/fr-fr/dsm/packages/ContainerManager) (in het Frans), [Let's Encrypt-certificaat niet te verkrijgen of te vernieuwen](https://kb.synology.com/en-us/DSM/tutorial/What_should_I_do_if_cannot_add_renew_lets_encrypt) (in het Engels).

## Elestio

Elestio zet een `compose.yaml`-bestand ongewijzigd op een server die het beheert, zonder opdrachtregel. LMP is er niet getest; de instelling van HTTPS en van de variabelen van `.env` moet worden nagegaan.

De ingebouwde dienst voor het versturen van e-mails is beperkt. Voorzie een externe SMTP-dienst.

Bronnen (in het Engels): [een compose uitrollen](https://elest.io/cicd), [e-mails](https://docs.elest.io/platform/security/smtp/), [prijzen](https://elest.io/pricing).

## Hosting die niet geschikt is

- Scalingo: de bestanden worden [bij een herstart gewist](https://doc.scalingo.com/platform/app/filesystem).
- Clever Cloud in Docker-modus: [geen Compose en geen opslag van bestanden](https://www.clever.cloud/developers/doc/deploy/applications/docker/).
- o2switch, gedeelde hosting: [geen Docker](https://faq.o2switch.fr/guides/webmastering/connexion-ssh/).
- alwaysdata, gedeelde hosting: [Docker is voorbehouden aan de Cloud privé](https://help.alwaysdata.com/fr/docs/developpement/docker/).
