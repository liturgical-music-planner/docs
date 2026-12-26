# Organi

## Occupazione

**Occupazione** mostra una settimana, per tutti gli organi, quelli di un luogo o uno solo; scegliete nel menu, e una data per vederne la settimana. Le altre pagine si filtrano allo stesso modo: richieste e conflitti per organo o luogo e per periodo, segnalazioni per organo o luogo, genere e stato, schede per luogo o per ricerca.

Ogni celebrazione non annullata occupa tutti gli organi del suo luogo, anche senza organista e anche se è una bozza. Conta anche un evento in un [luogo collegato](offices.md#luoghi-collegati) che occupa il luogo dell'organo. Le persone che non possono vedere la celebrazione leggono «Occupato». Una celebrazione senza luogo non occupa nulla. Il tempo occupato prima e dopo la celebrazione è impostabile.

Oltre le sei fasce in un giorno, sono mostrate le prime cinque; il collegamento per vederne altre apre le restanti e «Riduci» le richiude. Le caselle «celebrazioni», «prenotazioni interne», «prenotazioni pubbliche» e «manutenzioni» si sommano per filtrare per tipo; se nessuna è spuntata, è mostrato tutto.

### Cronologia per organo

Due pulsanti con icona cambiano vista: «Settimana in colonne» e «Cronologia per organo». La cronologia ha una riga per organo, raggruppata per luogo, e ogni luogo si può richiudere. La scala è **Giorno**, **Settimana** o **Mese**. Le celebrazioni sono a linea continua, le prenotazioni tratteggiate, le manutenzioni a righe oblique. Un clic su una fascia libera apre la prenotazione di quell'organo in quella data.

## Prenotare

Scegliete l'organo, il giorno e gli orari; tornate poi alla pagina precedente. Secondo l'impostazione, la prenotazione è immediata oppure la richiesta attende una risposta, senza bloccare la fascia.

La gestione degli organi prenota senza approvazione, per sé, per un utente, un esterno o un gruppo di cui digita il nome. Un clic sulla vostra fascia la apre per rileggerla, modificarla prima del suo inizio o annullarla; la gestione degli organi può aprire tutte le fasce. Cambiare organo o orario fa ripassare i controlli di una nuova prenotazione, e serve un nuovo consenso se le richieste sono da approvare.

Senza il permesso «Vedere chi ha prenotato un organo» (o «Gestire gli organi»), sono mostrati solo «Prenotato» e il genere di utilizzo. Le note e i contatti sono visibili solo alla gestione.

## Sovrapposizioni

L'amministratore sceglie tra tre regole.

Celebrazione prioritaria
: Una fascia occupata non può essere prenotata. Una celebrazione creata o spostata in seguito è accettata; la prenotazione va «in conflitto», la persona e la gestione degli organi sono avvisate, e «Richieste e conflitti» raccoglie questi casi.

Bloccare sempre
: Anche la celebrazione è rifiutata, con l'elenco delle prenotazioni che la impediscono. In una serie, un solo conflitto fa rifiutare l'insieme.

Solo avvisare
: Tutto è consentito, con un messaggio.

Quando il luogo dell'organo ne [occupa un altro](offices.md#luoghi-collegati) in cui un organo è già prenotato, la prenotazione è accettata con un avvertimento. Le persone non collegate non lo vedono.

## Prenotazione da parte di un esterno

Spuntate sulla sua scheda la casella che gli consente di prenotare un organo (visibile alla gestione degli organi). La pagina del suo link personale permette allora di prenotare e annullare, direttamente o dopo approvazione secondo l'impostazione degli organi. Non è avvisato della risposta per e-mail ma la vede sulla sua pagina. Una richiesta rifiutata vi resta segnata come rifiutata, con l'eventuale motivo, fino alla fine della fascia richiesta. Per una fascia già occupata, vede solo gli orari (da che ora e fino a che ora).

Il suo link mostra le sue fasce future con le istruzioni dell'organo. Non riceve alcuna notifica: avvisatelo di un conflitto o di un annullamento.

## Richieste

### Rispondere

In «Richieste e conflitti», cliccate su «Accetta» o «Rifiuta», con un motivo facoltativo. Per concedere solo una parte della fascia, riducete gli orari prima di accettare, entro i limiti dell'intervallo richiesto. La persona è informata degli orari concessi, degli orari richiesti e del motivo.

Se la richiesta contiene un indirizzo e-mail (modulo pubblico, o prenotazione inserita dalla gestione) e l'istanza invia e-mail, la risposta è inviata con il testo impostato in Impostazioni › E-mail (accettazione con le istruzioni dell'organo, orari ridotti, rifiuto), e la pagina lo conferma. Altrimenti, o in caso di errore, una finestra ricorda il nome, l'e-mail e il telefono perché avvisiate voi la persona. L'annullamento o lo spostamento di una prenotazione funziona allo stesso modo; lo spostamento di una richiesta ancora in attesa non invia e-mail e mostra solo questo promemoria.

