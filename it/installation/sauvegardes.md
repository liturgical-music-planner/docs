# Backup e ripristino

Un backup contiene il database (senza le sessioni di accesso) e i file caricati, cifrati con una passphrase. Non contiene il file `.env`, da conservare a parte.

```{warning}
La passphrase non è conservata dall'applicazione. Senza di essa, i backup sono illeggibili. Annotatela fuori dal server.
```

## Configurare

In Impostazioni › Backup (amministratori), pulsante «Configurare i backup» poi «Aggiungi una destinazione»:

1. Scegliete la destinazione.
2. Compilate i suoi campi. L'applicazione scrive e poi cancella un file di prova; se la prova fallisce, non viene salvato nulla.
3. L'applicazione genera la passphrase e la mostra una sola volta: copiatela, annotatela fuori dal server e spuntate la casella. Segue il primo backup. La passphrase è unica: vale per tutti i vostri backup, comprese le destinazioni aggiunte in seguito.

| Destinazione | Da fornire |
| --- | --- |
| Cartella del server | solo la durata di conservazione |
| Nextcloud | l'indirizzo del vostro Nextcloud, poi accedete sulla sua pagina e tornate a cliccare su «Ho autorizzato, verifica» |
| WebDAV | l'indirizzo della cartella (deve esistere), il nome utente e la password |
| kDrive (Infomaniak) | il numero del kDrive, la cartella, la vostra e-mail e una password per applicazione |
| pCloud | la regione dell'account, la cartella, la vostra e-mail e la vostra password |
| Archiviazione compatibile S3 | l'indirizzo del servizio, la regione, il nome dello spazio (deve esistere), la cartella, la chiave di accesso e la chiave segreta |
| Dropbox | la chiave della [vostra applicazione Dropbox](#dropbox), la cartella, poi il codice mostrato da Dropbox |
| Google Drive | l'ID client e il codice segreto della [vostra applicazione Google](#google-drive), la cartella, poi accedete sulla pagina di Google: il ritorno è automatico |

Potete aggiungerne una per ogni tipo: ogni backup è inviato a tutte. La frequenza è comune, la durata di conservazione (0: conservare tutto) si imposta per destinazione. Un errore su una non blocca le altre.

Con Nextcloud, Dropbox e Google Drive, nessuna password di questi servizi viene digitata nell'applicazione.

## Cartella dei backup

Per Nextcloud, kDrive, pCloud, S3, Dropbox e Google Drive, la cartella proposta è `lmp-backup`. Potete sceglierne un'altra, anche con sottocartelle (`musique/sauvegardes`); viene creata se manca. Una destinazione già configurata mantiene la sua cartella.

Date una cartella diversa a ogni installazione: due installazioni nella stessa cartella si cancellano a vicenda i backup. Se la cartella scelta contiene già dei backup o è usata da un'altra installazione, l'applicazione chiede di spuntare una casella prima di salvare. Dopo una reinstallazione, spuntatela se la cartella è proprio la vostra.

Per farsi riconoscere, ogni installazione lascia nella sua cartella online un piccolo file `lmp-instance-….txt`. Conservatelo. Una destinazione configurata prima di questa versione lo riceve quando la salvate di nuovo.

Durante un backup, una destinazione già configurata non può essere modificata né rimossa: aspettate che finisca.

## kDrive (Infomaniak)

Può essere necessaria un'offerta kDrive a pagamento (non confermato).

1. Nel vostro account Infomaniak, create una password per applicazione (sezione sicurezza dell'account).
2. Aprite kDrive nel browser e annotate il numero che segue `/drive/` nella barra degli indirizzi.
3. In Impostazioni › Backup, aggiungete «kDrive (Infomaniak)»: numero, cartella, e-mail, password per applicazione.

## pCloud

Può essere necessaria un'offerta pCloud a pagamento (non confermato).

1. In Impostazioni › Backup, aggiungete «pCloud».
2. Scegliete la regione del vostro account (Europa o Stati Uniti), poi la cartella, la vostra e-mail e la vostra password pCloud.

## Archiviazione compatibile S3

Per OVHcloud, Scaleway e gli altri fornitori compatibili S3.

1. Presso il fornitore, create uno spazio («bucket») privato, riservato ai backup. Non attivate né la conservazione delle versioni né il blocco dei file: i vecchi backup non sarebbero davvero cancellati.
2. Create una chiave di accesso e la sua chiave segreta, con il diritto di elencare, leggere, scrivere e cancellare in questo spazio. Annotate la chiave segreta: spesso è mostrata una sola volta.
3. Rilevate l'indirizzo del servizio («endpoint») senza il nome dello spazio, e la regione. Per esempio `https://s3.gra.io.cloud.ovh.net` e `gra`, oppure `https://s3.fr-par.scw.cloud` e `fr-par`.
4. In Impostazioni › Backup, aggiungete «Archiviazione compatibile S3» e compilate i campi.

Se la prova fallisce, il messaggio dice che cosa correggere. La chiave segreta è salvata cifrata e non viene più mostrata.

## Dropbox

Ogni ente crea la propria applicazione Dropbox: è gratuito, e ha accesso solo a una cartella riservata, non al resto del vostro Dropbox. Le schermate di Dropbox sono in inglese e le loro diciture possono cambiare.

### Creare l'applicazione Dropbox

1. Accedete all'account Dropbox che riceverà i backup, poi aprite [dropbox.com/developers/apps](https://www.dropbox.com/developers/apps) e cliccate su «Create app».
2. Scegliete «Scoped access», poi «App folder» (e non «Full Dropbox»).
3. Date un nome all'applicazione. Deve essere unico presso Dropbox; sarà anche il nome della cartella creata in «Applications» («Apps»). Confermate con «Create app».
4. Nella scheda «Permissions», selezionate `files.metadata.read`, `files.content.read` e `files.content.write`, poi cliccate su «Submit». Fatelo prima di collegare l'applicazione: un permesso selezionato più tardi obbliga a collegarsi di nuovo.
5. Nella scheda «Settings», controllate che «Allow public clients (Implicit Grant & PKCE)» sia impostato su «Allow».
6. Nella stessa scheda, copiate «App key». Non usate «App secret». Lasciate «Redirect URIs» vuoto e l'applicazione in modalità «Development».

### Collegare

1. In Impostazioni › Backup, aggiungete «Dropbox»: incollate la chiave dell'applicazione, scegliete la cartella, digitate la vostra password di accesso all'applicazione, poi «Continua».
2. Cliccate su «Apri Dropbox», accedete allo stesso account e autorizzate l'applicazione.
3. Copiate il codice mostrato da Dropbox, tornate alla pagina delle impostazioni, incollatelo e cliccate su «Conferma il codice».

I backup arrivano in `Applications/nome della vostra applicazione/lmp-backup`. Controllate lo spazio libero del vostro account Dropbox.

I file cancellati restano per un certo tempo tra i file eliminati di Dropbox, secondo la vostra offerta.

Se più tardi l'accesso è rifiutato, modificate la destinazione e spuntate «Connettermi di nuovo a Dropbox». Rimuovere la destinazione toglie anche l'accesso; l'applicazione Dropbox e i backup restano, da cancellare voi stessi su dropbox.com se non li volete più.

## Google Drive

Ogni ente crea la propria applicazione Google: è gratuito, e vede solo i file che ha creato, non il resto del vostro Google Drive. Calcolate una quindicina di minuti, una sola volta. Le diciture qui sotto sono quelle della console in inglese; possono cambiare.

Google richiede che l'indirizzo della vostra installazione (`URL_PUBLIQUE`) sia in https con un vero nome di dominio: un indirizzo IP o un nome interno è rifiutato.

### Creare l'applicazione Google

1. In Impostazioni › Backup, scegliete «Google Drive» e tenete la pagina aperta: mostra l'indirizzo di ritorno da copiare al passaggio 6. Assomiglia a `https://musique.exemple.org/settings/backups/google/return/`.
2. Aprite [console.cloud.google.com](https://console.cloud.google.com/) e create un progetto («New project»), riservato a questa installazione.
3. Aprite «APIs & Services» › «Library», cercate «Google Drive API» e cliccate su «Enable».
4. Aprite «Google Auth Platform» (o «OAuth consent screen») e cliccate su «Get started»: un nome di applicazione, la vostra e-mail, poi «External». Con un account Google Workspace del vostro ente, va bene anche «Internal». Se Google propone «Personal», la scelta è definitiva e funziona solo con l'account Google che crea il progetto. In questi due casi, il passaggio 5 è inutile.
5. In «Audience», cliccate su «Publish app» per passare a «In production». In modalità «Testing», il collegamento scade dopo 7 giorni e i backup si fermano.
6. In «Clients», cliccate su «Create client», tipo «Web application». Sotto «Authorized redirect URIs», aggiungete l'indirizzo di ritorno, copiato identico. Confermate.
7. Copiate l'ID client («Client ID») e il codice segreto («Client secret»). Google può mostrare il codice segreto una sola volta.

L'applicazione chiede solo l'autorizzazione `drive.file`, che Google classifica come non sensibile.

### Collegare

1. Nella pagina rimasta aperta, incollate l'ID client e il codice segreto, scegliete la cartella, digitate la vostra password di accesso all'applicazione, poi «Continua».
2. Cliccate su «Accedi con Google», scegliete l'account che riceverà i backup e accettate l'accesso. Google può avvisare che l'applicazione non è verificata: è la vostra, potete continuare.
3. Tornate automaticamente nell'applicazione, che fa la prova e salva.

| Messaggio di Google | Che cosa fare |
| --- | --- |
| `redirect_uri_mismatch` | l'indirizzo di ritorno dichiarato al passaggio 6 è diverso: copiatelo di nuovo, poi aspettate qualche minuto |
| `access_denied` | l'applicazione è rimasta in «Testing»: rifate il passaggio 5 |
| `org_internal` | l'applicazione è «Internal» e questo account non è del vostro ente: cambiate account o scegliete «External» |

Controllate lo spazio libero dell'account Google: è condiviso con Gmail e Google Foto.

Se più tardi l'accesso è rifiutato, modificate la destinazione e spuntate «Connettermi di nuovo a Google». Google toglie l'accesso anche se non è stato usato per sei mesi: mantenete una frequenza più breve.

Rimuovere la destinazione toglie a questo account l'accesso di tutto il progetto Google. Un'altra installazione che usasse lo stesso progetto e lo stesso account sarebbe quindi scollegata: create un progetto per installazione. I backup restano in Google Drive, da cancellare voi stessi se non li volete più.

Conservate il progetto Google: un'altra applicazione Google non vedrebbe i backup già fatti. Potreste comunque scaricarli da drive.google.com e ripristinarli come file.

## Cambio della passphrase

In Impostazioni › Backup, «Rigenera la passphrase» mostra una nuova passphrase, da annotare come la prima. Sostituisce la vecchia per tutte le destinazioni.

Dopo un cambio di passphrase, i vecchi backup di ogni destinazione sono cancellati appena questa ne ha ricevuto uno nuovo.

## Cartella del server

Per impostazione predefinita, i backup vanno nel volume Docker `sauvegardes`. Per scegliere una cartella del server, riservata a questo uso, aggiungete a `.env` (lo propone anche il [generatore](docker-compose.md)):

```
DOSSIER_HOTE_SAUVEGARDES=/srv/lmp-sauvegardes
```

Poi autorizzate l'applicazione a scriverci (altrimenti la prova fallisce) e riavviate:

```
docker compose run --rm --no-deps -u root app chown app /sauvegardes
docker compose up -d
```

Su un'istanza esistente, i backup già fatti restano nel volume: copiateli prima con `docker compose cp app:/sauvegardes ./copie`.

Questa cartella non protegge da un guasto del server. Copiate il suo contenuto altrove o aggiungete una destinazione su un altro server.

## Quando partono

L'applicazione controlla ogni ora se un backup è dovuto, anche senza alcuna visita, secondo la frequenza impostata. Non c'è nulla da programmare sul server.

Dopo un errore, la destinazione viene riprovata dopo 6 ore; gli amministratori sono avvisati al massimo una volta al giorno, nell'applicazione e, se la posta è configurata, per e-mail.

Per un backup immediato: «Esegui un backup ora», oppure `docker compose exec -T app python manage.py backup`.

## Ripristinare

```{warning}
Ripristinate solo i vostri backup: il loro contenuto sostituisce tutto il database, compresi gli account amministratori.
```

Il ripristino sostituisce tutto il database e tutti i file. Chiede di digitare `RESTAURER`, poi la passphrase: eseguitelo in un terminale, senza l'opzione `-T`. Prevedete abbastanza spazio libero sul server: il backup vi viene decompresso mentre i vecchi file sono ancora conservati.

1. Fermate l'applicazione, lasciando avviato il database: `docker compose stop app`
2. Elencate i backup: `docker compose run --rm app python manage.py restore`. Ogni riga indica dove si trova, per esempio `lmp-AAAAMMJJ-HHMMSS.sauvegarde  (local, webdav)`.
3. Ripristinate: `docker compose run --rm app python manage.py restore lmp-AAAAMMJJ-HHMMSS.sauvegarde`. Per scegliere da dove prenderlo, aggiungete `--destination local`, `nextcloud`, `webdav`, `kdrive`, `pcloud`, `s3`, `dropbox` o `google`.
4. Riavviate: `docker compose up -d`
5. [Riprendete gli invii](#riprendere-gli-invii) dei backup.

Se il ripristino si interrompe, lasciate `app` ferma e rieseguite il comando mostrato. I file precedenti sono conservati in una cartella `.restauration-anciens-…`. Il backup preso da una destinazione è conservato, sempre cifrato, in `.restauration-archive`. Entrambi sono cancellati dopo la riuscita. Fino ad allora, non viene fatto alcun backup.

### Riprendere gli invii

Dopo un ripristino, anche interrotto, gli invii sono sospesi: nessun backup viene fatto né cancellato, e la passphrase non può essere cambiata. Elencare i backup e ripristinare restano possibili. Una fascia di avviso lo ricorda agli amministratori.

Le destinazioni e la passphrase tornano quelle della data del backup. Sull'istanza vera, controllate le destinazioni in Impostazioni › Backup, poi cliccate su «Riprendi gli invii» e digitate la vostra password di accesso. Su una copia di prova, [rimuovetele](#su-una-copia-di-prova).

## Dal browser, su un'istanza nuova

Finché non esiste alcun account, la [procedura guidata di installazione](docker-compose.md) propone «Ripristina un backup». Chiede il codice di installazione, il file `lmp-….sauvegarde` e la passphrase.

- Ricopiate prima la `CLE_SECRETE` del vecchio `.env`. Senza di essa, le password dei servizi e l'autenticazione a due fattori con l'applicazione sono perse.
- Il file è limitato a 2 GB. Il server deve avere libero almeno quattro volte la sua dimensione. Oltre, usate il [comando](#su-un-server-nuovo).
- La cartella dei file caricati deve essere vuota.

Accedete poi con un account del backup, quindi [riprendete gli invii](#riprendere-gli-invii).

## Su un server nuovo

1. Installate Docker e recuperate `compose.yaml`.
2. Ricopiate il vecchio `.env`. In mancanza, createne uno con il generatore; dovrete allora ricollegare Nextcloud, Dropbox e Google Drive (con il suo codice segreto), o inserire di nuovo la password o la chiave segreta degli altri spazi online, [riprendere gli invii](#riprendere-gli-invii), generare una nuova passphrase nelle impostazioni e riconfigurare i secondi fattori.
3. Mettete il backup (da Nextcloud o dalla vostra copia) in una cartella leggibile da tutti, per esempio `./recup` (`chmod -R a+rX recup`).
4. Eseguite:

```
docker compose pull
docker compose up -d base
docker compose run --rm -v "$PWD/recup:/recup:ro" app python manage.py restore /recup/lmp-AAAAMMJJ-HHMMSS.sauvegarde
docker compose up -d
```

Poi [riprendete gli invii](#riprendere-gli-invii).

## Su una copia di prova

Una copia ripristinata riprende le destinazioni dell'istanza vera. Poiché gli [invii sono sospesi](#riprendere-gli-invii), non può né scrivervi né cancellarvi backup. Non cliccate su «Riprendi gli invii»: aprite Impostazioni › Backup e rimuovete ogni destinazione.

Rimuovere o ricollegare Nextcloud, Dropbox o Google Drive non revoca l'accesso dell'istanza vera, nemmeno dopo «Riprendi gli invii». Quindi nemmeno sull'istanza vera ripristinata il vecchio accesso viene revocato: l'applicazione indica come toglierlo voi stessi.

```{warning}
Salvare la modifica di una destinazione vi scrive dei piccoli file, anche quando gli invii sono sospesi. Su una copia, rimuovete la destinazione invece di modificarla.
```

Date alla copia anche una propria cartella dei backup (`DOSSIER_HOTE_SAUVEGARDES`) se è sullo stesso server.

## Dopo un ripristino

La cancellazione automatica dei dati viene rieseguita. Rifate le anonimizzazioni e le cancellazioni manuali successive alla data del backup. Tutti gli utenti devono accedere di nuovo. Gli [assistenti](../administration/assistants.md) perdono l'accesso: ogni amministratore deve autorizzare di nuovo i propri.
