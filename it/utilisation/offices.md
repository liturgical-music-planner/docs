# Preparare le celebrazioni

Create prima i luoghi, i tipi di celebrazione e i ruoli, poi le celebrazioni, e pubblicatele.

## 1. Luoghi, tipi di celebrazione e ruoli

Create i **Luoghi**, poi i tipi in **Struttura delle celebrazioni**, scheda **Tipi di celebrazione**. Un tipo fissa la durata, il luogo, il fabbisogno predefinito e, se l'opzione [celebrazioni in più lingue](../administration/reglages.md#lingue-delle-celebrazioni) è selezionata, le lingue. Il suo campo **Office AELF** (Messa, Ufficio delle letture, Lodi mattutine, Terza, Sesta, Nona, Vespri, Compieta o Nessuno) indica i testi proposti dal pulsante [«Letture»](programmes.md#letture-aelf) delle sue celebrazioni. La modifica del tipo non cambia le celebrazioni esistenti. Durante la creazione di un tipo, «Nuovo gruppo» crea un gruppo e poi torna al modulo. Ciò che avevate già inserito non viene conservato: create il gruppo prima di compilare il resto. Celebrazioni equivalenti (processione o adorazione eucaristica) possono condividere un tipo, e il campo **Titolo** della celebrazione precisa quale.

Per riunire due tipi usati, **Trasferisci** fa passare tutte le celebrazioni dall'uno all'altro dopo conferma, senza cambiare le équipe. Il tipo svuotato può poi essere eliminato.

I **gruppi** riuniscono più tipi in una scheda del calendario. Aggiungete un tipo a un gruppo con il pulsante «+» del gruppo, che permette anche di crearne uno, o trascinandovelo dentro con il mouse.

La pagina **Ruoli** elenca le competenze (organista, cantore…). Il loro ordine è quello di visualizzazione e si modifica con la maniglia o con le frecce della tastiera. Su uno schermo piccolo, i pulsanti Modifica, Trasferisci ed Elimina mostrano solo l'icona. I primi due ruoli restano visibili quando manca spazio nel calendario del mese. Un'istanza nuova contiene solo il tipo «Messa» e i ruoli «Animatore» e «Organista».

## 2. Attribuire i ruoli

Spuntate i ruoli di ogni persona in Utenti o Esterni. Senza ruolo, nessuno è proposto per l'assegnazione.

Un ruolo può includerne altri. Se «direttore del coro» include «cantore», un direttore è proposto per i posti di cantore, ma un cantore non è proposto per dirigere se quel ruolo non è spuntato.

### Ruoli dati dai modelli di permessi

Il campo «Ruoli assegnati» di un modello elenca i ruoli che porta (per impostazione predefinita, il modello «Organista» porta il ruolo dello stesso nome). Assegnare il modello a un account gli dà questi ruoli, necessari per proporsi. Se un account ha il permesso di proporsi senza avere il ruolo, la pagina della celebrazione lo indica.

Rimuovere il modello toglie solo i ruoli che aveva dato e che nessun altro modello dell'account porta. Un ruolo spuntato a mano resta, e deselezionare a mano un ruolo dato da un modello lo stacca da quel modello.

La modifica di un modello assegnato propone di applicarla agli utenti che lo hanno. L'elenco, richiuso, ha una casella per persona; quelle i cui permessi sono stati personalizzati a mano sono segnalate e deselezionate. «Salva e applica a» riporta su di loro solo le modifiche (permessi e ruoli). «Salva senza toccare gli utenti» riguarda solo le assegnazioni future. Per abbandonare un modello in uso, **Trasferisci** fa passare le persone, i posti e i tipi di celebrazione a un altro, poi lo elimina.

## 3. Creare le celebrazioni

**Nuova celebrazione** crea una celebrazione singola o ripetuta, su un anno al massimo. Ogni data è una celebrazione indipendente.

La ripetizione è di uso comune (ogni settimana, l'ultima domenica…) o **personalizzata**: ogni tanti giorni, settimane (giorni spuntati) o mesi (stesso giorno del mese, stessa posizione come la 2a domenica, o l'ultima), con fine a una data o dopo un numero di celebrazioni.

I valori del tipo scelto (durata, persone necessarie, programma tipo) compaiono come testo indicativo. Un valore inserito si applica a tutta la serie; per il programma tipo, spuntate almeno un momento. Nel calendario, un clic su una casella vuota apre la creazione con la data, il tipo e l'ora compilati.

Quando l'opzione «celebrazioni in più lingue» è deselezionata, le lingue non sono né richieste né mostrate. Quando è selezionata, le **lingue** si spuntano nell'elenco del pulsante per aggiungere lingue, che permette la ricerca; senza scelta valgono quelle del tipo. Le loro sigle seguono il nome della celebrazione, per esempio «Messa (FR, IT)». Il calendario le mostra solo se differiscono da quelle del tipo.

## 4. Pubblicare

**Pubblica** un periodo. L'anteprima elenca le celebrazioni interessate, i posti da coprire e le persone che saranno avvisate. Prima della pubblicazione, le celebrazioni sono bozze, invisibili a cantori e organisti, e nessuno è avvisato.

## Modificare ed eliminare

- La modifica di una celebrazione di una serie riguarda solo quella, salvo se è spuntato «Riportare queste modifiche sulle successive della serie»; sono riportati solo i campi modificati.
- Cambiare la data o l'ora chiede una nuova conferma alle persone assegnate, salvo in modalità «d'ufficio».
- Togliere un posto rimuove la persona che lo occupava. I posti vuoti sono tolti per primi.
- **Elimina** si applica, da una celebrazione, a quella data, alle successive o a tutta la serie; dal calendario, a tutte le celebrazioni di uno o più tipi (pulsante «Tutti i tipi») in un periodo, con l'elenco da controllare. L'eliminazione è definitiva.
- Un tipo, un ruolo, un luogo o un esterno in uso non può essere eliminato, ma può essere rinominato.
- In caso di modifica contemporanea di una celebrazione, prevale l'ultimo salvataggio.
