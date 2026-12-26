# Programma dei canti di una celebrazione

Sulla pagina di una celebrazione, **Componi** apre il programma senza lasciare la pagina. Serve il permesso «Comporre i programmi», oppure occupare in quella celebrazione un posto il cui ruolo ha l'opzione «compone il programma delle sue celebrazioni» (per impostazione predefinita il direttore del coro, impostabile in Ruoli).

## Comporre

- La ricerca di una riga propone solo i canti del momento, con in testa quelli che una raccolta prevede per la celebrazione liturgica del giorno, poi quelli del tempo liturgico. Digitando qualche lettera si filtrano questi canti; «Mostra tutto» apre tutto il repertorio.
- I canti proposti compaiono nella forma «Sigla numero · titolo» quando hanno un riferimento.
- Con il permesso «Gestire il repertorio», un collegamento per creare il canto chiude l'elenco dopo una ricerca. Apre la scheda del nuovo canto in una nuova scheda del browser; il programma in corso resta aperto.
- Il momento «Personalizzato» è nominato a mano e cerca in tutto il repertorio.
- La maniglia o le frecce cambiano l'ordine, «+» aggiunge un canto allo stesso momento, la crocetta toglie la riga. Una riga può contenere solo un testo («Silenzio»).
- «Copia un altro programma…» sostituisce le righe mostrate. Nulla è salvato prima del pulsante di salvataggio.

La ricerca riguarda anche le parole.

Per preparare più celebrazioni di seguito, vedete [Preparare i programmi](preparer-programmes.md).

## Uno stesso spartito per due momenti

Quando una stessa pagina serve per due canti, per esempio il salmo e l'acclamazione, il secondo può riprendere lo spartito del primo. Nell'elenco **Spartito** della riga, scegliete «Stesso spartito di «…»».

Questa scelta è proposta quando il momento ha l'impostazione **riprende lo spartito di** (in **Struttura delle celebrazioni**, sul momento). Il programma la preseleziona e potete cambiarla a ogni riga. Il PDF stampa la pagina una sola volta. Fa lo stesso quando due canti occupano le stesse pagine di una raccolta.

Una nuova installazione collega già l'acclamazione al salmo. Dopo un aggiornamento, fate voi questa impostazione.

## Programma preparato fuori dall'applicazione (PDF)

Se il programma è preparato con un altro software, le persone che compongono i programmi possono inviarlo in un unico PDF con il pulsante **Invia un PDF** della celebrazione.

- Il PDF nasconde il programma inserito nell'applicazione. **Rimuovi il PDF** cancella il file e fa ricomparire il programma inserito.
- È visibile appena inviato, senza pubblicazione.
- Lo vedono le persone collegate che hanno accesso alla celebrazione, e gli esterni assegnati, con il loro link, anche senza permesso sugli spartiti. Nessun altro lo vede.
- **Vedi il programma (PDF)**, **Scarica**, **Sostituisci il PDF** e **Rimuovi il PDF** si trovano sulla celebrazione.

## Pubblicazione

Una bozza è visibile solo alle persone che compongono. Una volta pubblicato il programma, ogni salvataggio che lo modifica avvisa le persone assegnate. «Riporta in bozza» lo nasconde all'équipe fino alla pubblicazione successiva; l'équipe ne è avvisata, salvo se questa opzione è deselezionata in Impostazioni, Repertorio. Se nel frattempo qualcun altro ha modificato il programma, l'applicazione lo segnala prima di sovrascrivere il suo lavoro.

## Intestazione del PDF

L'intestazione della copertina e del foglio dei canti si modifica in Impostazioni › Repertorio, nel campo dell'intestazione dei programmi. Una riga del campo dà una riga del PDF. Campo vuoto: l'intestazione originale.

| Variabile | Sostituita da |
|---|---|
| `{logo}` | il logo |
| `{equipe}` | il nome del servizio e dell'organizzazione |
| `{titre}` | la celebrazione |
| `{celebration}` | la celebrazione liturgica del giorno |
| `{date}` | la data e l'ora |
| `{lieu}` | il luogo |
| `{langues}` | le lingue della celebrazione |
| `{livret}` | i nomi delle raccolte da cui provengono i canti |

Una riga in cui una variabile è vuota scompare. Gli elementi deselezionati in «Copertina dei programmi» sono tolti dall'intestazione.

L'intestazione originale è compatta: il logo, il nome del servizio e dell'organizzazione, poi la data, il luogo e le lingue su una riga.

## Esportare un programma

Un programma si esporta (PDF, foglio dei canti, periodo) solo se la celebrazione è pubblicata e il programma è pubblicato con almeno un canto, oppure sostituito da un PDF inviato. Una bozza o un programma vuoto non si esporta, qualunque sia l'account.

Quando manca solo la pubblicazione della celebrazione, la sua pagina lo ricorda alle persone che compongono i programmi o pubblicano il calendario.

## I miei spartiti (PDF)

