# Installare presso un fornitore di hosting

Procedure per alcuni fornitori francesi ed europei, per un NAS Synology e per il servizio Elestio.

```{warning}
Queste procedure non sono state provate con LMP; sono tratte dalla documentazione dei fornitori, le cui interfacce possono essere cambiate.
```

## Cosa serve in ogni caso

- Una macchina o un servizio che esegua Docker Compose con volumi persistenti: VPS, NAS o servizio gestito.
- Un nome di dominio che punti a questa macchina, e le porte 80 e 443 aperte.
- Un file `.env` con `BASE_MDP`, `CLE_SECRETE` e `URL_PUBLIQUE`, più `COMPOSE_PROFILES=https` e `DOMAINE` per l'HTTPS integrato. Il [generatore](docker-compose.md) lo produce e ogni variabile è descritta in [Configurazione](configuration.md).
- Per le e-mail, un servizio SMTP esterno sulla porta 587, impostato nell'applicazione.

## Scegliere

| Fornitore | Paese | Difficoltà |
| --- | --- | --- |
| [Hostinger](#hostinger) | Lituania | senza riga di comando, non confermato |
| [OVHcloud](#ovhcloud) | Francia | consigliato |
| [Scaleway](#scaleway) | Francia | SSH |
| [Infomaniak](#infomaniak) | Svizzera | SSH, Docker da installare |
| [Hetzner](#hetzner) | Germania | SSH |
| [NAS Synology](#nas-synology) | a casa vostra | senza riga di comando, con impostazioni di rete da fare |
| [Elestio](#elestio) | server gestito | senza riga di comando |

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

## NAS Synology

Da DSM 7.2, Container Manager crea un progetto a partire da un file `compose.yaml`.

Il nostro file richiede Docker Compose 2.23.1 o più recente. Se Container Manager include una versione più vecchia, lo rifiuterà.

DSM occupa già le porte 80 e 443. Non attivate l'HTTPS integrato: lasciate `COMPOSE_PROFILES` vuoto. L'HTTPS passa dal proxy inverso di DSM. Questa impostazione è da verificare.

1. Installate Container Manager.
2. Mettete `compose.yaml` e il file `.env` in una stessa cartella del NAS. In `.env`, `URL_PUBLIQUE` è l'indirizzo in `https://` del vostro dominio.
3. In **Container Manager > Project**, create un progetto da questa cartella. Controllate che le variabili di `.env` siano prese in considerazione.
4. Nel proxy inverso di DSM, indirizzate il vostro dominio in HTTPS verso `http://localhost:8000`. Il proxy deve soddisfare le condizioni descritte in [HSTS con il vostro proxy](proxy-https.md#hsts-con-il-vostro-proxy), in particolare le intestazioni e la dimensione degli invii.
5. Sul vostro router, inoltrate le porte 80 e 443 al NAS.

Per le e-mail, usate un servizio SMTP esterno sulla porta 587.

Fonti: [note di versione di Container Manager](https://www.synology.com/fr-fr/releaseNote/ContainerManager) (in francese), [pacchetto Container Manager](https://www.synology.com/fr-fr/dsm/packages/ContainerManager) (in francese), [certificato Let's Encrypt impossibile da ottenere o rinnovare](https://kb.synology.com/en-us/DSM/tutorial/What_should_I_do_if_cannot_add_renew_lets_encrypt) (in inglese).

## Elestio

Elestio distribuisce un file `compose.yaml` così com'è su un server che gestisce, senza riga di comando. LMP non vi è stato provato; l'impostazione dell'HTTPS e delle variabili di `.env` è da verificare.

Il servizio di invio e-mail integrato è limitato. Prevedete un servizio SMTP esterno.

Fonti (in inglese): [distribuzione di un compose](https://elest.io/cicd), [e-mail](https://docs.elest.io/platform/security/smtp/), [prezzi](https://elest.io/pricing).

## Hosting non adatti

- Scalingo: i file sono [cancellati al riavvio](https://doc.scalingo.com/platform/app/filesystem).
- Clever Cloud in modalità Docker: [né Compose né archiviazione di file](https://www.clever.cloud/developers/doc/deploy/applications/docker/).
- o2switch, offerta condivisa: [niente Docker](https://faq.o2switch.fr/guides/webmastering/connexion-ssh/).
- alwaysdata, offerta condivisa: [Docker è riservato al Cloud privato](https://help.alwaysdata.com/fr/docs/developpement/docker/).
