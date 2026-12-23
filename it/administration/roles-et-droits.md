# Chi fa che cosa

Un modello di permessi è uno schema di permessi e di ruoli. Ogni account ha i propri permessi: assegnare un modello li copia sull'account mantenendo il collegamento di origine, poi si possono aggiungere o togliere persona per persona. Modificare un modello non cambia nessun account senza una richiesta esplicita (vedi più avanti).

## Nome e cognome

Sono obbligatori. La procedura guidata di installazione li chiede al primo amministratore. Un account creato con `create_admin` senza le opzioni `--first-name` e `--last-name` ha i campi vuoti e deve compilarli all'accesso prima di raggiungere il resto. Lo stesso vale se il cognome o il nome è ancora quello provvisorio «Nom» o «Prénom». Restano accessibili solo la disconnessione, l'autenticazione a due fattori e il logo.

## Amministratore

La casella «Amministratore: tutti i permessi» della pagina Permessi dà l'intero catalogo, qualunque siano i permessi propri dell'account. Solo un amministratore può nominarne un altro, o vedere e modificare i permessi di un amministratore. L'ultimo amministratore attivo non può essere né rimosso né disattivato. I permessi restano assegnabili uno per uno agli altri account.

L'obbligo di autenticazione a due fattori per gli «amministratori» riguarda solo gli account che hanno questa casella, e solo un amministratore può modificare l'impostazione «autenticazione a due fattori obbligatoria per». Nominare un amministratore fa scadere i link di accesso già inviati a quell'account.

## Assegnare permessi

Nella pagina **Permessi** di una persona, le caselle spuntate sono i suoi permessi. Scegliere un modello spunta i permessi che dà; nulla è salvato prima di «Salva». Le indicazioni di permesso aggiunto o tolto segnalano una differenza rispetto ai suoi modelli, e una successiva modifica di un modello non cambia l'account. La casella per spuntare tutto agisce su una categoria o sull'insieme.

| Modello iniziale | Che cosa permette |
|---|---|
| Amministratore tecnico | Account, diario, impostazioni dell'istanza. |
| Maestro di cappella | Tutto, salvo le impostazioni dell'istanza. |
| Organista, Cantore | Vedere il calendario pubblicato, proporsi, vedere gli spartiti. L'organista può anche vedere e prenotare gli organi, e segnalare un problema. |
| Gestione degli organi | Schede degli organi, prenotazioni, richieste, manutenzione, segnalazioni. |

Senza alcun permesso, una persona vede la sua pagina iniziale, le sue notifiche, le sue assenze e le celebrazioni pubblicate a cui è assegnata.
