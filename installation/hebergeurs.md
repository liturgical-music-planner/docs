# Installer chez un hébergeur

Procédures pour quelques hébergeurs français et européens, classées de la plus simple à la plus technique.

```{warning}
Ces procédures n'ont pas été testées avec LMP ; elles sont tirées de la documentation des hébergeurs, dont les interfaces peuvent avoir changé.
```

## Ce qu'il faut dans tous les cas

- Un VPS avec Docker Compose et des volumes persistants.
- Un nom de domaine avec un enregistrement DNS A vers le serveur, et les ports 80 et 443 ouverts.
- Un fichier `.env` avec `BASE_MDP`, `CLE_SECRETE`, `COMPOSE_PROFILES=https`, `DOMAINE` et `URL_PUBLIQUE`. Le [générateur](docker-compose.md) le produit et chaque variable est décrite dans [Configuration](configuration.md).
- Pour les e-mails, un service SMTP externe sur le port 587, réglé dans l'application.

## Choisir

| Hébergeur | Pays | Difficulté |
| --- | --- | --- |
| [Hostinger](#hostinger) | Lituanie | sans ligne de commande, non confirmé |
| [OVHcloud](#ovhcloud) | France | recommandé |
| [Scaleway](#scaleway) | France | SSH |
| [Infomaniak](#infomaniak) | Suisse | SSH, Docker à installer |
| [Hetzner](#hetzner) | Allemagne | SSH |

## Hostinger

L'outil Docker Manager installe depuis le navigateur. La prise en charge du HTTPS intégré de notre `compose.yaml` n'est pas confirmée.

1. Dans hPanel, ouvrez **VPS > Manage > OS & Panel > Operating System > Change OS > Docker**. Cette opération efface le serveur.
2. Ouvrez **Docker Manager > Compose**, puis « Compose manually » ou « Compose from URL ».
3. Indiquez le contenu de `compose.yaml` et les variables du fichier `.env`, puis cliquez sur **Deploy**.

Le premier compte se crée avec l'[assistant d'installation](docker-compose.md). Définissez `JETON_INSTALLATION` dans les variables pour ne pas avoir à lire les journaux. L'envoi d'e-mails y est limité à 5 messages par minute.

Sources (en anglais) : [premier conteneur avec Docker Manager](https://www.hostinger.com/support/12040815-how-to-deploy-your-first-container-with-hostinger-docker-manager/), [port 25 bloqué](https://www.hostinger.com/support/7854530-is-smtp-port-25-blocked-on-hostinger-vps/).

## OVHcloud

1. Commandez un VPS avec l'application préinstallée « Docker ». Elle n'est pas proposée dans les « Local Zones ».
2. Connectez-vous en SSH avec les identifiants reçus par e-mail.
3. Vérifiez que `docker compose version` affiche un numéro de version.
4. Suivez [Installer avec Docker Compose](docker-compose.md).

Sources (en anglais) : [premiers pas avec une application préinstallée](https://docs.ovhcloud.com/en/guides/bare-metal-cloud/virtual-private-servers/apps-first-steps), [Docker sur un VPS](https://docs.ovhcloud.com/en/guides/bare-metal-cloud/virtual-private-servers/install-docker-on-vps).

## Scaleway

1. Ajoutez votre clé SSH, puis créez une Instance avec l'image « InstantApps » Docker.
2. Dans **Security groups**, cochez **Enable SMTP**. L'envoi est bloqué par défaut, y compris sur le port 587.
3. Suivez [Installer avec Docker Compose](docker-compose.md).

Ces points n'ont été lus que par extraits. Vérifiez-les dans les sources (en anglais) : [Docker InstantApp](https://www.scaleway.com/en/docs/tutorials/docker-instantapp/), [envoi d'e-mails](https://www.scaleway.com/en/docs/instances/how-to/send-emails-from-your-instance/).

## Infomaniak

1. Commandez un « VPS Lite » ou un « Cloud VPS ».
2. Installez Docker en suivant la [documentation de Docker](https://docs.docker.com/engine/install/).
3. Dans le Manager, rubrique **Firewall**, ouvrez les ports 80 et 443.
4. Suivez [Installer avec Docker Compose](docker-compose.md). Le port 25 étant bloqué, utilisez 587 ou 465 pour les e-mails.

Source (en anglais) : [ouvrir des ports dans le pare-feu](https://www.infomaniak.com/en/support/faq/2822/vps-cloud-vps-lite-allow-incoming-and-outgoing-ports-in-the-firewall).

## Hetzner

1. Sur console.hetzner.com, créez un serveur avec l'application « Docker CE », qui inclut Docker et Docker Compose.
2. Ajoutez votre clé SSH.
3. Suivez [Installer avec Docker Compose](docker-compose.md). Les ports 25 et 465 sont bloqués, utilisez le 587 pour les e-mails.

Sources (en anglais) : [application Docker CE](https://docs.hetzner.com/cloud/apps/list/docker-ce), [questions fréquentes](https://docs.hetzner.com/cloud/servers/faq/).

## Hébergements qui ne conviennent pas

- Scalingo : les fichiers sont [effacés au redémarrage](https://doc.scalingo.com/platform/app/filesystem).
- Clever Cloud en mode Docker : [ni Compose ni stockage de fichiers](https://www.clever.cloud/developers/doc/deploy/applications/docker/).
