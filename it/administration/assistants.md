# Assistenti connessi (MCP)

Il connettore permette a un assistente di intelligenza artificiale, per esempio Claude o ChatGPT, di consultare l'applicazione e, se lo autorizzate, di modificarla. Usa il protocollo MCP (*Model Context Protocol*), che serve a collegare un assistente a un'applicazione.

```{warning}
Il connettore trasmette dati a un servizio esterno e può permettere di modificarli. Fate un [backup](../installation/sauvegardes.md) prima di autorizzare la scrittura.

- L'assistente legge tutto ciò che vede l'account che lo autorizza, nomi compresi. Ciò che legge va al suo fornitore, secondo le sue condizioni.
- Può sbagliarsi, o seguire un'istruzione nascosta in un testo.
- Con la scrittura, può modificare o eliminare molti elementi in pochi secondi.
```

Il connettore è disponibile anche nelle versioni stabili. È spento per impostazione predefinita e riservato agli amministratori.

## Attivare

1. Aprite Impostazioni › **Assistenti connessi (MCP)**.
2. Spuntate «Attivare il connettore per assistenti (MCP)».
3. La scrittura si imposta a parte, con «Autorizzare la scrittura da parte degli assistenti». Lasciatela deselezionata per un assistente che si limita a leggere.
4. Salvate. La pagina mostra l'**Indirizzo da dare all'assistente**: è l'indirizzo della vostra istanza seguito da `/mcp`.

## Collegare Claude o ChatGPT

1. Nell'assistente, aggiungete un connettore MCP e incollate l'indirizzo. La posizione di questa impostazione dipende dall'assistente e dal vostro abbonamento: vedete la sua documentazione.
2. L'assistente apre la vostra applicazione. Accedete con un account amministratore.
3. La pagina **Autorizzare un assistente** indica il nome dell'applicazione che chiede l'accesso e l'indirizzo di ritorno. Questo nome è dato dall'applicazione stessa, non è verificato. Accettate solo se avete appena avviato voi la richiesta.
4. Se l'assistente chiede anche di scrivere, compare la casella «Autorizzare anche la scrittura». È deselezionata. La scrittura è possibile solo se è autorizzata anche nelle impostazioni.
5. Cliccate su «Autorizza».

L'applicazione usa OAuth: non copiate né password né token nell'assistente.

Un assistente online deve poter raggiungere la vostra istanza da Internet. L'accesso è rifiutato finché l'account deve ancora attivare l'autenticazione a due fattori obbligatoria o accettare l'uso dei suoi dati.

## Che cosa può fare l'assistente

Agisce a nome dell'account che lo ha autorizzato, con i suoi permessi. Per creare una serie di celebrazioni, deve indicare una data di fine o un numero di celebrazioni.

| Ambito | Lettura | Con la scrittura |
|---|---|---|
| Repertorio | Cercare e vedere i canti. | Creare, modificare, archiviare, eliminare un canto. |
| Raccolte | Vedere le raccolte e il loro indice, leggere le pagine del PDF. | Creare, modificare, eliminare una raccolta; completare e correggere il suo indice. |
| Calendario delle celebrazioni | Vedere le celebrazioni, i posti, i volontari; proporre persone; mostrare l'anteprima di un'assegnazione o di un'eliminazione. | Creare, modificare, annullare, pubblicare, eliminare celebrazioni; assegnare; rispondere a un volontario. |
| Programmi | Vedere un programma, proporre canti, elencare gli spartiti proposti. | Comporre e pubblicare un programma; rispondere a uno spartito proposto. |
| Organi | Vedere gli organi, le prenotazioni e le richieste. | Prenotare, modificare, annullare; rispondere a una richiesta. |

Le persone interessate sono avvisate come quando agite nell'applicazione. La pubblicazione di celebrazioni non si può annullare. Dopo la risposta a una richiesta d'organo data da un assistente, non parte nessuna e-mail: avvisate voi il richiedente senza account.

## Che cosa non può fare

- Inviare un file PDF: spartiti e raccolte si caricano nell'applicazione.
- Gestire gli account, i ruoli o le impostazioni.
- Esportare o importare il repertorio.

## Inserire l'indice di una raccolta

1. Nell'applicazione, create la raccolta o apritela, poi «Modifica» per caricarvi il suo PDF.
2. Autorizzate l'assistente con la scrittura.
3. Chiedetegli di completare l'indice di questa raccolta. Legge le pagine a gruppi di 4 al massimo e aggiunge le righe a blocchi di 30 al massimo.
4. Rileggete l'indice. Il testo di una pagina scansionata è riconosciuto automaticamente e può contenere errori. Le pagine dell'indice sono quelle del PDF, non i numeri stampati.

## Revocare un accesso

- **Il mio profilo › Assistenti autorizzati**: «Revoca l'accesso». Ogni amministratore vi vede i propri.
- Cambiare password o cliccare su «[Dimentica i miei dispositivi](double-authentification.md)» revoca tutti gli assistenti dell'account. Anche disattivare l'account o togliergli lo stato di amministratore.
- Deselezionare «Attivare il connettore» revoca le autorizzazioni di tutti.
- Dopo un [ripristino](../installation/sauvegardes.md), gli assistenti vanno autorizzati di nuovo.

Le autorizzazioni, le revoche e ogni scrittura sono registrate nel [diario](journal.md).

*Traduzione automatica, correzioni benvenute.*
