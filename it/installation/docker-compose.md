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

## 3. Seguire la procedura guidata di installazione

Aprite l'indirizzo indicato in `URL_PUBLIQUE`. È [accettato](configuration.md#dominio-accettato) solo questo dominio. Finché non esiste alcun account, ogni pagina porta alla procedura guidata.

Chiede per prima cosa il codice di installazione: il valore di `JETON_INSTALLATION` in `.env` (il generatore lo crea e lo mostra) oppure, se è vuoto, il codice mostrato da:

```
docker compose logs app
```

Passaggi:

1. account amministratore, che dispone di tutti i permessi;
2. nome dell'organizzazione e fuso orario;
3. server di posta, facoltativo. «Verifica la connessione» e «Invia una prova» controllano quanto inserito, come in Impostazioni › Server di posta;
4. calendario liturgico, facoltativo: importare il calendario di base e [confrontarlo ogni giorno con AELF](../utilisation/calendrier-liturgique.md#confrontare-con-aelf);
5. fine.

Dopo la creazione dell'account, la procedura guidata risponde 404 a qualsiasi altra persona. Se la interrompete, completate le impostazioni nel menu Impostazioni.

## 4. Controllare

Accedete e aprite Impostazioni › Panoramica. Ogni avvertenza ha la sua [pagina di spiegazione](../verifications/index.md). Il pulsante «Verifica gli invii» prova l'e-mail e la destinazione dei backup. Configurate poi i [backup](sauvegardes.md).

## Nessun amministratore raggiungibile

In caso di emergenza, il comando [`create_admin`](commandes.md#create_admin), eseguito sul server, rende amministratore un account o ne crea uno.
