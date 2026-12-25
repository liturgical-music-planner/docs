# Aggiornamento

1. Leggete le [novità](../nouveautes.md) della versione di destinazione.
2. Fate un backup con `docker compose exec -T app python manage.py backup`. I [backup](sauvegardes.md) devono essere stati configurati in Impostazioni › Backup. Annotate il nome del file mostrato e il numero della versione attuale.
3. In `compose.yaml`, modificate il numero di versione dell'immagine (riga `image: ghcr.io/liturgical-music-planner/lmp:…`).
4. Scaricate l'immagine e riavviate:

```
docker compose pull
docker compose up -d
```

Il database viene migrato all'avvio. Controllate poi Impostazioni › Panoramica.

## Passare dalla 0.1 alla 0.2.0

> 0.2.0: i comandi hanno nomi inglesi; modificate le vostre operazioni pianificate che usano i vecchi nomi.

| Vecchio | Nuovo |
| --- | --- |
| `sauvegarder` | `backup` |
| `--si-due` | `--if-due` |
| `--demarrage` | `--startup` |
| `--nouvelle-phrase` | `--new-passphrase` |
| `restaurer` | `restore` |
| `--emplacement` | `--destination` |
| `creer_responsable` | `create_admin` |
| `--prenom` | `--first-name` |
| `--nom` | `--last-name` |
| `--retirer-double-auth` | `--remove-two-factor` |
| `effacer_donnees` | `erase_data` |
| `doublons_email` | `duplicate_emails` |

Al passaggio 3, sostituite l'intero file `compose.yaml` con quello della 0.2.0, non solo il numero di versione. Tenete il vostro file `.env`: non sostituitelo con un file generato. Se avevate modificato `compose.yaml`, riportate le vostre modifiche.

- Le variabili `SMTP_*` e `FUSEAU` sono copiate nel database al primo avvio, poi ignorate. Controllate poi Impostazioni › Server di posta e Impostazioni › Lingua e calendario.
- È [accettato](configuration.md#dominio-accettato) solo il dominio di `URL_PUBLIQUE`. Un accesso tramite `localhost`, l'indirizzo IP o un altro nome dà un errore 400. Prima di aggiornare, controllate `URL_PUBLIQUE`, `DOMAINE` con il proxy fornito, o la [trasmissione dell'intestazione `Host`](proxy-https.md#il-vostro-proxy) da parte del vostro proxy.
- I [backup](sauvegardes.md) ora partono senza bisogno di visite. La destinazione attuale diventa una destinazione dell'elenco, senza inserire di nuovo i dati. Una vecchia riga di `crontab` con `backup --if-due` non serve più.
- Il servizio `app` ha un controllo di integrità, visibile con `docker compose ps`.
- L'opzione [celebrazioni in più lingue](../administration/reglages.md#lingue-delle-celebrazioni) resta selezionata.
- Se la gestione degli organi ha inserito prenotazioni con un nome digitato, la cancellazione automatica delle richieste d'organo si ferma. Controllate l'elenco «Da cancellare prossimamente» e attivatela di nuovo in Impostazioni › Dati personali.
- Il campo **Office AELF** è compilato per i tipi di celebrazione il cui nome inizia con messe, laudes, vêpres, complies… Controllatelo.
- Per il salmo e l'acclamazione, impostate «riprende lo spartito di» sul momento.
- Il server deve poter raggiungere `api.aelf.org` (letture e calendario) e GitHub (ricerca di nuove versioni).

## Tornare alla versione precedente

Rimettere il vecchio numero non basta, perché la struttura del database può essere cambiata. Bisogna anche ripristinare il backup del passaggio 2; i dati inseriti dopo vanno persi. Rimettete il vecchio numero in `compose.yaml`, poi:

```
docker compose pull
docker compose stop app
docker compose run --rm app python manage.py restore lmp-AAAAMMJJ-HHMMSS.sauvegarde
docker compose up -d
```

Il comando chiede di digitare `RESTAURER`, poi la passphrase (vedi [Ripristinare](sauvegardes.md#ripristinare)). Se poi l'applicazione indica che gli invii sono sospesi, [riprendeteli](sauvegardes.md#riprendere-gli-invii).

*Traduzione automatica, correzioni benvenute.*
