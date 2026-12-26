# Preparare le celebrazioni

Create prima i luoghi, i tipi di celebrazione e i ruoli, poi le celebrazioni, e pubblicatele.

## 1. Luoghi, tipi di celebrazione e ruoli

Create i **Luoghi**, poi i tipi in **Struttura delle celebrazioni**, scheda **Tipi di celebrazione**. Un tipo fissa la durata, il luogo, il fabbisogno predefinito e, se l'opzione [celebrazioni in più lingue](../administration/reglages.md#lingue-delle-celebrazioni) è selezionata, le lingue. Il suo campo **Office AELF** (Messa, Ufficio delle letture, Lodi mattutine, Terza, Sesta, Nona, Vespri, Compieta o Nessuno) indica i testi proposti dal pulsante [«Letture»](programmes.md#letture-aelf) delle sue celebrazioni. La modifica del tipo non cambia le celebrazioni esistenti. Durante la creazione di un tipo, «Nuovo gruppo» crea un gruppo e poi torna al modulo. Ciò che avevate già inserito non viene conservato: create il gruppo prima di compilare il resto. Celebrazioni equivalenti (processione o adorazione eucaristica) possono condividere un tipo, e il campo **Titolo** della celebrazione precisa quale.

Per riunire due tipi usati, **Trasferisci** fa passare tutte le celebrazioni dall'uno all'altro dopo conferma, senza cambiare le équipe. Il tipo svuotato può poi essere eliminato.

I **gruppi** riuniscono più tipi in una scheda del calendario. Aggiungete un tipo a un gruppo con il pulsante «+» del gruppo, che permette anche di crearne uno, o trascinandovelo dentro con il mouse.

### Posti secondo il giorno

Nella scheda di un tipo di celebrazione, **Secondo il giorno**, sotto ogni numero di persone, riserva quel numero a certi giorni: «Domeniche», «Domeniche e solennità», «Domeniche, solennità e feste» o «Nei giorni feriali (escluse solennità e feste)». Potete anche escludere l'Avvento o la Quaresima, e indicare il **numero negli altri giorni**. Per esempio: un organista la domenica, nessuno nei giorni feriali.

«Tranne in Avvento» e «tranne in Quaresima» non si applicano né alle solennità né alle feste. La Settimana Santa conta con la Quaresima.

Le stesse scelte esistono per i [momenti del programma tipo](repertoire.md#momenti-tempi-e-programmi-tipo).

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

Sotto **Ripetizione**, scegliete:

- **Una volta**;
- **Alcuni giorni**: spuntate i giorni della settimana, o usate «Tutti» o «Settimana» (dal lunedì al sabato). «Ogni» distanzia le settimane;
- **Ogni mese**: lo stesso giorno del mese, lo stesso giorno della settimana (la 2a domenica) o l'ultimo.

La serie si ferma alla data «Fino al» o dopo il numero di celebrazioni indicato. Se «Fino al» è vuoto, la data considerata è un anno dopo la prima. L'applicazione mostra il numero di celebrazioni che saranno create e i momenti del programma previsti solo in alcuni giorni.

Basta una sola serie per una Messa quotidiana: il programma e i posti di ogni data seguono le impostazioni del tipo per quel giorno.

In una serie di Messe non viene creata alcuna celebrazione il Venerdì santo né il Sabato santo, a meno che non spuntiate il giorno.

Le [assegnazioni abituali](attribution.md#assegnazioni-abituali) riempiono i posti vuoti delle nuove celebrazioni.

I valori del tipo scelto (durata, persone necessarie, programma tipo) compaiono come testo indicativo. Un valore inserito si applica a tutta la serie; per il programma tipo, spuntate almeno un momento. L'ora non è mai proposta: inseritela. Nel calendario, il «+» di una casella apre la creazione con la data e il tipo compilati.

Quando l'opzione «celebrazioni in più lingue» è deselezionata, le lingue non sono né richieste né mostrate. Quando è selezionata, le **lingue** si spuntano nell'elenco del pulsante per aggiungere lingue, che permette la ricerca; senza scelta valgono quelle del tipo. Le loro sigle seguono il nome della celebrazione, per esempio «Messa (FR, IT)». Il calendario le mostra solo se differiscono da quelle del tipo.

## Luoghi collegati

Nella scheda di un luogo, **un evento qui occupa anche** indica i luoghi occupati nello stesso momento, per esempio una cappella aperta sulla navata. Il collegamento vale in un solo senso: per l'inverso, spuntatelo anche sull'altro luogo. I collegamenti non si concatenano: se A occupa B e B occupa C, A non occupa C.

Quando una celebrazione è creata, spostata o ripristinata mentre un'altra occupa nello stesso momento lo stesso luogo o un luogo collegato, l'applicazione avverte senza bloccare. Gli [organi](orgues.md#occupazione) tengono conto di questi collegamenti.

## 4. Pubblicare

**Pubblica** un periodo. L'anteprima elenca le celebrazioni interessate, i posti da coprire e le persone che saranno avvisate. Prima della pubblicazione, le celebrazioni sono bozze, invisibili a cantori e organisti, e nessuno è avvisato.

Quando alcuni programmi del periodo sono terminati (ogni momento compilato) ma ancora in bozza, compare la casella «Pubblica anche … programmi terminati». È deselezionata. Conta solo i programmi che potete comporre, compresi quelli di celebrazioni già pubblicate. Vale per tutto il periodo, anche se deselezionate delle celebrazioni nell'elenco.

## Modificare ed eliminare

- La modifica di una celebrazione di una serie riguarda solo quella, salvo se è spuntato «Riportare queste modifiche sulle successive della serie»; sono riportati solo i campi modificati.
- Cambiare la data o l'ora chiede una nuova conferma alle persone assegnate, salvo in modalità «d'ufficio».
- Togliere un posto rimuove la persona che lo occupava. I posti vuoti sono tolti per primi.
- **Elimina** si applica, da una celebrazione, a quella data, alle successive o a tutta la serie; dal calendario, a tutte le celebrazioni di uno o più tipi (pulsante «Tutti i tipi») in un periodo, con l'elenco da controllare. L'eliminazione è definitiva.
- Un tipo, un ruolo, un luogo o un esterno in uso non può essere eliminato, ma può essere rinominato.
- In caso di modifica contemporanea di una celebrazione, prevale l'ultimo salvataggio.
