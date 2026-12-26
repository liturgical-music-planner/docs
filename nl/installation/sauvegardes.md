# Back-ups en terugzetten

Een back-up bevat de database (zonder de aanmeldsessies) en de verstuurde bestanden, versleuteld met een wachtwoordzin. Het bestand `.env` zit er niet in; bewaar het apart.

```{warning}
De toepassing bewaart de wachtwoordzin niet. Zonder die zin zijn de back-ups onleesbaar. Noteer hem buiten de server.
```

## Instellen

Bij Instellingen › Back-ups (beheerders), knop ‘De back-ups configureren’ en dan ‘Een locatie toevoegen’:

1. Kies de locatie.
2. Vul de velden in. De toepassing schrijft en wist dan een testbestand; als de test mislukt, wordt niets opgeslagen.
3. De toepassing genereert de wachtwoordzin en toont hem maar één keer: kopieer hem, noteer hem buiten de server en vink het vakje aan. De eerste back-up volgt. Deze zin is uniek: hij geldt voor al uw back-ups, ook voor locaties die u later toevoegt.

| Locatie | Op te geven |
| --- | --- |
| Map op de server | alleen de bewaartermijn |
| Nextcloud | het adres van uw Nextcloud; meld u daarna op die pagina aan, kom terug en klik op ‘Ik heb toestemming gegeven, controleren’ |
| WebDAV | het adres van de map (die moet bestaan), de gebruikersnaam en het wachtwoord |
| kDrive (Infomaniak) | het nummer van de kDrive, de map, uw e-mailadres en een app-wachtwoord |
| pCloud | de regio van het account, de map, uw e-mailadres en uw wachtwoord |
| S3-compatibele opslag | het adres van de dienst, de regio, de naam van de ruimte (die moet bestaan), de map, de toegangssleutel en de geheime sleutel |
| Dropbox | de sleutel van [uw eigen Dropbox-app](#dropbox), de map en daarna de code die Dropbox toont |
| Google Drive | de client-ID en de geheime code van [uw eigen Google-app](#google-drive), de map; meld u dan op de pagina van Google aan: u komt vanzelf terug |

U kunt er van elke soort een toevoegen: elke back-up wordt naar allemaal gestuurd. De frequentie is gemeenschappelijk, de bewaartermijn (0: alles bewaren) stelt u per locatie in. Een mislukking op de ene houdt de andere niet tegen.

Met Nextcloud, Dropbox en Google Drive voert u geen wachtwoord van die diensten in de toepassing in.

## Map van de back-ups

Voor Nextcloud, kDrive, pCloud, S3, Dropbox en Google Drive wordt de map `lmp-backup` voorgesteld. U kunt een andere kiezen, met submappen (`musique/sauvegardes`); ze wordt aangemaakt als ze niet bestaat. Een al ingestelde locatie behoudt haar map.

Geef elke installatie een andere map: twee installaties in dezelfde map wissen elkaars back-ups. Als de gekozen map al back-ups bevat of door een andere installatie wordt gebruikt, vraagt de toepassing u een vakje aan te vinken vóór het opslaan. Vink het na een herinstallatie aan als de map inderdaad van u is.

Om zich bekend te maken laat elke installatie in haar online map een klein bestand `lmp-instance-….txt` achter. Bewaar het. Een locatie die vóór deze versie is ingesteld, krijgt het wanneer u ze opnieuw opslaat.

Tijdens een back-up kan een al ingestelde locatie niet worden gewijzigd of verwijderd: wacht tot de back-up klaar is.

## kDrive (Infomaniak)

Een betalend kDrive-abonnement kan nodig zijn (niet bevestigd).

1. Maak in uw Infomaniak-account een app-wachtwoord aan (beveiligingsrubriek van het account).
2. Open kDrive in de browser en noteer het nummer na `/drive/` in de adresbalk.
3. Voeg bij Instellingen › Back-ups ‘kDrive (Infomaniak)’ toe: nummer, map, e-mail, app-wachtwoord.

## pCloud

Een betalend pCloud-abonnement kan nodig zijn (niet bevestigd).

1. Voeg bij Instellingen › Back-ups ‘pCloud’ toe.
2. Kies de regio van uw account (Europa of Verenigde Staten), dan de map, uw e-mailadres en uw pCloud-wachtwoord.

## S3-compatibele opslag

Voor OVHcloud, Scaleway en de andere S3-compatibele aanbieders.

1. Maak bij de aanbieder een private ruimte (‘bucket’) aan, alleen voor de back-ups. Schakel geen bewaren van versies en geen vergrendeling van bestanden in: de oude back-ups zouden dan niet echt worden gewist.
2. Maak een toegangssleutel met geheime sleutel aan, met het recht om in die ruimte te tonen, lezen, schrijven en wissen. Noteer de geheime sleutel: vaak wordt hij maar één keer getoond.
3. Noteer het adres van de dienst (‘endpoint’) zonder de naam van de ruimte, en de regio. Bijvoorbeeld `https://s3.gra.io.cloud.ovh.net` en `gra`, of `https://s3.fr-par.scw.cloud` en `fr-par`.
4. Voeg bij Instellingen › Back-ups ‘S3-compatibele opslag’ toe en vul de velden in.

Als de test mislukt, zegt het bericht wat u moet verbeteren. De geheime sleutel wordt versleuteld opgeslagen en nooit meer getoond.

## Dropbox

Elke instelling maakt haar eigen Dropbox-app aan: dat is gratis, en de app heeft alleen toegang tot een eigen map, niet tot de rest van uw Dropbox. De schermen van Dropbox zijn in het Engels en de teksten kunnen veranderen.

### De Dropbox-app aanmaken

1. Meld u aan bij het Dropbox-account dat de back-ups zal ontvangen, open [dropbox.com/developers/apps](https://www.dropbox.com/developers/apps) en klik op ‘Create app’.
2. Kies ‘Scoped access’, dan ‘App folder’ (en niet ‘Full Dropbox’).
3. Geef de app een naam. Die moet uniek zijn bij Dropbox; het wordt ook de naam van de map in ‘Applications’ (‘Apps’). Bevestig met ‘Create app’.
4. Vink op het tabblad ‘Permissions’ `files.metadata.read`, `files.content.read` en `files.content.write` aan en klik op ‘Submit’. Doe dit vóór u de app verbindt: een later aangevinkte toestemming verplicht u opnieuw te verbinden.
5. Controleer op het tabblad ‘Settings’ dat ‘Allow public clients (Implicit Grant & PKCE)’ op ‘Allow’ staat.
6. Kopieer op hetzelfde tabblad de ‘App key’. Gebruik niet de ‘App secret’. Laat ‘Redirect URIs’ leeg en de app in de modus ‘Development’.

### Verbinden

1. Voeg bij Instellingen › Back-ups ‘Dropbox’ toe: plak de app-sleutel, kies de map, voer uw wachtwoord van de toepassing in en klik op ‘Doorgaan’.
2. Klik op ‘Dropbox openen’, meld u aan bij hetzelfde account en geef de app toestemming.
3. Kopieer de code die Dropbox toont, ga terug naar de instellingenpagina, plak hem en klik op ‘De code bevestigen’.

De back-ups komen in `Applications/naam van uw app/lmp-backup`. Controleer de vrije ruimte van uw Dropbox-account.

Gewiste bestanden blijven een tijd bij de verwijderde bestanden van Dropbox staan, afhankelijk van uw abonnement.

Als de toegang later wordt geweigerd, wijzigt u de locatie en vinkt u ‘Opnieuw bij Dropbox aanmelden’ aan. Als u de locatie verwijdert, wordt ook de toegang ingetrokken; de Dropbox-app en de back-ups blijven, wis ze zelf op dropbox.com als u ze niet meer wilt.

## Google Drive

Elke instelling maakt haar eigen Google-app aan: dat is gratis, en de app ziet alleen de bestanden die ze zelf heeft aangemaakt, niet de rest van uw Google Drive. Reken op een kwartier, eenmalig. De teksten hieronder zijn die van de Engelse console; ze kunnen veranderen.

Google eist dat het adres van uw installatie (`URL_PUBLIQUE`) met https en een echte domeinnaam is: een IP-adres of interne naam wordt geweigerd.

### De Google-app aanmaken

1. Kies bij Instellingen › Back-ups ‘Google Drive’ en houd de pagina open: ze toont het retouradres dat u in stap 6 kopieert. Het lijkt op `https://musique.exemple.org/settings/backups/google/return/`.
2. Open [console.cloud.google.com](https://console.cloud.google.com/) en maak een project aan (‘New project’), alleen voor deze installatie.
3. Open ‘APIs & Services’ › ‘Library’, zoek ‘Google Drive API’ en klik op ‘Enable’.
4. Open ‘Google Auth Platform’ (of ‘OAuth consent screen’) en klik op ‘Get started’: een naam voor de app, uw e-mailadres, dan ‘External’. Met een Google Workspace-account van uw instelling kan ook ‘Internal’. Als Google ‘Personal’ voorstelt, is die keuze definitief en werkt ze alleen met het Google-account dat het project aanmaakt. In die twee gevallen is stap 5 niet nodig.
5. Klik bij ‘Audience’ op ‘Publish app’ om naar ‘In production’ te gaan. In de modus ‘Testing’ verloopt de verbinding na 7 dagen en stoppen de back-ups.
6. Klik bij ‘Clients’ op ‘Create client’, type ‘Web application’. Voeg onder ‘Authorized redirect URIs’ het retouradres toe, exact gekopieerd. Bevestig.
7. Kopieer de client-ID (‘Client ID’) en de geheime code (‘Client secret’). Google toont de geheime code misschien maar één keer.

De app vraagt alleen de toestemming `drive.file`, die Google als niet gevoelig beschouwt.

### Verbinden

1. Plak op de pagina die open is gebleven de client-ID en de geheime code, kies de map, voer uw wachtwoord van de toepassing in en klik op ‘Doorgaan’.
2. Klik op ‘Aanmelden met Google’, kies het account dat de back-ups zal ontvangen en aanvaard de toegang. Google kan waarschuwen dat de app niet geverifieerd is: het is uw eigen app, u kunt doorgaan.
3. U komt vanzelf terug in de toepassing, die de test doet en opslaat.

| Bericht van Google | Wat te doen |
| --- | --- |
| `redirect_uri_mismatch` | het retouradres van stap 6 verschilt: kopieer het opnieuw en wacht enkele minuten |
| `access_denied` | de app is in ‘Testing’ gebleven: doe stap 5 opnieuw |
| `org_internal` | de app is ‘Internal’ en dit account is niet van uw instelling: neem een ander account of kies ‘External’ |

Controleer de vrije ruimte van het Google-account: die wordt gedeeld met Gmail en Google Foto's.

Als de toegang later wordt geweigerd, wijzigt u de locatie en vinkt u ‘Opnieuw bij Google aanmelden’ aan. Google trekt de toegang ook in als die zes maanden niet is gebruikt: houd de frequentie korter.

Als u de locatie verwijdert, wordt de toegang van het hele Google-project tot dit account ingetrokken. Een andere installatie met hetzelfde project en account zou dus ook geen toegang meer hebben: maak een project per installatie. De back-ups blijven in Google Drive, wis ze zelf als u ze niet meer wilt.

Bewaar het Google-project: een andere Google-app zou de al gemaakte back-ups niet zien. U kunt ze wel altijd van drive.google.com downloaden en als bestand terugzetten.

## Van wachtwoordzin veranderen

Bij Instellingen › Back-ups toont ‘De wachtwoordzin opnieuw genereren’ een nieuwe zin, die u net als de eerste noteert. Hij vervangt de oude voor alle locaties.

Na een nieuwe zin worden de oude back-ups van elke locatie gewist zodra ze een nieuwe heeft ontvangen.

## Map op de server

Standaard gaan de back-ups naar het Docker-volume `sauvegardes`. Wilt u een map op de server kiezen, alleen voor dit doel, voeg dan aan `.env` toe (de [generator](docker-compose.md) biedt het ook aan):

```
DOSSIER_HOTE_SAUVEGARDES=/srv/lmp-sauvegardes
```

Geef de toepassing daarna het recht om er te schrijven (anders mislukt de test) en start opnieuw:

```
docker compose run --rm --no-deps -u root app chown app /sauvegardes
docker compose up -d
```

Op een bestaande installatie blijven de al gemaakte back-ups in het volume: kopieer ze eerst met `docker compose cp app:/sauvegardes ./copie`.

Deze map beschermt niet tegen een defect van de server. Kopieer de inhoud ergens anders of voeg een locatie op een andere server toe.

## Wanneer ze vertrekken

De toepassing controleert elk uur of er een back-up moet gebeuren, ook zonder bezoek, volgens de ingestelde frequentie. U hoeft niets op de server te plannen.

Na een mislukking wordt de locatie na 6 uur opnieuw geprobeerd; de beheerders worden hoogstens eenmaal per dag verwittigd, in de toepassing en, als e-mail is ingesteld, per e-mail.

Voor een onmiddellijke back-up: ‘Nu een back-up maken’, of `docker compose exec -T app python manage.py backup`.

## Terugzetten

```{warning}
Zet alleen uw eigen back-ups terug: hun inhoud vervangt de hele database, met inbegrip van de beheerdersaccounts.
```

Terugzetten vervangt de hele database en alle bestanden. Het vraagt u `RESTAURER` te typen en daarna de wachtwoordzin: voer het uit in een terminal, zonder de optie `-T`. Zorg voor genoeg vrije ruimte op de server: de back-up wordt daar uitgepakt terwijl de oude bestanden nog bewaard worden.

1. Stop de toepassing en laat de database draaien: `docker compose stop app`
2. Toon de back-ups: `docker compose run --rm app python manage.py restore`. Elke regel zegt waar de back-up staat, bijvoorbeeld `lmp-AAAAMMJJ-HHMMSS.sauvegarde  (local, webdav)`.
3. Zet terug: `docker compose run --rm app python manage.py restore lmp-AAAAMMJJ-HHMMSS.sauvegarde`. Wilt u kiezen waar ze vandaan komt, voeg dan `--destination local`, `nextcloud`, `webdav`, `kdrive`, `pcloud`, `s3`, `dropbox` of `google` toe.
4. Start opnieuw: `docker compose up -d`
5. [Hervat de verzendingen](#verzendingen-hervatten) van back-ups.

Wordt het terugzetten onderbroken, laat `app` dan gestopt en voer de getoonde opdracht opnieuw uit. De vorige bestanden worden bewaard in een map `.restauration-anciens-…`. De back-up die uit een locatie is genomen, wordt versleuteld bewaard in `.restauration-archive`. Beide worden na het succes gewist. Tot dan wordt geen back-up gemaakt.

### Verzendingen hervatten

Na het terugzetten, ook na een onderbroken terugzetten, zijn de verzendingen onderbroken: er wordt geen back-up gemaakt of gewist, en de wachtwoordzin kan niet worden gewijzigd. De back-ups tonen en terugzetten blijft mogelijk. Een balk herinnert de beheerders eraan.

De locaties en de wachtwoordzin zijn weer die van de datum van de back-up. Controleer op de echte installatie de locaties bij Instellingen › Back-ups, klik dan op ‘Verzendingen hervatten’ en voer uw aanmeldwachtwoord in. Op een testkopie [verwijdert u ze](#op-een-testkopie).

## Vanuit de browser, op een nieuwe installatie

Zolang er geen account is, biedt de [installatieassistent](docker-compose.md) ‘Een back-up herstellen’ aan. Hij vraagt het installatietoken, het bestand `lmp-….sauvegarde` en de wachtwoordzin.

- Neem eerst de `CLE_SECRETE` uit de oude `.env` over. Zonder die sleutel gaan de wachtwoorden van de diensten en de tweestapsverificatie via de app verloren.
- Het bestand is hoogstens 2 GB. De server moet minstens vier keer die grootte aan vrije ruimte hebben. Gebruik daarboven de [opdracht](#op-een-nieuwe-server).
- De map van de verstuurde bestanden moet leeg zijn.

Meld u daarna aan met een account uit de back-up en [hervat de verzendingen](#verzendingen-hervatten).

## Op een nieuwe server

1. Installeer Docker en haal `compose.yaml` op.
2. Zet de oude `.env` terug. Hebt u die niet, maak er dan een met de generator; u moet dan Nextcloud, Dropbox en Google Drive (met zijn geheime code) opnieuw verbinden, of het wachtwoord of de geheime sleutel van de andere online opslag opnieuw invoeren, [de verzendingen hervatten](#verzendingen-hervatten), in de instellingen een nieuwe zin genereren en de tweede factoren opnieuw instellen.
3. Zet de back-up (van Nextcloud of uw kopie) in een map die iedereen kan lezen, bijvoorbeeld `./recup` (`chmod -R a+rX recup`).
4. Voer uit:

```
docker compose pull
docker compose up -d base
docker compose run --rm -v "$PWD/recup:/recup:ro" app python manage.py restore /recup/lmp-AAAAMMJJ-HHMMSS.sauvegarde
docker compose up -d
```

[Hervat](#verzendingen-hervatten) daarna de verzendingen.

## Op een testkopie

Een teruggezette kopie neemt de locaties van de echte installatie over. Omdat de [verzendingen onderbroken zijn](#verzendingen-hervatten), kan ze er geen back-up schrijven of wissen. Klik niet op ‘Verzendingen hervatten’: open Instellingen › Back-ups en verwijder elke locatie.

Nextcloud, Dropbox of Google Drive verwijderen of opnieuw verbinden trekt de toegang van de echte installatie niet in, ook niet na ‘Verzendingen hervatten’. Op de teruggezette echte installatie wordt de oude toegang dus ook niet ingetrokken: de toepassing zegt hoe u die zelf verwijdert.

```{warning}
Het opslaan van een wijziging aan een locatie schrijft er kleine bestanden, ook als de verzendingen onderbroken zijn. Verwijder op een kopie de locatie liever dan ze te wijzigen.
```

Geef de kopie ook een eigen back-upmap (`DOSSIER_HOTE_SAUVEGARDES`) als ze op dezelfde server staat.

## Na het terugzetten

Het automatisch wissen van gegevens loopt opnieuw. Voer de handmatige anonimiseringen en wisacties van na de datum van de back-up opnieuw uit. Alle gebruikers moeten opnieuw aanmelden. De [assistenten](../administration/assistants.md) verliezen hun toegang: elke beheerder moet de zijne opnieuw toestaan.
