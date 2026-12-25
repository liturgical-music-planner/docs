# Configurazione

Il file `.env`, accanto a `compose.yaml`, contiene le impostazioni necessarie all'avvio. Applicate le modifiche con `docker compose up -d`. Hanno effetto solo le variabili che `compose.yaml` trasmette all'applicazione. Le altre impostazioni (organizzazione, fuso orario, server di posta, autenticazione a due fattori, conservazione dei dati, backup) si fanno nell'applicazione, menu Impostazioni.

## Indispensabili

| Variabile | Valore predefinito | Funzione |
| --- | --- | --- |
| `CLE_SECRETE` | nessuno (obbligatoria) | segreto dell'applicazione, almeno 50 caratteri |
| `BASE_MDP` | nessuno (obbligatoria) | password del database, almeno 16 caratteri |
| `URL_PUBLIQUE` | `http://localhost:8000` | indirizzo del sito, usato nelle e-mail e nei codici QR; è accettato solo il suo dominio |

Conservate una copia di `CLE_SECRETE` in un luogo sicuro, separata dai backup: questi non la contengono, e serve per [ripristinare su un server nuovo](sauvegardes.md#su-un-server-nuovo). Cifra i segreti dell'autenticazione a due fattori, come pure la password del server di posta, gli accessi alle destinazioni di backup e la passphrase dei backup salvati nelle impostazioni. Se viene persa o cambiata, tutti gli utenti sono disconnessi e questi segreti vanno inseriti di nuovo.

## Backup

| Variabile | Valore predefinito | Funzione |
| --- | --- | --- |
| `DOSSIER_HOTE_SAUVEGARDES` | vuoto (volume `sauvegardes`) | [cartella del server](sauvegardes.md#cartella-del-server) che riceve i backup; percorso che inizia con `/` o `./` |

## Primo avvio

| Variabile | Valore predefinito | Funzione |
| --- | --- | --- |
| `JETON_INSTALLATION` | vuoto | codice richiesto dalla [procedura guidata di installazione](docker-compose.md). Vuoto: l'applicazione ne calcola uno e lo mostra in `docker compose logs app` |

## Dominio accettato

L'applicazione risponde solo alle richieste indirizzate al dominio di `URL_PUBLIQUE`. Qualsiasi altro nome, compresi `localhost` o l'indirizzo IP del server, riceve un errore 400, a meno che `URL_PUBLIQUE` non lo indichi. Con il valore predefinito, aprite `http://localhost:8000` e non `http://127.0.0.1:8000`.

## Rete e HTTPS

| Variabile | Valore predefinito | Funzione |
| --- | --- | --- |
| `ECOUTE` | `127.0.0.1:8000` | indirizzo e porta su cui l'applicazione è in ascolto sul server |
| `COMPOSE_PROFILES` | vuoto | `https`: avvia il proxy HTTPS fornito |
| `DOMAINE` | `localhost` | nome di dominio del proxy fornito, identico a quello di `URL_PUBLIQUE` |
| `PROXYS_DE_CONFIANCE` | 1 se `URL_PUBLIQUE` è in https, altrimenti 0 | numero di proxy davanti all'applicazione |
| `HSTS` | spento | durata in secondi durante la quale il browser accetta solo l'HTTPS |
| `REDIRIGER_HTTPS` | spento | `1`: l'applicazione reindirizza HTTP verso HTTPS (inutile con il proxy fornito) |
| `CSP` | bloccante | `signaler`: la politica dei contenuti si limita a segnalare nella console del browser. Da usare solo se una schermata non funziona più, e da segnalare come anomalia. `appliquer` non ha effetto |

`HSTS` e `REDIRIGER_HTTPS` agiscono solo se `URL_PUBLIQUE` inizia con `https://`. Cominciate con `HSTS=3600`, perché i browser che hanno ricevuto l'intestazione la conservano per la durata indicata. Con l'HTTPS automatico, il generatore scrive `HSTS=31536000` (un anno).

Lasciate `ECOUTE` su `127.0.0.1`. Con un altro indirizzo, la porta dell'applicazione è raggiungibile dall'esterno e un visitatore può falsificare il proprio indirizzo IP. In tal caso limitate questa porta al vostro proxy con un firewall oppure, senza proxy, impostate `PROXYS_DE_CONFIANCE=0`.

## Variabili riprese dalla 0.1

`SMTP_HOTE`, `SMTP_PORT`, `SMTP_UTILISATEUR`, `SMTP_MDP`, `SMTP_EXPEDITEUR` e `FUSEAU` sono copiate nel database una sola volta, al primo avvio, poi ignorate. Il generatore non chiede né il server di posta né il fuso orario. Se il vostro `.env` contiene già queste variabili, vengono riprese durante l'[aggiornamento](mise-a-jour.md). Il server di posta si imposta in Impostazioni › Server di posta, il fuso orario in Impostazioni › Lingua e calendario. `compose.yaml` trasmette ancora queste variabili durante la 0.2.0.

## Inserimento dei valori

Il generatore scrive i valori tra virgolette e antepone una barra rovesciata a `\`, `"` e `$`. Se scrivete a mano, racchiudete tra apostrofi ogni valore che contiene `$` o `#`.

*Traduzione automatica, correzioni benvenute.*
