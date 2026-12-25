# Comandi da terminale

Questi comandi si eseguono sul server, nella cartella che contiene `compose.yaml`. L'uso normale si fa nell'applicazione: i comandi servono per risolvere problemi, per il ripristino e per gli script. I messaggi dei comandi sono in francese.

Con `docker compose exec app`, il comando viene eseguito nell'applicazione avviata. Con `docker compose run --rm app`, viene eseguito in un contenitore temporaneo, eliminato subito dopo.

```{note}
L'accesso al server dà tutti i permessi sull'applicazione. Riservatelo a persone di fiducia.
```

| Comando | Funzione |
| --- | --- |
| [`create_admin`](#create-admin) | rendere amministratore un account, o crearne uno |
| [`backup`](#backup) | fare un backup |
| [`restore`](#restore) | elencare i backup, ripristinarne uno |
| [`erase_data`](#erase-data) | cancellare i dati personali arrivati a scadenza |
| [`duplicate_emails`](#duplicate-emails) | elencare le e-mail doppie |
| [`import_calendar`](#import-calendar) | leggere il calendario AELF |
| [`check_version`](#check-version) | cercare una nuova versione |
| [`demo`](#demo) | reinizializzare un sito dimostrativo |

(create-admin)=
## create_admin

Soccorso quando nessun amministratore può più accedere. Il primo account si crea con la [procedura guidata di installazione](docker-compose.md).

```
docker compose exec app python manage.py create_admin prenom.nom@exemple.org
```

Un account esistente diventa amministratore e viene riattivato. Un indirizzo sconosciuto crea l'account. Il comando mostra un link di accesso, valido 3 giorni. L'operazione è registrata nel diario. La procedura guidata di installazione non si riapre.

| Opzione | Effetto |
| --- | --- |
| `--first-name` | nome di battesimo, usato solo alla creazione dell'account |
| `--last-name` | cognome, usato solo alla creazione dell'account |
| `--remove-two-factor` | rimuove anche l'autenticazione a due fattori dell'account |

Finché un amministratore può accedere, usate la pagina «Utenti».

(backup)=
## backup

Fa un backup cifrato verso ogni destinazione impostata e ne mostra il nome. Configurate prima i [backup](sauvegardes.md) in Impostazioni › Backup.

```
docker compose exec -T app python manage.py backup
```

| Opzione | Effetto |
| --- | --- |
| `--if-due` | fa il backup solo se la frequenza impostata lo richiede; l'applicazione lo esegue da sé ogni ora |
| `--startup` | riservata all'avvio dell'applicazione: scarta un backup interrotto da un arresto, senza farne uno. Non eseguitela a mano |
| `--new-passphrase` | legge una nuova passphrase dallo standard input, fa un backup con essa e la installa |

```{warning}
Con `--new-passphrase`, ogni destinazione cancella i vecchi backup appena ne ha ricevuto uno nuovo.
```

Nell'applicazione, usate «Esegui un backup ora» (Impostazioni › Backup). La passphrase si cambia nella stessa pagina.

(restore)=
## restore

Senza argomenti, elenca i backup. Con il nome di un backup o il percorso di un file, sostituisce il database e i file caricati con il suo contenuto.

```{warning}
Il ripristino sostituisce tutti i dati attuali. Quanto inserito dopo il backup va perso. Fermate prima l'applicazione e seguite la [procedura di ripristino](sauvegardes.md).
```

Poiché l'applicazione è ferma, usate `run --rm` al posto di `exec`, in un terminale e senza l'opzione `-T`:

```
docker compose stop app
docker compose run --rm app python manage.py restore
docker compose run --rm app python manage.py restore lmp-AAAAMMJJ-HHMMSS.sauvegarde
docker compose up -d
```

Il comando chiede di digitare `RESTAURER`, poi la passphrase. In seguito, gli invii dei backup sono [sospesi](sauvegardes.md#riprendere-gli-invii). Il comando esegue anche `erase_data`.

| Opzione | Effetto |
| --- | --- |
| `--destination` | destinazione da cui prendere il backup: `local`, `nextcloud`, `webdav`, `kdrive`, `pcloud`, `s3`, `dropbox` o `google` |

(erase-data)=
## erase_data

Cancella i dati personali che hanno superato le durate impostate in Impostazioni › Dati personali, e mostra il numero di elementi trattati. Non ha effetto finché l'anteprima non è approvata in quella pagina.

```{warning}
La cancellazione è definitiva.
```

```
docker compose exec app python manage.py erase_data
```

Nessuna opzione propria. L'applicazione la esegue da sé una volta al giorno, alla prima visita di una persona collegata. Di norma non dovete eseguirla.

(duplicate-emails)=
## duplicate_emails

Elenca gli indirizzi e-mail usati da più account o esterni, con i nomi. Non modifica nulla. Non mostra nulla se non ci sono doppioni.

```
docker compose exec app python manage.py duplicate_emails
```

Nessuna opzione propria. La pagina «Esterni» mostra la stessa avvertenza.

(import-calendar)=
## import_calendar

Legge il calendario AELF quando è stato richiesto un periodo o AELF ha pubblicato nuovi giorni. Non modifica il calendario: le differenze attendono il vostro consenso nell'applicazione.

```
docker compose exec app python manage.py import_calendar
```

Nessuna opzione propria. L'applicazione la esegue da sé ogni ora. Di norma non dovete eseguirla.

(check-version)=
## check_version

Cerca su GitHub se è pubblicata una versione più recente, al massimo una volta al giorno. Non installa nulla. Non ha effetto se la ricerca è disattivata in Impostazioni › Nuove versioni.

```
docker compose exec app python manage.py check_version
```

Nessuna opzione propria. L'applicazione la esegue da sé ogni ora. Di norma non dovete eseguirla.

(demo)=
## demo

Riservata a un sito dimostrativo. Ricrea dati inventati, datati rispetto al giorno di esecuzione.

```{warning}
Questo comando cancella tutto il database e i file caricati. Non eseguitelo mai sulla vostra istanza.
```

```
docker compose exec app python manage.py demo
```

Nessuna opzione propria. Rifiuta di eseguirsi se l'impostazione `DEMO` non è attivata, o se il database contiene un account il cui indirizzo non finisce con `@exemple.org`. Nessuna pagina dell'applicazione la sostituisce.

*Traduzione automatica, correzioni benvenute.*