Ogni persona attesa può aprire e scaricare un file unico: una pagina di copertina con l'indice, poi i suoi spartiti in ordine. Per ogni canto viene preso il suo spartito personale, in mancanza quello riservato al suo ruolo in quella celebrazione, in mancanza quello scelto nel programma. Un canto senza spartito resta nell'indice con un'indicazione. I numeri dell'indice sono le pagine del file, ripetuti in alto a destra di ogni spartito. L'indice conserva il riferimento della raccolta («sigla numero») quando esiste.

Il pulsante «Spartiti (PDF)» produce la versione semplice, senza pagine bianche aggiunte. Sono disponibili altri tre pulsanti.

Ottimizzato per la stampa a libretto
: Stesso file, ma uno spartito di due o più pagine comincia a sinistra di una doppia pagina, se necessario dopo una pagina bianca non numerata. L'ordine del programma è conservato.

Solo programma
: La pagina di copertina senza spartiti, visibile a chi vede il programma.

Foglio dei canti
: Il programma in copertina, con i titoli, i riferimenti e le note, poi i testi dei canti. Vedete [Foglio dei canti](#foglio-dei-canti).

## Foglio dei canti

La prima pagina riprende il programma. Le pagine seguenti riportano i testi, nell'ordine del programma. Un canto inserito due volte è stampato una sola volta. Un canto senza testo figura solo nel programma.

I testi sono riservati alle persone che possono scaricare gli spartiti della celebrazione. Le altre ottengono il foglio con il solo programma.

I testi sono stampati come sono nella scheda del canto, compresi quelli [estratti da un PDF](repertoire.md#testi-dei-canti) e non ancora riletti. Rileggeteli prima di stampare.

Due impostazioni si trovano in Impostazioni › Repertorio:

- «Stampare i testi sul foglio dei canti», selezionata per impostazione predefinita. Se deselezionata, il foglio contiene solo il programma.
- Il formato del foglio dei canti: A4 orizzontale piegato a libretto (predefinito), A4 verticale o A5 verticale.

A libretto, due pagine A5 sono disposte su ogni facciata di un foglio A4 orizzontale. Stampate fronte e retro. Se ci sono più fogli, teneteli in ordine e piegateli insieme.

## Programmi di un periodo

Nella pagina del calendario, **Programmi (PDF)** riunisce in un file i programmi di un periodo, senza gli spartiti. Le date proposte sono quelle della settimana o del mese mostrato.

Tre filtri riducono il file:

- **Celebrazioni**: un gruppo o un tipo di celebrazione;
- **Solo domeniche e feste**;
- **Solo quelli che mi riguardano**: le celebrazioni in cui occupate un posto.

Nella pagina iniziale, **I miei programmi (PDF)** apre la stessa pagina con quest'ultimo filtro spuntato.

Il file contiene le celebrazioni che potete aprire una per una, senza quelle annullate. I programmi inviati in PDF vi sono ripresi così come sono. Se alcune celebrazioni del periodo non possono essere riprese (non pubblicate, o senza un programma pubblicato con canti), l'applicazione le elenca prima dello scaricamento; cliccate di nuovo su **Scarica** per ottenere il file.

Il periodo è di 366 giorni al massimo. I PDF inviati che contiene non devono superare 200 MB in totale.

## Letture

Per i tipi di celebrazione il cui programma tipo lo richiede, i riferimenti delle letture compaiono sopra il programma. Si inseriscono a mano.

## Letture AELF

Sulla pagina di una celebrazione o del suo programma, il pulsante **Letture** mostra i testi della messa o dell'ufficio del giorno. Compare quando il tipo di celebrazione ha il campo **Office AELF** compilato. I testi sono in francese.

- L'applicazione sceglie la celebrazione liturgica in base all'ora e alla celebrazione liturgica indicata. Le schede permettono di cambiarla. Se sono possibili più giorni o più messe, vi chiede di scegliere.
- Ai primi vespri, l'intestazione indica «Primi vespri:» seguito dal nome del giorno successivo.
- I testi sono letti sul sito di AELF al momento della richiesta. Non sono salvati né ripresi nei PDF, e portano la dicitura «Testi liturgici © AELF, Paris».
- Bisogna aver effettuato l'accesso con un account. I link privati degli esterni non li mostrano.
- La zona (Francia per impostazione predefinita) si imposta in Impostazioni › Lingua e calendario.
- AELF pubblica i suoi testi circa dieci mesi in anticipo.

## Esterni

Con il suo link di accesso, un esterno vede il programma pubblicato delle sue celebrazioni (richiuso, «Vedi i canti» lo apre), apre i suoi spartiti e vede i nomi e ruoli del resto dell'équipe, senza recapiti. Un programma in preparazione mostra «Non pubblicato». Se occupa un posto che compone, può anche modificare il programma fino alla fine della celebrazione. Questa facoltà appartiene a chiunque possieda il link, che resta revocabile e scade.

*Traduzione automatica, correzioni benvenute.*
