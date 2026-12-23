# Installare presso un fornitore di hosting

Procedure per alcuni fornitori francesi ed europei, ordinate dalla più semplice alla più tecnica.

```{warning}
Queste procedure non sono state provate con LMP; sono tratte dalla documentazione dei fornitori, le cui interfacce possono essere cambiate.
```

## Cosa serve in ogni caso

- Un VPS con Docker Compose e volumi persistenti.
- Un nome di dominio con un record DNS A verso il server, e le porte 80 e 443 aperte.
- Un file `.env` con `BASE_MDP`, `CLE_SECRETE`, `COMPOSE_PROFILES=https`, `DOMAINE` e `URL_PUBLIQUE`. Il [generatore](docker-compose.md) lo produce e ogni variabile è descritta in [Configurazione](configuration.md).
- Per le e-mail, un servizio SMTP esterno sulla porta 587, impostato nell'applicazione.

## Scegliere

| Fornitore | Paese | Difficoltà |
| --- | --- | --- |
| [Hostinger](#hostinger) | Lituania | senza riga di comando, non confermato |
| [OVHcloud](#ovhcloud) | Francia | consigliato |
| [Scaleway](#scaleway) | Francia | SSH |
| [Infomaniak](#infomaniak) | Svizzera | SSH, Docker da installare |
| [Hetzner](#hetzner) | Germania | SSH |

## Hostinger

Lo strumento Docker Manager installa dal browser. Il funzionamento dell'HTTPS integrato del nostro `compose.yaml` non è confermato.

1. In hPanel, aprite **VPS > Manage > OS & Panel > Operating System > Change OS > Docker**. Questa operazione cancella il server.
2. Aprite **Docker Manager > Compose**, poi «Compose manually» o «Compose from URL».
3. Indicate il contenuto di `compose.yaml` e le variabili del file `.env`, poi cliccate su **Deploy**.

Il primo account si crea con la [procedura guidata di installazione](docker-compose.md). Definite `JETON_INSTALLATION` tra le variabili per non dover leggere i log. L'invio di e-mail è limitato a 5 messaggi al minuto.

Fonti (in inglese): [primo contenitore con Docker Manager](https://www.hostinger.com/support/12040815-how-to-deploy-your-first-container-with-hostinger-docker-manager/), [porta 25 bloccata](https://www.hostinger.com/support/7854530-is-smtp-port-25-blocked-on-hostinger-vps/).

## OVHcloud

1. Ordinate un VPS con l'applicazione preinstallata «Docker». Non è offerta nelle «Local Zones».
2. Collegatevi in SSH con le credenziali ricevute per e-mail.
3. Controllate che `docker compose version` mostri un numero di versione.
4. Seguite [Installare con Docker Compose](docker-compose.md).

Fonti (in inglese): [primi passi con un'applicazione preinstallata](https://docs.ovhcloud.com/en/guides/bare-metal-cloud/virtual-private-servers/apps-first-steps), [Docker su un VPS](https://docs.ovhcloud.com/en/guides/bare-metal-cloud/virtual-private-servers/install-docker-on-vps).

## Scaleway

1. Aggiungete la vostra chiave SSH, poi create un'Instance con l'immagine «InstantApps» Docker.
2. In **Security groups**, selezionate **Enable SMTP**. L'invio è bloccato per impostazione predefinita, anche sulla porta 587.
3. Seguite [Installare con Docker Compose](docker-compose.md).

Questi punti sono stati letti solo per estratti. Controllateli nelle fonti (in inglese): [Docker InstantApp](https://www.scaleway.com/en/docs/tutorials/docker-instantapp/), [invio di e-mail](https://www.scaleway.com/en/docs/instances/how-to/send-emails-from-your-instance/).

## Infomaniak

1. Ordinate un «VPS Lite» o un «Cloud VPS».
2. Installate Docker seguendo la [documentazione di Docker](https://docs.docker.com/engine/install/).
3. Nel Manager, sezione **Firewall**, aprite le porte 80 e 443.
4. Seguite [Installare con Docker Compose](docker-compose.md). La porta 25 è bloccata: usate la 587 o la 465 per le e-mail.

Fonte (in inglese): [aprire porte nel firewall](https://www.infomaniak.com/en/support/faq/2822/vps-cloud-vps-lite-allow-incoming-and-outgoing-ports-in-the-firewall).

## Hetzner

1. Su console.hetzner.com, create un server con l'applicazione «Docker CE», che include Docker e Docker Compose.
2. Aggiungete la vostra chiave SSH.
3. Seguite [Installare con Docker Compose](docker-compose.md). Le porte 25 e 465 sono bloccate: usate la 587 per le e-mail.

Fonti (in inglese): [applicazione Docker CE](https://docs.hetzner.com/cloud/apps/list/docker-ce), [domande frequenti](https://docs.hetzner.com/cloud/servers/faq/).

## Hosting non adatti

- Scalingo: i file sono [cancellati al riavvio](https://doc.scalingo.com/platform/app/filesystem).
- Clever Cloud in modalità Docker: [né Compose né archiviazione di file](https://www.clever.cloud/developers/doc/deploy/applications/docker/).
