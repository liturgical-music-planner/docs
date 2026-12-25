# Opdrachten op de opdrachtregel

Deze opdrachten voert u uit op de server, in de map met `compose.yaml`. Het gewone gebruik gebeurt in de toepassing: de opdrachten dienen om problemen op te lossen, terug te zetten en voor scripts. De berichten van de opdrachten zijn in het Frans.

Met `docker compose exec app` loopt de opdracht in de gestarte toepassing. Met `docker compose run --rm app` loopt ze in een tijdelijke container, die daarna wordt verwijderd.

```{note}
Wie toegang tot de server heeft, heeft alle rechten op de toepassing. Geef die alleen aan vertrouwde personen.
```

| Opdracht | Doel |
| --- | --- |
| [`create_admin`](#create-admin) | een account beheerder maken, of er een aanmaken |
| [`backup`](#backup) | een back-up maken |
| [`restore`](#restore) | de back-ups tonen, er een terugzetten |
| [`erase_data`](#erase-data) | de persoonsgegevens wissen waarvan de termijn verstreken is |
| [`duplicate_emails`](#duplicate-emails) | dubbele e-mailadressen tonen |
| [`import_calendar`](#import-calendar) | de AELF-kalender lezen |
| [`check_version`](#check-version) | naar een nieuwe versie zoeken |
| [`demo`](#demo) | een demonstratiesite opnieuw instellen |

(create-admin)=
## create_admin

Noodoplossing als geen enkele beheerder zich nog kan aanmelden. Het eerste account maakt u aan met de [installatieassistent](docker-compose.md).

```
docker compose exec app python manage.py create_admin prenom.nom@exemple.org
```

Een bestaand account wordt beheerder en wordt weer ingeschakeld. Een onbekend adres maakt het account aan. De opdracht toont een toegangslink, 3 dagen geldig. De handeling wordt in het logboek geschreven. De installatieassistent gaat niet opnieuw open.

| Optie | Gevolg |
| --- | --- |
| `--first-name` | voornaam, alleen gebruikt bij het aanmaken van het account |
| `--last-name` | naam, alleen gebruikt bij het aanmaken van het account |
| `--remove-two-factor` | verwijdert ook de tweestapsverificatie van het account |

Zolang een beheerder zich kan aanmelden, gebruikt u de pagina ‘Gebruikers’.

(backup)=
## backup

Maakt een versleutelde back-up naar elke ingestelde locatie en toont de naam ervan. Stel eerst de [back-ups](sauvegardes.md) in bij Instellingen › Back-ups.

```
docker compose exec -T app python manage.py backup
```

| Optie | Gevolg |
| --- | --- |
| `--if-due` | maakt alleen een back-up als de ingestelde frequentie dat vraagt; de toepassing start dit zelf elk uur |
| `--startup` | voorbehouden aan het opstarten van de toepassing: vergeet een back-up die door een stop is onderbroken, zonder er een te maken. Voer ze niet met de hand uit |
| `--new-passphrase` | leest een nieuwe wachtwoordzin op de standaardinvoer, maakt er een back-up mee en stelt hem in |

```{warning}
Met `--new-passphrase` wist elke locatie haar oude back-ups zodra ze een nieuwe heeft ontvangen.
```

Gebruik in de toepassing ‘Nu een back-up maken’ (Instellingen › Back-ups). De wachtwoordzin wijzigt u ook op die pagina.

(restore)=
## restore

Zonder argument toont ze de back-ups. Met de naam van een back-up of het pad van een bestand vervangt ze de database en de verstuurde bestanden door de inhoud ervan.

```{warning}
Terugzetten vervangt alle huidige gegevens. Wat sinds de back-up is ingevoerd, gaat verloren. Stop eerst de toepassing en volg de [procedure voor het terugzetten](sauvegardes.md).
```

Omdat de toepassing gestopt is, gebruikt u `run --rm` in plaats van `exec`, in een terminal en zonder de optie `-T`:

```
docker compose stop app
docker compose run --rm app python manage.py restore
docker compose run --rm app python manage.py restore lmp-AAAAMMJJ-HHMMSS.sauvegarde
docker compose up -d
```

De opdracht vraagt u `RESTAURER` te typen en daarna de wachtwoordzin. Daarna zijn de verzendingen van back-ups [onderbroken](sauvegardes.md#verzendingen-hervatten). Ze start ook `erase_data`.

| Optie | Gevolg |
| --- | --- |
| `--destination` | locatie waar de back-up vandaan komt: `local`, `nextcloud`, `webdav`, `kdrive`, `pcloud`, `s3`, `dropbox` of `google` |

(erase-data)=
## erase_data

Wist de persoonsgegevens die ouder zijn dan de termijnen bij Instellingen › Persoonsgegevens, en toont het aantal behandelde elementen. Ze doet niets zolang het voorbeeld niet op die pagina is goedgekeurd.

```{warning}
Het wissen is definitief.
```

```
docker compose exec app python manage.py erase_data
```

Geen eigen opties. De toepassing start ze zelf eenmaal per dag, bij het eerste bezoek van een aangemelde persoon. Normaal hoeft u ze niet te starten.

(duplicate-emails)=
## duplicate_emails

Toont de e-mailadressen die bij meerdere accounts of externen staan, met de namen. Wijzigt niets. Toont niets als er geen dubbele zijn.

```
docker compose exec app python manage.py duplicate_emails
```

Geen eigen opties. De pagina ‘Externen’ toont dezelfde waarschuwing.

(import-calendar)=
## import_calendar

Leest de AELF-kalender wanneer er een periode is aangevraagd of AELF nieuwe dagen heeft gepubliceerd. Wijzigt de kalender niet: de verschillen wachten in de toepassing op uw toestemming.

```
docker compose exec app python manage.py import_calendar
```

Geen eigen opties. De toepassing start ze zelf elk uur. Normaal hoeft u ze niet te starten.

(check-version)=
## check_version

Zoekt op GitHub of er een nieuwere versie is gepubliceerd, hoogstens eenmaal per dag. Installeert niets. Doet niets als het zoeken is uitgeschakeld bij Instellingen › Nieuwe versies.

```
docker compose exec app python manage.py check_version
```

Geen eigen opties. De toepassing start ze zelf elk uur. Normaal hoeft u ze niet te starten.

(demo)=
## demo

Alleen voor een demonstratiesite. Ze maakt verzonnen gegevens opnieuw aan, gedateerd ten opzichte van de dag waarop u ze start.

```{warning}
Deze opdracht wist de hele database en de verstuurde bestanden. Voer ze nooit uit op uw installatie.
```

```
docker compose exec app python manage.py demo
```

Geen eigen opties. Ze weigert te lopen als de instelling `DEMO` niet aan staat, of als de database een account bevat waarvan het adres niet op `@exemple.org` eindigt. Geen pagina van de toepassing vervangt ze.

*Automatische vertaling, verbeteringen welkom.*
