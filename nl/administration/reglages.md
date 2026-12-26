# Instellingen van de installatie

De pagina **Instellingen** toont een kaart per rubriek. ‘Overzicht’ staat vooraan. De andere kaarten zijn gegroepeerd: Toepassing, Modules, Personen en gegevens, Verzendingen, Onderhoud. Beheerders hebben bovendien vooraan de kaart ‘De configuratieassistent opnieuw starten’.

Klik op een kaart om haar pagina te openen. Het veld ‘Een instelling zoeken’ vindt een rubriek of een instelling op naam of op verwante woorden en leidt naar haar pagina.

Aan elke rubriek is een recht verbonden: u kunt iemand ‘Identiteit’ toevertrouwen zonder hem de rest te geven. ‘Taal en kalender’, ‘Personen en bevestigingen’, ‘E-mails’, ‘Persoonsgegevens’, ‘Beveiliging’, ‘Logboek en foutopsporing’ en ‘Nieuwe versies’ delen hetzelfde recht. Beheerders hebben daarnaast ‘Overzicht’, ‘[Configuratie-assistent](#configuratie-assistent)’, ‘E-mailserver’ en ‘Back-ups’.

| Rubriek | Inhoud |
|---|---|
| Identiteit | Naam, naam van de dienst, logo, tabbladpictogram, bovenkant van het menu, bovenkant van de aanmeldpagina (zo nodig anders), kleuren. |
| Taal en kalender | Taal van de toepassing, begindag van de week van nieuwe accounts, tijdzone, talen van de vieringen, AELF-zone en vergelijking van de kalender. |
| Personen en bevestigingen | Volgorde van de personen (naam of voornaam), ‘Schrijven aan’, acties die een bevestiging vragen. |
| Planning | Manier van toewijzen, meerdere taken per persoon, belastingregels, termijnen voor dringendheid en herinneringen, geldigheidsduur van de links van externen (standaard 90 dagen). |
| Repertoire | Behoud van de laatste partituur van een al gezongen lied, maximale grootte van een PDF (standaard 500 MB, hoogstens 1 000), formaat van het zangblad (standaard liggend A4 gevouwen als boekje, of staand A4 of A5), liedteksten op het zangblad (standaard aan), import van de referenties van de lezingen, waarschuwing van het team als een programma weer concept wordt, inhoud van het voorblad, [koptekst van de programma's](../utilisation/programmes.md#koptekst-van-de-pdf), [voorblad van de eigen bundels](../utilisation/repertoire.md#voorblad). |
| Orgels | Rechtstreekse reservering of na goedkeuring (apart ingesteld voor gebruikers en externen), overlappingen, tijd vóór en na een viering (standaard 20 en 0 minuten), termijn voor herinneringen aan onderhoud (30 dagen). |
| E-mails | Opmaak, voettekst, teksten en verzendingen van de e-mails. |
| Persoonsgegevens | Wettelijke pagina's, toestemming, bewaartermijnen. |
| Beveiliging | Verplichte tweestapsverificatie. |
| Logboek en foutopsporing | Niveau van het logboek, bewaartermijn per niveau, debugkopie van de e-mails. |
| Nieuwe versies | Zoeken naar nieuwe versies en aangekondigde versies. |

Alleen een beheerder kan de taal van de toepassing, de tijdzone, de verplichte tweestapsverificatie en de instellingen voor nieuwe versies wijzigen.

## Configuratie-assistent

De configuratie-assistent stelt de vragen een voor een en bereidt daarna de instellingen en een deel van de inhoud voor. Hij is voorbehouden aan beheerders. Open hem via de kaart ‘De configuratieassistent opnieuw starten’ bij Instellingen, of aan het einde van de [installatie](../installation/docker-compose.md). U kunt hem op elk moment opnieuw starten.

De vragen gaan over:

- de naam, het logo en de kleur;
- de locaties, de taken, de gebruikelijke vieringen en het aantal personen bij elke viering;
- de toewijzingen, de belastinggrenzen, de herinneringen, de externen en de minderjarigen;
- de voorbereiding van de liederen, de orgels en de liturgische kalender;
- de e-mailserver en de back-ups;
- de contactpersoon voor persoonsgegevens, de bewaartermijnen en de wettelijke vermeldingen.

‘Overslaan’ laat een vraag onbeantwoord. ‘Vorige’ keert terug naar de vorige vraag. ‘Beginnen’ start opnieuw zonder de vorige antwoorden.

Het laatste scherm somt de wijzigingen op. **Niets wordt opgeslagen vóór ‘Toepassen’**, behalve de e-mailserver en de back-ups: die twee schermen leiden naar hun instellingenpagina, waar meteen wordt opgeslagen.

De assistent verwijdert niets. Locaties en taken kunnen worden hernoemd of toegevoegd.

De gebruikelijke vieringen maken de ontbrekende soorten vieringen aan. De planning wordt alleen voorbereid als u daarom vraagt met ‘Ook de planning voorbereiden’: 4, 13, 26 of 52 weken, in concept. Bestaande vieringen worden niet verdubbeld.

De bewaartermijnen wissen niets zolang het wissen niet is bevestigd bij Instellingen › Persoonsgegevens.

## Identiteit

Het logo is een PNG-, JPEG- of WebP-afbeelding van hoogstens 1 MB, al zichtbaar op de aanmeldpagina. Het wordt bij de verstuurde bestanden bewaard en niet in de database; de [back-ups](../installation/sauvegardes.md) bevatten het.

Het tabbladpictogram, dat de browser naast de titel van de pagina toont, kunt u vervangen door een PNG-, JPEG- of WebP-afbeelding van hoogstens 1 MB, liefst vierkant. SVG- en .ico-bestanden worden geweigerd. ‘Terug naar het standaardpictogram’ verwijdert het. Het pictogram van de toepassing op het beginscherm van de telefoon verandert niet.

Het veld ‘Naam / dienst’ staat boven de naam van de organisatie (‘Dienst // Organisatie’) in het menu, de e-mails en de PDF's. Standaard is het leeg.

## Personen en bevestigingen

Als u een pagina verlaat met een niet opgeslagen wijziging, wordt overal in de toepassing om bevestiging gevraagd. Bij het sluiten van het tabblad en bij teruggaan verschijnt de vraag van de browser. ‘Annuleren’ in een formulier stopt zonder bevestiging.

Een actie waarvan de bevestiging is uitgevinkt, wordt bij de klik uitgevoerd. Sommige verwijderingen vragen altijd een bevestiging: een team leegmaken, meerdere data van een reeks, de vieringen van een soort, een partituur, een bundel of een regel van zijn inhoudstafel verwijderen.

## Taal en kalender

De tijdzone geldt voor de uren die worden getoond en per e-mail verstuurd. Na een wijziging worden de al ingevoerde vieringen verschoven getoond.

Iedereen kan in zijn profiel zijn begindag van de week wijzigen (maandag of zondag).

### Taal van de toepassing

De toepassing bestaat in het Frans, Italiaans, Spaans, Engels, Duits en Nederlands. De beheerder kiest de ‘Taal van de toepassing’ in de installatieassistent, en daarna bij Instellingen › Taal en kalender. Iedereen kan in [Mijn profiel](../utilisation/menu.md) een andere kiezen.

Pagina's die zonder aanmelding worden geopend, ook de privélinks, volgen de taal van de browser. Als de toepassing die niet kent, gebruiken ze de taal die de beheerder heeft ingesteld. Meldingen en e-mails vertrekken in de taal van de ontvanger.

Bij de installatie worden de momenten, functies, soorten vieringen, rechtenprofielen en de kalender in de gekozen taal aangemaakt. Als u later van taal verandert, worden ze niet hernoemd. Een al geïnstalleerde installatie behoudt haar namen.

De teksten van AELF blijven in het Frans. De vertalingen zijn automatisch, verbeteringen welkom.

### Talen van de vieringen

Met het vakje ‘vieringen in meerdere talen’ kunt u de talen van elke viering en elke soort viering kiezen. Is het uitgevinkt (het geval bij een nieuwe installatie), dan worden de talen niet gevraagd en niet getoond, en krijgt elke nieuwe viering de ‘Taal van de vieringen’ die eronder is gekozen. Al genoteerde talen blijven behouden. Als u het vakje aanvinkt, krijgen de soorten vieringen zonder taal deze taal. Het repertoire valt er niet onder. Na een update is het vakje aangevinkt.

### AELF

De **zone van de AELF-kalender** (standaard Frankrijk) dient voor de [lezingen](../utilisation/programmes.md#lezingen-van-aelf) en de [liturgische kalender](../utilisation/calendrier-liturgique.md#vergelijken-met-aelf). De dagelijkse vergelijking van de kalender met AELF staat standaard aan.

## Beveiliging

De tweestapsverificatie kan vrijwillig of verplicht zijn. Zie [Tweestapsverificatie](double-authentification.md).

## Nieuwe versies

De toepassing zoekt eenmaal per dag in de openbare lijst van versies op GitHub of er een nieuwe versie is gepubliceerd, zonder gegevens van de installatie te versturen. Vink ‘elke dag nagaan of er een nieuwe versie gepubliceerd is’ uit om dat te stoppen.

De keuze van de aangekondigde versies (Stabiel, Bèta of Alfa) verandert alleen welke versies en welke te kopiëren opdrachten het overzicht toont. Niets wordt vanzelf geïnstalleerd. Bèta en alfa dienen om te testen.

## Planning

### Manier van toewijzen

| Modus | Verloop |
|---|---|
| Ambtshalve | De toegewezen persoon geldt als aanwezig. |
| Te bevestigen | Hij antwoordt op de startpagina of de pagina van de viering. |
| Vrijwillige basis | Hij biedt zich aan en een verantwoordelijke kiest. |

Bij vrijwillige basis kan een verantwoordelijke ook iemand toewijzen die zich niet heeft aangeboden; die persoon moet dan bevestigen. Bij elk voorstel (pagina van de viering, of kaart ‘Voorstellen in afwachting’ op de startpagina) wijst **Aanvaarden** de persoon toe, bevestigd, en verwittigt hem. **Weigeren** trekt het voorstel in zonder hem te verwittigen. Na een wijziging van modus blijven de gedane voorstellen bestaan en kunnen ze aanvaard, geweigerd of ingetrokken worden, maar buiten de vrijwillige basis kan er geen meer worden toegevoegd.

Een andere modus kiezen verandert de bestaande toewijzingen niet. Na de overgang naar ‘Ambtshalve’ blijven de verwachte antwoorden verwacht en worden nieuwe toewijzingen meteen bevestigd.

### Dringendheid en herinneringen

Drie termijnen, in dagen vóór de viering, bepalen wat dringend is: in te vullen taken (7), concepten (14), verwachte antwoorden (3). De waarde 0 zet de signalering uit. De startpagina toont de dringende zaken in het rood. Als de optie is aangevinkt, wordt ook eenmaal per viering een melding gestuurd, aan de verantwoordelijken voor de taken en concepten en aan de persoon voor zijn antwoord. Ze wordt aangemaakt bij het eerste bezoek van de dag, door welke bezoeker ook.

## E-mails

Het recht ‘De algemene instellingen wijzigen’ is nodig. Alle e-mails (de zes over orgels en die over accounts: toegangslink, vergeten wachtwoord, verificatiecode, waarschuwing over tweestapsverificatie) gebruiken dezelfde HTML-opmaak, met een tekstversie. Als de opmaak mislukt, vertrekt de e-mail als gewone tekst en wordt het incident in de logs genoteerd, zonder link, code of adres.

De e-mails over accounts hebben geen wijzigbare tekst en vertrekken altijd. Hun knop opent de link, die er ook onder staat en in de tekstversie.

### Opmaak

De gemeenschappelijke instellingen zijn de accentkleur (leeg: die van de installatie), de achtergrond, de positie en grootte van het logo (of geen logo), de breedte, de stijl van de knop (vol of omlijnd, rond of niet) en een kleur per orgel-e-mail (standaard: aanvaard in het groen, gewijzigd in het oranje, geweigerd of geannuleerd in het rood). Die kleur is die van de streep naast de samenvatting; de bovenste streep behoudt de accentkleur. De tekst blijft leesbaar op de kleur en de toestand staat altijd voluit geschreven. ‘De oorspronkelijke opmaak herstellen’ wist na bevestiging deze instellingen en de voettekst, maar niet de teksten.

De voettekst (standaard leeg) bevat een korte tekst en tot vijf links (label, adres met https, http of mailto, eventueel een afbeelding). Alles wordt als tekst getoond, nooit als HTML.

De mediabibliotheek met afbeeldingen, bereikbaar via een link op deze pagina, aanvaardt PNG, JPEG en GIF van hoogstens 2 MB en 4 000 pixels, gecontroleerd op hun inhoud (nooit SVG), en zet ze om in PNG van hoogstens 600 pixels. Een afbeelding die in de voettekst wordt gebruikt, kan niet worden verwijderd. De afbeeldingen worden bij de e-mail gevoegd, nooit van een extern adres geladen, en zitten net als het logo in de back-ups.

### Voorbeeld en test

‘Voorbeeld’, beschikbaar voor elke e-mail en voor een account-e-mail, toont wat u aan het invoeren bent zonder het op te slaan, in een afgescheiden kader (geen scripts, afbeeldingen in `data:`, strikte beveiligingsheader). ‘Mij een test sturen’ verstuurt die invoer, met voorbeeldgegevens, alleen naar het adres van het aangemelde account (5 tests per 10 minuten). De knop ontbreekt als de installatie geen e-mails verstuurt.

### Acties

De e-mails van een module stelt u in in een ingeklapte groep per module (nu: Orgels).

- ‘Deze e-mail versturen’: uitgevinkt wordt er niets verstuurd en geen bijbehorend sjabloon, en het beheer wordt gevraagd zelf te verwittigen.
- ‘Een bevestiging vragen vóór het versturen’ (aanvaard, verkort, geweigerd): na ‘Aanvaarden’ of ‘Weigeren’ biedt een pagina, zonder het bericht te tonen en ook zonder JavaScript, ‘Beslissen en de e-mail versturen’, ‘Beslissen zonder te versturen’ (het beheer wordt gevraagd zelf te verwittigen) of ‘Annuleren’ (er wordt niets beslist).

Standaard wordt alles zonder bevestiging verstuurd.

### Vrije HTML

Het recht ‘De vrije HTML van de e-mails schrijven’, alleen aan beheerders gegeven, is nodig. Zonder dat recht wordt het veld niet getoond en is het niet wijzigbaar: de ingestuurde waarde wordt genegeerd en het herstellen van de opmaak behoudt de vrije HTML.

De HTML vervangt de visuele opmaak en de voettekst van alle e-mails. De markering `{contenu}` krijgt de tekst van de e-mail met zijn kaders en knop. Ze moet precies één keer voorkomen, in een tekst en niet in een attribuut.

De HTML wordt bij het opslaan gecontroleerd (`verifier_html`, standaardbibliotheek):

- hoogstens 20 000 tekens;
- toegelaten tags: tabellen, div, span, p, br, hr, a, b, strong, i, em, u, small, center, h1 tot h4, lijsten;
- toegelaten attributen: style, class, tabelopmaak, `href` met https, http of mailto;
- geweigerd: script, iframe, object, embed, form, style, link, meta, base, img (geen enkele afbeelding), `on…`-handlers, `javascript:` en `data:`, `url(` in een stijl, commentaar, een verkeerd gevormde tag.

De controle gebeurt opnieuw bij elke verzending. Als de HTML ongeldig is of het weergeven mislukt, vertrekt de e-mail met de visuele opmaak (mislukking in de logs genoteerd), en als die ook mislukt als gewone tekst. Het afgescheiden voorbeeld toont de vrije HTML met dezelfde beveiligingsheader. Elke wijziging wordt in het logboek geschreven.

## E-mailserver

Alleen voor beheerders. Zonder server vertrekt er geen enkele e-mail.

| Veld | Inhoud |
|---|---|
| Server | Naam van de SMTP-server. Leeg: er wordt niets verstuurd. |
| Poort | Standaard 587. 465 gebruikt SSL; op de andere poorten wordt TLS ingeschakeld als er een gebruikersnaam of een certificaat van een certificeringsinstantie is opgegeven. |
| Gebruikersnaam | Niet verplicht. |
| Wachtwoord | Versleuteld in de database, nooit opnieuw getoond. Leeg: het opgeslagen wachtwoord blijft. Als de server of de poort verandert, moet u het opnieuw invoeren of wissen. |
| Afzender | Een adres, of `Nom <adresse>`. Leeg: de gebruikersnaam, anders `webmaster@localhost`. |
| Certificaat van de certificeringsinstantie | Niet verplicht, in PEM-formaat. Zie hieronder. |

Vul **Certificaat van de certificeringsinstantie** alleen in als een interne instantie het certificaat van de server heeft uitgegeven. Plak het certificaat van die instantie, van `-----BEGIN CERTIFICATE-----` tot `-----END CERTIFICATE-----`, zonder privésleutel. Het komt bij de gebruikelijke instanties, alleen voor de e-mails. De verbinding is dan altijd versleuteld, ook zonder gebruikersnaam.

‘De verbinding testen’ controleert met wat u hebt ingevoerd de verbinding, de aanmelding en of de server de afzender en uw adres aanvaardt. Er vertrekt geen bericht. ‘Een test versturen’ stuurt een e-mail naar het adres van het aangemelde account. Deze twee knoppen slaan niets op en delen de testlimiet van ‘De verzendingen testen’. De drie acties vragen het wachtwoord van het account.

## Logboek en foutopsporing

Zie [Logboek](journal.md) voor de niveaus en de bewaring.

### Debugkopie

Voor deze instelling (Instellingen › Logboek en foutopsporing) is het recht ‘De debugkopie van de e-mails instellen’ nodig, dat alleen beheerders hebben. Het opgegeven adres krijgt een verborgen kopie van de orgel-e-mails, nooit van die over accounts (codes, toegangslinks, vergeten wachtwoord). Standaard is het leeg. Een balk in de instellingen meldt de kopie; elke wijziging van het adres en elke kopie worden in het logboek geschreven.

## Overzicht

Alleen voor beheerders; het is de eerste kaart van de instellingen. Het somt de waarschuwingen over beveiliging en configuratie op, van ernstig naar minder ernstig (fout, waarschuwing, informatie): debuggen, geheime sleutel en wachtwoord van de database, HTTPS, openbaar adres en proxy's, e-mails, tweestapsverificatie en aantal beheerders, back-ups en `pg_dump`, migraties, map en ruimte van de bestanden, automatisch wissen van gegevens. Alleen de gevonden problemen worden getoond, en elk heeft zijn [uitlegpagina](../verifications/index.md).

Het onderdeel ‘Versie van de toepassing’ toont de geïnstalleerde versie. Als er een recentere is, toont het de nieuwigheden en de opdrachten die u kopieert om [bij te werken](../installation/mise-a-jour.md). De toepassing werkt zichzelf nooit bij. Alfa- en bètaversies worden alleen voorgesteld aan een installatie die er al een gebruikt.

‘De verzendingen testen’ stuurt een test-e-mail naar de aangemelde beheerder en test de back-uplocaties (5 tests per 10 minuten). Alleen de pagina tonen neemt met geen enkele dienst contact op.

## Verbonden assistenten (MCP)

Pagina voorbehouden aan beheerders, onder Onderhoud. Ze activeert de [connector voor assistenten](assistants.md), die standaard uit staat.

## Back-ups

Alleen voor beheerders. U voegt er een of meer locaties toe (map op de server, Nextcloud, WebDAV), elk getest vóór het opslaan, en daarna de wachtwoordzin. De frequentie is gemeenschappelijk, het bewaren stelt u per locatie in. Zie [Back-ups en terugzetten](../installation/sauvegardes.md).

De zin wordt niet bewaard. Zonder die zin zijn de back-ups onleesbaar: noteer hem buiten de server en bewaar ook `.env`. Bij elke stap wordt het wachtwoord van het account opnieuw gevraagd. Als u de zin opnieuw genereert, worden alle oude back-ups gewist zodra een nieuwe gelukt is.

De pagina toont per locatie het laatste succes, de laatste mislukking en de lijst van back-ups, en de knop ‘Nu een back-up maken’. De back-up loopt op de achtergrond: ververs de pagina. Beheerders zien een balk zolang er niets is ingesteld, na een mislukking, of als het laatste succes ouder is dan de frequentie plus een dag. Bij een mislukking krijgen ze ook een melding en, als de installatie e-mails verstuurt, een e-mail. Het [terugzetten](../installation/sauvegardes.md) gebeurt op de opdrachtregel.

*Automatische vertaling, verbeteringen welkom.*