Poiché le istruzioni dell'organo sono allegate alle e-mail, vengono trasmesse a persone esterne.

### Richieste trattate

Sotto «Richieste e conflitti», i riquadri richiusi «Trattate: modulo pubblico» e «Trattate: utenti ed esterni» elencano le richieste accettate, rifiutate, rimaste senza risposta o che non hanno avuto luogo, con e-mail, telefono e motivo, dalla più recente alla più vecchia (al massimo 50, restringete con le date). I filtri per organo e per date di inizio e fine si applicano, e i riquadri si aprono se è filtrata una data. Il contatto di una richiesta rifiutata vi resta disponibile.

Una volta attivata la cancellazione, i dati sono cancellati dopo i termini impostati in Impostazioni › Dati personali. Per le richieste accettate, l'e-mail e il telefono sono conservati finché la persona ritorna. La nota scompare a 3 mesi se non ritorna. Il termine parte dall'ultima prenotazione accettata con lo stesso indirizzo e-mail, compresa una prenotazione futura. Le maiuscole dell'indirizzo non contano. Queste regole valgono per il modulo pubblico e per le prenotazioni inserite dalla gestione con un nome digitato; le due sono contate insieme per uno stesso indirizzo. Le prenotazioni di un account, di un esterno registrato o di una manutenzione non sono interessate. Una richiesta senza e-mail è trattata da sola. Il nome, conservato 12 mesi, segue la stessa regola: finché la persona ritorna prima della fine del termine, le sue vecchie richieste conservano il nome. Poiché l'e-mail è cancellata prima del nome, l'applicazione conserva un'impronta dell'indirizzo: un codice calcolato con la chiave segreta, che collega le richieste senza restituire l'indirizzo. Non è mostrata da nessuna parte e si cancella con il nome. Se la chiave segreta cambia, o se l'e-mail era già cancellata prima della versione 0.2.0, la vecchia richiesta è contata da sola. La precisazione, la nota e la nota a posteriori («non è venuto», per esempio) si cancellano richiesta per richiesta, al più tardi a 12 mesi, anche se la persona ritorna. Le richieste rifiutate, senza risposta o segnate come non avvenute non prolungano alcun termine. L'e-mail del modulo non è verificata: in caso di dubbio, verificate con il gruppo prima di accettare. La cancellazione del nome lo toglie anche dalle segnalazioni collegate e dalle vecchie notifiche.

### Cancellare un richiedente

Per un richiedente del modulo pubblico o un nome inserito dalla gestione, il pulsante **Cancella questo richiedente** (permesso «Gestire gli organi») elenca le prenotazioni dello stesso indirizzo e-mail, tutte spuntate. Deselezionate quelle di un'altra persona: l'indirizzo non è stato verificato. Sulle prenotazioni spuntate, il nome, l'e-mail, il telefono, la precisazione e le note sono cancellati definitivamente. Le fasce restano: per liberare una fascia futura o avvisare la persona, fatelo prima. Senza indirizzo e-mail è interessata solo la prenotazione aperta.

### Modulo pubblico

Destinato ai gruppi di passaggio, si attiva in Impostazioni › Organi (disattivato per impostazione predefinita). Il suo indirizzo compare allora in «Richieste e conflitti», da comunicare o pubblicare sul vostro sito. Il gruppo sceglie l'organo, gli orari e l'utilizzo, e lascia un nome, un indirizzo e-mail (obbligatorio) ed eventualmente un telefono. Nulla è prenotato prima del vostro consenso.

Gli utilizzi proposti si gestiscono in Impostazioni › Organi (aggiunta, cambio di nome, eliminazione, ordine per trascinamento). «Altro», sempre in ultima posizione, richiede una precisazione. La richiesta conserva il nome scelto, anche se l'utilizzo viene eliminato.

