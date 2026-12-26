# Autenticazione a due fattori

Ogni utente può attivarla in **Il mio profilo › Autenticazione a due fattori**.

## Mezzi

Dopo la password viene chiesto un codice. Lo fornisce un'applicazione che genera codici (codice QR o chiave) oppure viene inviato per e-mail, se l'istanza invia e-mail. Si può attivare l'uno, l'altro o entrambi, e per accedere basta un solo codice. Se l'applicazione è attiva, nessuna e-mail viene inviata d'ufficio; il pulsante «Ricevi un codice per e-mail» ne invia una quando è attiva anche l'e-mail.

L'e-mail contiene anche un link, da aprire nello stesso browser. All'accesso, compila il codice in anticipo. Quando si aggiunge questo mezzo, porta a una schermata che non convalida nulla prima di un clic su «Entra nell'applicazione», con la casella «Non chiedermi più un codice per 30 giorni su questo dispositivo».

## Aggiungere, rimuovere, sostituire

Ogni mezzo si aggiunge e si rimuove separatamente, e l'applicazione può essere sostituita (nuovo telefono). Per aggiungere, rimuovere, sostituire e rigenerare i codici serve la password attuale. Rimuovere l'ultimo mezzo disattiva l'autenticazione a due fattori, salvo quando è obbligatoria.

Ogni mezzo mostra da quale data è attivato, salvo quelli attivati prima che le date fossero registrate. L'applicazione può ricevere un nome facoltativo (40 caratteri), modificabile in questa pagina e cancellato alla rimozione o al cambio di telefono.

A ogni attivazione, aggiunta, rimozione, sostituzione, rigenerazione dei codici o rimozione da parte di un amministratore, la persona riceve un'e-mail di avviso senza codici né segreti, se l'istanza invia e-mail. L'attivazione, l'aggiunta o la sostituzione di un mezzo e «Dimentica i miei dispositivi» chiudono le sue altre sessioni; la sessione in corso resta aperta.

## Codici di emergenza e dispositivi ricordati

- Il kit di sicurezza comprende dieci codici di emergenza monouso, mostrati una sola volta all'attivazione o alla rigenerazione. Stampateli. Il pulsante «Copia» copia un codice per riga, senza altro; i codici non sono numerati.
- All'accesso, «Non ho accesso a questo mezzo» propone l'altro mezzo attivo, poi i codici di emergenza, che prima non sono menzionati da nessuna parte.
- La casella «Ricorda questo dispositivo» esonera dal codice per 30 giorni. «Dimentica i miei dispositivi» annulla l'esonero e chiude le altre sessioni, come pure ogni cambio di password o aggiunta di un mezzo. Questo pulsante revoca anche gli [assistenti connessi](assistants.md) all'account.

## Obbligo

Si imposta in Impostazioni › Sicurezza (nessuno, amministratori, tutti). Le persone interessate vedono un promemoria per 14 giorni a partire dalla prima pagina visualizzata, dopo di che resta accessibile solo l'attivazione. Gli esterni non sono interessati.

Un amministratore soggetto all'obbligo deve avere l'applicazione e non può rimuoverla. L'e-mail da sola non basta, ma può aggiungersi: un amministratore che ha solo l'e-mail accede ancora con il codice per e-mail, poi, trascorso il termine, può aprire solo la pagina di aggiunta dell'applicazione. Per gli altri account basta l'uno o l'altro mezzo. Senza obbligo, un amministratore mantiene la scelta.

## Cambio di indirizzo e-mail

Per cambiare l'indirizzo di un account che riceve i codici per e-mail serve anche il permesso «Assegnare permessi». Per cambiare il vostro, rimuovete prima il mezzo e-mail, dopo aver aggiunto l'applicazione se c'è solo quello.

Dopo un cambio di indirizzo, un avviso parte al vecchio indirizzo, se l'istanza invia e-mail. Non ce n'è quando un amministratore cambia l'indirizzo di un'altra persona.

## Blocco e recupero

- Dopo 10 codici sbagliati, l'account è bloccato per 5 minuti, in qualsiasi sessione. Il blocco è registrato nel diario.
- Dopo 30 codici rifiutati in 24 ore, l'account è bloccato per 24 ore. La persona riceve un'e-mail al primo blocco. «Password dimenticata» (nuova password) toglie il blocco.
- Se la persona non ha più accesso al suo account, un amministratore (permesso «Assegnare permessi») clicca su «Rimuovi l'autenticazione a due fattori» in Utenti, poi invia un nuovo link di accesso.
- Per l'ultimo amministratore, eseguite sul server il comando seguente, che rende anche l'account amministratore: `docker compose exec app python manage.py create_admin adresse --remove-two-factor`.

*Traduzione automatica, correzioni benvenute.*
