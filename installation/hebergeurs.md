# Installer chez un hébergeur

Procédures pour quelques hébergeurs français et européens, pour un NAS Synology et pour le service Elestio.

```{warning}
Ces procédures n'ont pas été testées avec LMP ; elles sont tirées de la documentation des hébergeurs, dont les interfaces peuvent avoir changé.
```

## Ce qu'il faut dans tous les cas

- Une machine ou un service qui exécute Docker Compose avec des volumes persistants : VPS, NAS ou service géré.
- Un nom de domaine qui pointe vers cette machine, et les ports 80 et 443 ouverts.
- Un fichier `.env` avec `BASE_MDP`, `CLE_SECRETE` et `URL_PUBLIQUE`, plus `COMPOSE_PROFILES=https` et `DOMAINE` pour le HTTPS intégré. Le [générateur](docker-compose.md) le produit et chaque variable est décrite dans [Configuration](configuration.md).
- Pour les e-mails, un service SMTP externe sur le port 587, réglé dans l'application.

## Choisir

| Hébergeur | Pays | Difficulté |
| --- | --- | --- |
| [Hostinger](#hostinger) | Lituanie | sans ligne de commande, non confirmé |
| [OVHcloud](#ovhcloud) | France | recommandé |
| [Scaleway](#scaleway) | France | SSH |
| [Infomaniak](#infomaniak) | Suisse | SSH, Docker à installer |
| [Hetzner](#hetzner) | Allemagne | SSH |
| [NAS Synology](#nas-synology) | chez vous | sans ligne de commande, réglages réseau à faire |
| [Elestio](#elestio) | serveur géré | sans ligne de commande |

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

## NAS Synology

À partir de DSM 7.2, Container Manager crée un projet à partir d'un fichier `compose.yaml`.

Notre fichier demande Docker Compose 2.23.1 ou plus récent. Si Container Manager embarque une version plus ancienne, il le refusera.

DSM occupe déjà les ports 80 et 443. N'activez pas le HTTPS intégré : laissez `COMPOSE_PROFILES` vide. Le HTTPS passe par le proxy inversé de DSM. Ce réglage est à vérifier.

1. Installez Container Manager.
2. Placez `compose.yaml` et le fichier `.env` dans un même dossier du NAS. Dans `.env`, `URL_PUBLIQUE` est l'adresse en `https://` de votre domaine.
3. Dans **Container Manager > Projet**, créez un projet à partir de ce dossier. Vérifiez que les variables de `.env` sont prises en compte.
4. Dans le proxy inversé de DSM, dirigez votre domaine en HTTPS vers `http://localhost:8000`. Le proxy doit remplir les conditions décrites dans [Votre propre proxy](proxy-https.md#votre-propre-proxy), en particulier les en-têtes et la taille des envois.
5. Sur votre box, redirigez les ports 80 et 443 vers le NAS.

Pour les e-mails, utilisez un service SMTP externe sur le port 587.

Sources : [notes de version de Container Manager](https://www.synology.com/fr-fr/releaseNote/ContainerManager), [paquet Container Manager](https://www.synology.com/fr-fr/dsm/packages/ContainerManager), [certificat Let's Encrypt impossible à obtenir ou à renouveler](https://kb.synology.com/en-us/DSM/tutorial/What_should_I_do_if_cannot_add_renew_lets_encrypt) (en anglais).

## Elestio

Elestio déploie un fichier `compose.yaml` tel quel sur un serveur qu'il gère, sans ligne de commande. LMP n'y a pas été essayé ; le réglage du HTTPS et des variables de `.env` est à vérifier.

Le service d'envoi d'e-mails intégré est limité. Prévoyez un service SMTP externe.

Sources (en anglais) : [déploiement d'un compose](https://elest.io/cicd), [e-mails](https://docs.elest.io/platform/security/smtp/), [tarifs](https://elest.io/pricing).

## Hébergements qui ne conviennent pas

- Scalingo : les fichiers sont [effacés au redémarrage](https://doc.scalingo.com/platform/app/filesystem).
- Clever Cloud en mode Docker : [ni Compose ni stockage de fichiers](https://www.clever.cloud/developers/doc/deploy/applications/docker/).
- o2switch, offre mutualisée : [pas de Docker](https://faq.o2switch.fr/guides/webmastering/connexion-ssh/).
- alwaysdata, offre mutualisée : [Docker est réservé au Cloud privé](https://help.alwaysdata.com/fr/docs/developpement/docker/).