Se l'istanza invia e-mail, parte subito una ricevuta, senza riprendere il testo inserito. Un indirizzo e-mail è limitato a tre richieste in attesa. L'e-mail di contatto dell'istanza può figurare sul modulo e sulla locandina, secondo le impostazioni.

## Segnalazioni

### Locandina per la cantoria

Sulla scheda di un organo, la gestione attiva una pagina pubblica di segnalazione e ne stampa la locandina (PDF di una pagina con il logo, il nome dell'istanza, e l'e-mail di contatto se l'impostazione ve la mette) e il suo codice QR. Chi lo inquadra segnala un problema senza account e senza foto. Se l'organo è prenotato in quel momento, la pagina chiede «Siete la prenotazione…?» con il solo orario e le iniziali; la risposta non è verificata. Gli invii sono limitati a tre per organo e per ora. «Cambia il codice» rende inutilizzabile la vecchia locandina. La gestione può eliminare una segnalazione proveniente da questa pagina.

### Monitoraggio

«Segnala» invia un problema, un bisogno o un'osservazione alla gestione degli organi, e l'autore è avvisato di ogni seguito. Potete allegare cinque foto (ridotte e senza il luogo di scatto) e, se la composizione dell'organo è inserita, precisare tastiere, registri e note. Un argomento risolto viene archiviato e compare solo con il filtro «Archiviate». La sezione «Monitoraggio» della scheda dell'organo conserva tutto, ordinato per stato; ognuno vi vede le proprie segnalazioni e la gestione le vede tutte.

### Unire

Nella pagina per seguire una segnalazione, «Stesso problema di…» collega una segnalazione a una segnalazione principale dello stesso organo, o la scollega. Nulla è cancellato; le segnalazioni collegate si leggono sotto la principale, ne condividono lo stato e i loro autori sono avvisati.

Sulla pagina pubblica, se il genere e le precisazioni scelte (tastiere, registri, note) assomigliano a una segnalazione aperta, la domanda «È lo stesso problema?» mostra solo quel genere e quelle precisazioni, mai il testo, le note né l'autore. In caso di conferma la segnalazione è collegata, altrimenti è creata a parte.

## Schede degli organi

Per un **nuovo organo**, è proposta per prima l'importazione dall'Inventario nazionale francese (inserimento manuale richiuso), con un link all'Inventario che si apre in una nuova scheda; se è inserito un link, il salvataggio chiede «Volete importare le informazioni dell'Inventario?». Un organo che è stato usato non può essere eliminato; **archiviatelo** dopo aver annullato le sue prenotazioni future.

### Inventario degli organi

La scheda può avere un link verso [inventaire-des-orgues.fr](https://inventaire-des-orgues.fr/): incollate l'indirizzo della pagina in «Modifica». Sulla scheda, questo link si apre in una nuova scheda del browser. Il pulsante «Importa» compila la composizione, le caratteristiche e la storia, e annota la fonte e la data. Correggete poi con «Modifica». Una nuova importazione sostituisce questi tre testi dopo conferma; le informazioni assenti dall'Inventario sono conservate. Le foto non sono riprese.

### Composizione

La scheda la presenta in colonne, una per tastiera. Composizione, caratteristiche e storia sono richiuse all'apertura; cliccate sul titolo per aprirle. Inserite un paragrafo per tastiera, separati da una riga vuota: il nome della tastiera, poi un registro per riga, per esempio «Montre 8». Un'osservazione si mette tra parentesi a fine riga. Un ultimo paragrafo che inizia con «Accessoires :» elenca gli accessori, separati da virgole. Un testo senza elenco di registri è mostrato così com'è.

## Manutenzione

Sulla scheda di un organo, «Aggiungi una manutenzione». La data determina se è passata o prevista (compare «Prevista» finché la data non è raggiunta), e il campo «fino al» la estende su più giorni. La gestione annota così le manutenzioni e la loro prossima scadenza, ricordata quando si avvicina.

L'organaro si sceglie tra le schede (nome, recapiti, modificabili con il pulsante «Organari») o si crea con il solo nome nella manutenzione. L'oggetto propone i valori già inseriti. «Blocca una fascia oraria» prenota l'organo, su una o più fasce, con gli stessi controlli di una prenotazione. Senza fascia, la manutenzione figura nell'occupazione come evento «Tutto il giorno» che non blocca nulla.
