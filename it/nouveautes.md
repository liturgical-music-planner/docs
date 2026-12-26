# Novità

Le modifiche di ogni versione sono nella
[pagina delle versioni](https://github.com/liturgical-music-planner/lmp/releases).

## 0.2.0

- Procedura guidata di installazione nel browser.
- Server di posta e fuso orario impostati nell'applicazione.
- È accettato solo il dominio di `URL_PUBLIQUE`.
- Backup verso più destinazioni, collegamento a Nextcloud senza digitare la password, avvio senza visite, cartella del server a scelta.
- I recapiti di una richiesta d'organo accettata sono conservati finché lo stesso indirizzo e-mail prenota.
- L'avviso «HSTS spento» scompare; «cancellazione automatica non attivata» diventa un'avvertenza.
- Le lingue delle celebrazioni diventano un'opzione.
- Un momento può riprendere lo spartito di un altro, per esempio l'acclamazione quello del salmo.
- Un programma preparato fuori dall'applicazione può essere inviato in PDF.
- Letture di AELF sulla pagina della celebrazione.
- Calendario liturgico: importazione con anteprima e confronto con AELF.
- Controllo delle nuove versioni, disattivabile, con i comandi di aggiornamento.
- Cancellazione automatica estesa alle prenotazioni inserite dalla gestione, e pulsante «Cancella questo richiedente».
- Applicazione in francese, italiano, spagnolo, inglese, tedesco e olandese (traduzioni automatiche, correzioni benvenute).

### 0.2.0-alpha.13

- [Ricerca dei canti dalle parole](utilisation/repertoire.md), e ricerca mentre si digita per [unire](utilisation/repertoire.md#canti) due schede.
- [Esportazione del repertorio](utilisation/repertoire.md#esportare): «Esporta tutto» e filtri richiusi.
- [Assegnazione dei ruoli](utilisation/attribution.md): filtri, scelta diretta nella griglia, carico a barre, vista «Per persona» per fasce orarie, che sostituisce «Assegnare a più celebrazioni».
- [Assegnazioni abituali](utilisation/attribution.md#assegnazioni-abituali).
- [Preparare i programmi](utilisation/preparer-programmes.md): viste Componi, Elenco e Riepilogo, scelta da un'agenda.
- Momenti del programma tipo e [posti](utilisation/offices.md#posti-secondo-il-giorno) impostati secondo il giorno.
- [Ripetizione](utilisation/offices.md#3-creare-le-celebrazioni) di una celebrazione rivista.
- [Programmi in PDF](utilisation/programmes.md#programmi-di-un-periodo): filtri e «I miei programmi».
- [Scheda di una raccolta](utilisation/repertoire.md#scheda-di-una-raccolta), copertine, [appendici](utilisation/repertoire.md#appendici) e [azioni su più elementi](utilisation/repertoire.md#agire-su-più-elementi).
- [Luoghi collegati](utilisation/offices.md#luoghi-collegati) e [cronologia degli organi](utilisation/orgues.md#cronologia-per-organo).
- [Rubrica](utilisation/annuaire.md): ogni riga apre una scheda.
- [Esterni](utilisation/exterieurs.md#eliminare-una-scheda): un solo pulsante «Elimina».
- [Impostazioni](administration/reglages.md) raggruppate.
- [Creazione di una celebrazione](utilisation/offices.md#3-creare-le-celebrazioni): ora vuota, e serie di un anno quando «Fino al» è vuoto.
- Programma tipo: [niente Gloria il 2 novembre, e casella per l'ottava di Pasqua](utilisation/repertoire.md#giorni-di-un-momento).
- [Assegnazione dei ruoli](utilisation/attribution.md): vista «Per persona» per fasce orarie, solo barre per il carico, pagina tolta dal menu.
- [Preparare i programmi](utilisation/preparer-programmes.md): copia sulle celebrazioni simili del giorno, spartito in una finestra, riepilogo di una settimana con raggruppamento, spartito ripreso contato come compilato.
- [Pubblicazione del calendario](utilisation/offices.md#4-pubblicare): casella per pubblicare anche i programmi terminati.
- [Spartito predefinito](utilisation/repertoire.md#spartito-predefinito), campo «Ordinario della Messa», appendici tolte dall'elenco, copertine e canti archiviati (in opzione) nell'esportazione.
- [Organi](utilisation/orgues.md#sovrapposizioni): avvertimento quando un luogo occupato ha già un organo prenotato.
- [Esterni](utilisation/exterieurs.md#eliminare-una-scheda): pulsante «Libera» prima dell'eliminazione.
- [«Dimentica i miei dispositivi»](administration/double-authentification.md) revoca anche gli assistenti connessi.
- Scheda «Riavvia l’assistente di configurazione» nelle impostazioni.
- [Assistenti connessi (MCP)](administration/assistants.md): disponibili anche nella versione stabile, spenti per impostazione predefinita, riservati agli amministratori.

### 0.2.0-alpha.12

- Schermata di [assegnazione dei ruoli](utilisation/attribution.md), a griglia o per persona, con avvisi e invio raggruppato delle notifiche.
- Pagina [«Preparare i programmi»](utilisation/preparer-programmes.md): tre viste, Messa intera, note della riunione, pubblicazione raggruppata.
- Nuove installazioni: l'applicazione non ha più [permessi di amministrazione sul database](installation/docker-compose.md#account-del-database).
- Pagina [«Prima di installare»](installation/avant-d-installer.md).
- Soglie [«Cantato di recente» e «Ben conosciuto»](utilisation/preparer-programmes.md#comporre-un-programma) impostabili in Impostazioni › Repertorio (8 settimane e 5 volte per impostazione predefinita).
- [Cambio di indirizzo e-mail](administration/double-authentification.md#cambio-di-indirizzo-e-mail): un avviso parte al vecchio indirizzo, salvo quando un amministratore cambia quello di un'altra persona.
- [Letture](utilisation/programmes.md#letture-aelf): ai primi vespri, l'intestazione indica «Primi vespri:» seguito dal nome del giorno successivo.
- Pagine più veloci.

### 0.2.0-alpha.11

- Campo [«Messa»](utilisation/repertoire.md#ordinario-della-messa) sui canti.
- [Testi](utilisation/repertoire.md#testi-dei-canti) in grassetto e corsivo; estrazione dagli spartiti migliorata.
- [Foglio dei canti](utilisation/programmes.md#foglio-dei-canti) con i testi, impostazione attiva per impostazione predefinita.
- Elenco dei canti raggruppato; categoria, ordinamento e raggruppamento delle raccolte.
- [Raccolte personalizzate](utilisation/repertoire.md#raccolte-personalizzate), in PDF semplice o da stampare a libretto.
- [Intestazione dei programmi](utilisation/programmes.md#intestazione-del-pdf) modificabile, e [programmi di un periodo](utilisation/programmes.md#programmi-di-un-periodo) in un PDF.
- [Impostazioni](administration/reglages.md) organizzate in schede, con ricerca.
- [Installazione](installation/docker-compose.md) con una domanda per schermata, con ripristino di un backup.
- [Assistente di configurazione](administration/reglages.md#assistente-di-configurazione).

### 0.2.0-alpha.10

- [Esportazione del repertorio](utilisation/repertoire.md) con filtri; importazione con anteprima, cronologia ed eliminazione di un'importazione.
- Calendario del mese: selezione di più celebrazioni da [assegnare o eliminare](utilisation/affecter.md), e assegnazione su tutta una serie.
- Server di posta: certificato di un'autorità interna, e «Verifica la connessione».
- [Connettore MCP per assistenti](administration/assistants.md), riservato agli amministratori.

Prima di aggiornare, leggete [Passare dalla 0.1 alla 0.2.0](installation/mise-a-jour.md).
