# Installare con Docker Compose

## 1. Preparare i file

Aprite il [generatore](https://setup.liturgicalmusicplanner.org/). I file sono calcolati nel browser, nessun dato viene inviato. Il generatore è in francese.

| Campo | Funzione |
| --- | --- |
| Adresse publique | indirizzo del sito, senza percorso, per esempio `https://lmp.exemple.org` |
| HTTPS automatique | attiva il proxy fornito; l'indirizzo deve iniziare con `https://`, senza porta |
| Écoute de l'application (Réglages avancés) | `indirizzo:porta` sul server, `127.0.0.1:8000` per impostazione predefinita |

Cliccate su «Générer les fichiers», poi scaricate `compose.yaml` e `.env` e metteteli nella stessa cartella. Se il browser ha rinominato `.env`, ridategli questo nome.

`.env` contiene la password del database (`BASE_MDP`) e la chiave segreta (`CLE_SECRETE`), generate a caso. Conservatene una copia in un luogo sicuro. Su un'istanza esistente, non sostituite mai questi due valori.

## 2. Avviare

```
docker compose up -d
```

Il database viene inizializzato all'avvio.

### Account del database

Su una nuova installazione, l'applicazione usa l'account PostgreSQL `lmp`, senza permessi di amministrazione. Per amministrare PostgreSQL:

```
docker compose exec base psql -U postgres
```

L'account `postgres` non ha password. Serve solo dall'interno del contenitore `base`.

Un aggiornamento non chiede nulla e non cambia gli account di un'installazione esistente. Questa ottiene l'account senza permessi di amministrazione solo se [ripristinate il suo backup](sauvegardes.md#dal-browser-su-unistanza-nuova) su un'installazione nuova.

## 3. Seguire la procedura guidata di installazione

Aprite l'indirizzo indicato in `URL_PUBLIQUE`. È [accettato](configuration.md#dominio-accettato) solo questo dominio. Finché non esiste alcun account, ogni pagina porta alla procedura guidata.

Chiede per prima cosa il codice di installazione: il valore di `JETON_INSTALLATION` in `.env` (il generatore lo crea e lo mostra) oppure, se è vuoto, il codice mostrato da:

```
docker compose logs app
```

```{warning}
Il codice di installazione equivale a un accesso al server. Non condividetelo mai.
```

La procedura guidata pone una domanda per schermata. Propone prima «Nuova installazione» o «[Ripristina un backup](sauvegardes.md#dal-browser-su-unistanza-nuova)», poi chiede il codice.

Per una nuova installazione, chiede poi:

1. il vostro nome e cognome;
2. il vostro indirizzo e-mail;
3. la vostra password. L'account amministratore, che dispone di tutti i permessi, è creato a questo passaggio;
4. il nome dell'organizzazione;
5. la lingua;
6. il fuso orario.

Nell'ultima schermata, «Configura l'istanza» apre l'[assistente di configurazione](../administration/reglages.md#assistente-di-configurazione). «Più tardi» porta alla pagina iniziale. Il server di posta e il calendario liturgico si impostano nell'assistente di configurazione o nelle impostazioni.

Dopo la creazione dell'account, la procedura guidata di installazione risponde 404 a qualsiasi altra persona. Se la interrompete, completate le impostazioni nel menu Impostazioni.

## 4. Controllare

Accedete e aprite Impostazioni › Panoramica. Ogni avvertenza ha la sua [pagina di spiegazione](../verifications/index.md). Il pulsante «Verifica gli invii» prova l'e-mail e la destinazione dei backup. Configurate poi i [backup](sauvegardes.md).

## Nessun amministratore raggiungibile

In caso di emergenza, il comando [`create_admin`](commandes.md#create_admin), eseguito sul server, rende amministratore un account o ne crea uno.
