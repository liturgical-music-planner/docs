# Impostazioni dell'istanza

La pagina **Impostazioni** presenta una scheda per sezione. «Panoramica» è in testa. Le altre schede sono raggruppate: Applicazione, Moduli, Persone e dati, Invii, Manutenzione. Gli amministratori hanno anche la scheda «Riavvia l’assistente di configurazione», in testa.

Cliccate su una scheda per aprirne la pagina. Il campo «Cerca un'impostazione» trova una sezione o un'impostazione dal nome o da parole vicine e porta alla sua pagina.

Ogni sezione è soggetta a un permesso: si può affidare «Identità» a qualcuno senza aprirgli il resto. «Lingua e calendario», «Persone e conferme», «E-mail», «Dati personali», «Sicurezza», «Registro e debug» e «Nuove versioni» condividono lo stesso permesso. Gli amministratori hanno in più «Panoramica», «[Assistente di configurazione](#assistente-di-configurazione)», «Server di posta» e «Backup».

| Sezione | Contenuto |
|---|---|
| Identità | Nome, nome del servizio, logo, icona della scheda, parte alta del menu, parte alta della pagina di accesso (diversa se necessario), colori. |
| Lingua e calendario | Lingua dell'applicazione, inizio della settimana dei nuovi account, fuso orario, lingue delle celebrazioni, zona AELF e confronto del calendario. |
| Persone e conferme | Ordine delle persone (cognome o nome), «Scrivi a», azioni che richiedono conferma. |
| Calendario delle celebrazioni | Modalità di assegnazione, più posti per persona, regole di carico, scadenze di urgenza e promemoria, durata dei link degli esterni (90 giorni per impostazione predefinita). |
| Repertorio | Conservazione dell'ultimo spartito di un canto già cantato, dimensione massima di un PDF (500 MB per impostazione predefinita, al massimo 1 000), formato del foglio dei canti (A4 orizzontale piegato a libretto per impostazione predefinita, A4 o A5 verticale), testi stampati sul foglio dei canti (attivo per impostazione predefinita), importazione dei riferimenti delle letture, avviso all'équipe quando un programma torna in bozza, contenuto della pagina di copertina, [intestazione dei programmi](../utilisation/programmes.md#intestazione-del-pdf), [copertina delle raccolte personalizzate](../utilisation/repertoire.md#copertina). |
| Organi | Prenotazione diretta o da approvare (impostata separatamente per utenti ed esterni), sovrapposizioni, tempo occupato prima e dopo una celebrazione (20 e 0 minuti per impostazione predefinita), anticipo dei promemoria di manutenzione (30 giorni). |
| E-mail | Impaginazione, piè di pagina, testi e invii delle e-mail. |
| Dati personali | Pagine legali, consenso, durate di conservazione. |
| Sicurezza | Autenticazione a due fattori obbligatoria. |
| Registro e debug | Livello del diario, durata di conservazione di ogni livello, copia di debug delle e-mail. |
| Nuove versioni | Ricerca di nuove versioni e versioni annunciate. |

Solo un amministratore può cambiare la lingua dell'applicazione, il fuso orario, l'autenticazione a due fattori obbligatoria e le impostazioni delle nuove versioni.

## Assistente di configurazione

L'assistente di configurazione pone domande una alla volta, poi prepara le impostazioni e una parte dei contenuti. È riservato agli amministratori. Apritelo dalla scheda «Riavvia l’assistente di configurazione» delle Impostazioni, o alla fine dell'[installazione](../installation/docker-compose.md). Potete riavviarlo in qualsiasi momento.

Le domande riguardano:

- il nome, il logo e il colore;
- i luoghi, i posti, le celebrazioni abituali e il numero di persone per ogni celebrazione;
- le assegnazioni, i limiti di carico, i promemoria, gli esterni e i minorenni;
- la preparazione dei canti, gli organi e il calendario liturgico;
- il server di posta e i backup;
- il contatto per i dati personali, le durate di conservazione e le note legali.

«Salta» lascia una domanda senza risposta. «Precedente» torna alla domanda di prima. «Inizia» riparte senza le risposte precedenti.

L'ultima schermata elenca le modifiche. **Nulla è salvato prima di «Applica»**, salvo il server di posta e i backup: queste due schermate portano alla loro pagina delle impostazioni, dove il salvataggio è immediato.

L'assistente non elimina nulla. I luoghi e i posti possono essere rinominati o aggiunti.

Le celebrazioni abituali creano i tipi di celebrazione mancanti. Il calendario è preparato solo se lo chiedete con «Preparare anche la pianificazione»: 4, 13, 26 o 52 settimane, in bozza. Le celebrazioni già presenti non sono duplicate.

Le durate di conservazione non cancellano nulla finché la cancellazione non è convalidata in Impostazioni › Dati personali.

## Identità

Il logo è un'immagine PNG, JPEG o WebP di al massimo 1 MB, visibile già dalla pagina di accesso. È conservato con i file caricati e non nel database; i [backup](../installation/sauvegardes.md) lo contengono.

L'icona della scheda, mostrata dal browser accanto al titolo della pagina, può essere sostituita con un'immagine PNG, JPEG o WebP di al massimo 1 MB, preferibilmente quadrata. I file SVG e .ico sono rifiutati. «Torna all'icona predefinita» la rimuove. L'icona dell'applicazione sulla schermata iniziale del telefono non cambia.

Il campo «Nome / servizio» compare sopra il nome dell'organizzazione («Servizio // Organizzazione») nel menu, nelle e-mail e nei PDF. È vuoto per impostazione predefinita.

## Persone e conferme

Lasciare una pagina con una modifica non salvata richiede conferma, in tutta l'applicazione. La chiusura della scheda e il ritorno indietro mostrano la domanda del browser. «Annulla» in un modulo abbandona senza conferma.

Un'azione la cui conferma è deselezionata viene eseguita al clic. Alcune eliminazioni richiedono sempre conferma: svuotare un'équipe, eliminare più date di una serie, le celebrazioni di un tipo, uno spartito, una raccolta o una riga del suo indice.

## Lingua e calendario

Il fuso orario si applica agli orari mostrati e inviati per e-mail. Dopo un cambio, le celebrazioni già inserite risultano spostate.

Ognuno può cambiare il proprio inizio della settimana (lunedì o domenica) nel profilo.

### Lingua dell'applicazione

L'applicazione esiste in francese, italiano, spagnolo, inglese, tedesco e olandese. L'amministratore sceglie la «Lingua dell'applicazione» nella procedura guidata di installazione, poi in Impostazioni › Lingua e calendario. Ognuno può sceglierne un'altra in [Il mio profilo](../utilisation/menu.md).

Le pagine aperte senza accesso, compresi i link privati, seguono la lingua del browser. Se l'applicazione non la conosce, usano la lingua impostata dall'amministratore. Le notifiche e le e-mail partono nella lingua del destinatario.

All'installazione, i momenti, i ruoli, i tipi di celebrazione, i modelli di permessi e il calendario sono creati nella lingua scelta. Cambiare lingua in seguito non li rinomina. Un'istanza già installata mantiene i suoi nomi.

I testi di AELF restano in francese. Le traduzioni sono automatiche, correzioni benvenute.

### Lingue delle celebrazioni

La casella «celebrazioni in più lingue» permette di scegliere le lingue di ogni celebrazione e di ogni tipo di celebrazione. Se è deselezionata (caso di una nuova installazione), le lingue non sono né richieste né mostrate, e ogni nuova celebrazione riceve la «Lingua delle celebrazioni» scelta sotto. Le lingue già annotate sono conservate. Quando spuntate la casella, i tipi di celebrazione senza lingua ricevono questa lingua. Il repertorio non è interessato. Dopo un aggiornamento, la casella è selezionata.

### AELF

La **zona del calendario AELF** (Francia per impostazione predefinita) serve per le [letture](../utilisation/programmes.md#letture-aelf) e per il [calendario liturgico](../utilisation/calendrier-liturgique.md#confrontare-con-aelf). Il confronto quotidiano del calendario con AELF è selezionato per impostazione predefinita.

## Sicurezza

L'autenticazione a due fattori può essere facoltativa o obbligatoria. Vedete [Autenticazione a due fattori](double-authentification.md).

## Nuove versioni

L'applicazione cerca una volta al giorno, nell'elenco pubblico delle versioni su GitHub, se è pubblicata una nuova versione, senza inviare dati dell'istanza. Deselezionate «controllare ogni giorno se è pubblicata una nuova versione» per fermare la ricerca.

«Versioni annunciate» (Stabile, Beta o Alpha) cambia solo le versioni annunciate e i comandi da copiare nella panoramica. Nulla si installa da solo. Beta e alpha servono per le prove.

## Calendario delle celebrazioni

### Modalità di assegnazione

| Modalità | Svolgimento |
|---|---|
| D'ufficio | La persona assegnata è considerata presente. |
| Da confermare | Risponde dalla pagina iniziale o dalla pagina della celebrazione. |
| Volontariato | Si propone e un responsabile sceglie. |

Con il volontariato, un responsabile può anche assegnare qualcuno che non si è proposto; questa persona deve allora confermare. Su ogni proposta (pagina della celebrazione, o riquadro «Proposte in attesa» della pagina iniziale), **Accetta** assegna la persona, confermata, e la avvisa. **Rifiuta** ritira la proposta senza avvisarla. Dopo un cambio di modalità, le proposte già fatte restano e possono essere accettate, rifiutate o ritirate, ma non se ne possono aggiungere fuori dal volontariato.

Cambiare modalità non modifica le assegnazioni esistenti. Dopo il passaggio a «D'ufficio», le risposte attese restano tali e le nuove assegnazioni sono confermate subito.

### Urgenze e promemoria

Tre scadenze, in giorni prima della celebrazione, definiscono le urgenze: posti da coprire (7), bozze (14), risposte attese (3). Il valore 0 disattiva la segnalazione. La pagina iniziale mostra le urgenze in rosso. Se l'opzione è selezionata, viene inviata anche una notifica, una sola volta per celebrazione, ai responsabili per i posti e le bozze e alla persona per la sua risposta. È generata alla prima visita del giorno, chiunque sia il visitatore.

## E-mail

Serve il permesso «Modificare le impostazioni generali». Tutte le e-mail (le sei degli organi e quelle dell'account: link di accesso, password dimenticata, codice di verifica, avviso di autenticazione a due fattori) usano la stessa impaginazione HTML, con una versione di solo testo. Se l'impaginazione non riesce, l'e-mail parte in solo testo e l'incidente è annotato nei log, senza link, codici né indirizzi.

Le e-mail dell'account non hanno testo modificabile e partono sempre. Il loro pulsante apre il link, che è anche scritto per esteso sotto e nella versione di solo testo.

### Impaginazione

Le impostazioni comuni sono il colore di risalto (vuoto: quello dell'istanza), lo sfondo, la posizione e la dimensione del logo (o nessun logo), la larghezza, lo stile del pulsante (pieno o con contorno, arrotondato o no) e un colore per ogni e-mail degli organi (per impostazione predefinita: accettata in verde, modificata in arancione, rifiutata o annullata in rosso). Questo colore è quello del filetto accanto al riepilogo, mentre il filetto in alto mantiene il colore di risalto. Il testo resta leggibile sul colore e lo stato è sempre scritto a parole. «Ripristina l'impaginazione originale» cancella, dopo conferma, queste impostazioni e il piè di pagina, ma non i testi.

Il piè di pagina (vuoto per impostazione predefinita) comprende un testo breve e fino a cinque link (etichetta, indirizzo in https, http o mailto, immagine facoltativa). Tutto è mostrato come testo, mai come HTML.

La libreria di immagini, accessibile da un link di questa pagina, accetta PNG, JPEG e GIF di al massimo 2 MB e 4 000 pixel, verificati sul contenuto (mai SVG) e riscritti in PNG di al massimo 600 pixel. Un'immagine usata dal piè di pagina non può essere eliminata. Le immagini sono allegate all'e-mail, mai caricate da un indirizzo esterno, e come il logo sono comprese nei backup.

### Anteprima e prova

«Anteprima», disponibile per ogni e-mail e per un'e-mail dell'account, mostra quanto state inserendo senza salvarlo, in un riquadro isolato (nessuno script, immagini in `data:`, intestazione di sicurezza rigorosa). «Inviami una prova» invia quanto inserito, con dati di esempio, al solo indirizzo dell'account collegato (5 prove ogni 10 minuti). Questo pulsante non c'è se l'istanza non invia e-mail.

### Azioni

Le e-mail di un modulo si impostano in un gruppo richiudibile per modulo (attualmente: Organi).

- «Inviare questa e-mail»: se deselezionata, non viene inviato nulla né alcun modello associato, e la gestione è invitata ad avvisare da sé.
- «Chiedere una conferma prima dell'invio» (accettata, ridotta, rifiutata): dopo «Accetta» o «Rifiuta», una pagina propone, senza mostrare il messaggio e anche senza JavaScript, «Decidi e invia l'e-mail», «Decidi senza inviare» (la gestione è invitata ad avvisare da sé) o «Annulla» (non viene deciso nulla).

Per impostazione predefinita, tutto è inviato senza conferma.

### HTML libero

Serve il permesso «Scrivere l'HTML libero delle e-mail», dato solo agli amministratori. Senza di esso, il campo non è né mostrato né modificabile: il valore inviato è ignorato e il ripristino dell'impaginazione conserva l'HTML libero.

L'HTML sostituisce l'impaginazione grafica e il piè di pagina di tutte le e-mail. Il segnaposto `{contenu}` riceve il testo dell'e-mail con i suoi riquadri e il suo pulsante. Deve comparire una sola volta, in un testo e non in un attributo.

L'HTML è controllato al salvataggio (`verifier_html`, libreria standard):

- al massimo 20 000 caratteri;
- tag consentiti: tabelle, div, span, p, br, hr, a, b, strong, i, em, u, small, center, da h1 a h4, elenchi;
- attributi consentiti: style, class, impaginazione delle tabelle, `href` in https, http o mailto;
- rifiutati: script, iframe, object, embed, form, style, link, meta, base, img (nessuna immagine), gestori `on…`, `javascript:` e `data:`, `url(` in uno stile, commenti, tag malformati.

Il controllo è rifatto a ogni invio. Se l'HTML non è valido o la sua resa fallisce, l'e-mail parte con l'impaginazione grafica (errore annotato nei log), poi in solo testo se fallisce anche questa. L'anteprima isolata riflette l'HTML libero, con la stessa intestazione di sicurezza. Ogni modifica è registrata nel diario.

## Server di posta

Riservata agli amministratori. Senza server non parte nessuna e-mail.

| Campo | Contenuto |
|---|---|
| Server | Nome del server SMTP. Vuoto: nessun invio. |
| Porta | 587 per impostazione predefinita. La 465 usa SSL; sulle altre porte, TLS è attivato quando è indicato un nome utente o un certificato dell'autorità. |
| Nome utente | Facoltativo. |
| Password | Cifrata nel database, mai mostrata di nuovo. Vuota: la password salvata è conservata. Se cambia il server o la porta, bisogna digitarla di nuovo o cancellarla. |
| Mittente | Un indirizzo, o `Nome <indirizzo>`. Vuoto: il nome utente, altrimenti `webmaster@localhost`. |
| Certificato dell'autorità | Facoltativo, in formato PEM. Vedi sotto. |

Compilate **Certificato dell'autorità** solo se il certificato del server è stato emesso da un'autorità interna. Incollate il certificato di questa autorità, da `-----BEGIN CERTIFICATE-----` a `-----END CERTIFICATE-----`, senza chiave privata. Si aggiunge alle autorità abituali, solo per le e-mail. La connessione è allora sempre cifrata, anche senza nome utente.

«Verifica la connessione» controlla, con quanto inserito, la connessione, l'autenticazione e che il server accetti il mittente e il vostro indirizzo. Non parte nessun messaggio. «Invia una prova» invia un'e-mail all'indirizzo dell'account collegato. Questi due pulsanti non salvano nulla e hanno in comune con «Verifica gli invii» il limite di tentativi. Le tre azioni richiedono la password dell'account.

## Registro e debug

Vedete [Diario](journal.md) per i livelli e la conservazione.

### Copia di debug

Questa impostazione (Impostazioni › Registro e debug) richiede il permesso «Impostare la copia di debug delle e-mail», dato solo agli amministratori. L'indirizzo indicato riceve in copia nascosta le e-mail degli organi, mai quelle dell'account (codici, link di accesso, password dimenticata). È vuoto per impostazione predefinita. Una fascia di avviso segnala la copia nelle impostazioni; ogni cambio di indirizzo e ogni copia sono registrati nel diario.

## Panoramica

Riservata agli amministratori, è la prima scheda, aperta da «Impostazioni». Elenca le avvertenze di sicurezza e di configurazione, dalla più grave alla meno grave (errore, avvertenza, informazione): debug, chiave segreta e password del database, HTTPS, indirizzo pubblico e proxy, e-mail, autenticazione a due fattori e numero di amministratori, backup e `pg_dump`, migrazioni, cartella e spazio dei file, cancellazione automatica dei dati. Sono mostrati solo i problemi rilevati, e ognuno ha la sua [pagina di spiegazione](../verifications/index.md).

La parte «Versione dell'applicazione» mostra la versione installata. Se ne esiste una più recente, ne mostra le novità e i comandi da copiare per [aggiornare](../installation/mise-a-jour.md). L'applicazione non si aggiorna mai da sola. Le versioni alpha e beta sono proposte solo a un'istanza che ne usa già una.

«Verifica gli invii» invia un'e-mail di prova all'amministratore collegato e prova le destinazioni di backup (5 prove ogni 10 minuti). La semplice apertura della pagina non contatta alcun servizio.

## Assistenti connessi (MCP)

Pagina riservata agli amministratori, sotto Manutenzione. Attiva il [connettore per assistenti](assistants.md), spento per impostazione predefinita.

## Backup

Riservata agli amministratori. Vi si aggiungono una o più destinazioni (cartella del server, Nextcloud, WebDAV), ognuna provata prima di essere salvata, poi la passphrase. La frequenza è comune, la conservazione si imposta per destinazione. Vedi [Backup e ripristino](../installation/sauvegardes.md).

La passphrase non è conservata. Senza di essa i backup sono illeggibili: annotatela fuori dal server e conservate anche `.env`. Ogni passaggio richiede di nuovo la password dell'account. Rigenerare la passphrase cancella tutti i vecchi backup appena ne riesce uno nuovo.

La pagina mostra, per destinazione, l'ultima riuscita, l'ultimo errore e l'elenco dei backup, oltre al pulsante «Esegui un backup ora». Il backup viene eseguito in secondo piano: ricaricate la pagina. Gli amministratori vedono una fascia di avviso finché nulla è configurato, dopo un errore, o quando l'ultima riuscita è più vecchia della frequenza più un giorno. Un errore invia loro anche una notifica e, se l'istanza invia e-mail, un'e-mail. Il [ripristino](../installation/sauvegardes.md) si fa da terminale.

*Traduzione automatica, correzioni benvenute.*
