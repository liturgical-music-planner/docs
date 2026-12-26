# Nieuw

De wijzigingen van elke versie staan op de
[pagina met versies](https://github.com/liturgical-music-planner/lmp/releases).

## 0.2.0

- Installatieassistent in de browser.
- E-mailserver en tijdzone worden in de toepassing ingesteld.
- Alleen het domein van `URL_PUBLIQUE` wordt aanvaard.
- Back-ups naar meerdere locaties, verbinding met Nextcloud zonder een wachtwoord in te voeren, start zonder bezoek, map op de server naar keuze.
- De gegevens van een aanvaarde orgelaanvraag worden bewaard zolang hetzelfde e-mailadres reserveert.
- De melding ‘HSTS uit’ verdwijnt; ‘automatisch wissen niet geactiveerd’ wordt een waarschuwing.
- De talen van de vieringen worden een optie.
- Een moment kan de partituur van een ander moment overnemen, bijvoorbeeld de acclamatie die van de psalm.
- Een programma dat buiten de toepassing is gemaakt, kan als PDF worden verstuurd.
- Lezingen van AELF op de pagina van de viering.
- Liturgische kalender: import met voorbeeld en vergelijking met AELF.
- Controle op nieuwe versies, uitschakelbaar, met de opdrachten om bij te werken.
- Automatisch wissen uitgebreid tot de reserveringen die door het beheer zijn ingevoerd, en knop ‘Deze aanvrager wissen’.
- Toepassing in het Frans, Italiaans, Spaans, Engels, Duits en Nederlands (automatische vertalingen, verbeteringen welkom).

### 0.2.0-alpha.13

- [Liederen zoeken op hun tekst](utilisation/repertoire.md), en zoeken tijdens het typen om twee fiches [samen te voegen](utilisation/repertoire.md#liederen).
- [Export van het repertoire](utilisation/repertoire.md#exporteren): ‘Alles exporteren’ en ingeklapte filters.
- [Taken toewijzen](utilisation/attribution.md): filters, rechtstreeks kiezen in het rooster, belasting in balken, weergave ‘Per persoon’ per tijdslot, die ‘Aan meerdere vieringen toewijzen’ vervangt.
- Toewijzings[gewoonten](utilisation/attribution.md#gewoonten).
- [Programma's voorbereiden](utilisation/preparer-programmes.md): weergaven Samenstellen, Lijst en Overzicht, kiezen in een agenda.
- Momenten van het standaardprogramma en [taken](utilisation/offices.md#taken-volgens-de-dag) ingesteld volgens de dag.
- [Herhaling](utilisation/offices.md#3-de-vieringen-aanmaken) van een viering herzien.
- [Programma's als pdf](utilisation/programmes.md#programmas-van-een-periode): filters en ‘Mijn programma's’.
- [Fiche van een bundel](utilisation/repertoire.md#fiche-van-een-bundel), omslagen, [bijlagen](utilisation/repertoire.md#bijlagen) en [acties op meerdere elementen](utilisation/repertoire.md#actie-op-meerdere-elementen).
- [Verbonden locaties](utilisation/offices.md#verbonden-locaties) en [tijdlijn van de orgels](utilisation/orgues.md#tijdlijn-per-orgel).
- [Contactenlijst](utilisation/annuaire.md): elke regel opent een fiche.
- [Externen](utilisation/exterieurs.md#een-fiche-verwijderen): één enkele knop ‘Verwijderen’.
- [Instellingen](administration/reglages.md) gegroepeerd.
- [Een viering aanmaken](utilisation/offices.md#3-de-vieringen-aanmaken): leeg uur, en een reeks van een jaar als ‘Tot en met’ leeg is.
- Standaardprogramma: [geen Gloria op 2 november, en een vakje voor het paasoctaaf](utilisation/repertoire.md#dagen-van-een-moment).
- [Taken toewijzen](utilisation/attribution.md): weergave ‘Per persoon’ per tijdslot, belasting alleen in balken, pagina uit het menu gehaald.
- [Programma's voorbereiden](utilisation/preparer-programmes.md): kopiëren naar de vergelijkbare vieringen van die dag, partituur in een venster, overzicht van een week met groepering, overgenomen partituur telt als ingevoerd.
- [Publicatie van de planning](utilisation/offices.md#4-publiceren): vakje om ook de voltooide programma's te publiceren.
- [Standaardpartituur](utilisation/repertoire.md#standaardpartituur), veld ‘Misordinarium’, bijlagen uit de lijst gehaald, omslagen en gearchiveerde liederen (optioneel) in de export.
- [Orgels](utilisation/orgues.md#overlappingen): waarschuwing als een bezette locatie al een gereserveerd orgel heeft.
- [Externen](utilisation/exterieurs.md#een-fiche-verwijderen): knop ‘Vrijgeven’ vóór het verwijderen.
- [‘Mijn toestellen vergeten’](administration/double-authentification.md) trekt ook de verbonden assistenten in.
- Kaart ‘De configuratieassistent opnieuw starten’ in de instellingen.
- [Verbonden assistenten (MCP)](administration/assistants.md): ook in de stabiele versie beschikbaar, standaard uit, voorbehouden aan beheerders.

### 0.2.0-alpha.12

- Scherm om [taken toe te wijzen](utilisation/attribution.md), als rooster of per persoon, met waarschuwingen en gegroepeerd versturen van berichten.
- Pagina [‘Programma's voorbereiden’](utilisation/preparer-programmes.md): drie weergaven, volledige mis, vergadernotities, gegroepeerd publiceren.
- Nieuwe installaties: de toepassing heeft geen [beheerdersrechten op de database](installation/docker-compose.md#accounts-van-de-database) meer.
- Pagina [‘Vóór u installeert’](installation/avant-d-installer.md).
- Drempels [‘Onlangs gezongen’ en ‘Goed gekend’](utilisation/preparer-programmes.md#een-programma-samenstellen) instelbaar bij Instellingen › Repertoire (standaard 8 weken en 5 keer).
- [Wijziging van e-mailadres](administration/double-authentification.md#van-e-mailadres-veranderen): een bericht gaat naar het oude adres, behalve als een beheerder het adres van iemand anders wijzigt.
- [Lezingen](utilisation/programmes.md#lezingen-van-aelf): bij de eerste vespers staat bovenaan ‘Eerste vespers:’ gevolgd door de naam van de volgende dag.
- Snellere pagina's.

### 0.2.0-alpha.11

- Veld [‘Mis’](utilisation/repertoire.md#misordinarium) bij de liederen.
- [Liedteksten](utilisation/repertoire.md#liedteksten) vet en cursief; uitlezen uit de partituren verbeterd.
- [Zangblad](utilisation/programmes.md#zangblad) met de liedteksten, instelling standaard aan.
- Lijst van liederen gegroepeerd; categorie, sorteren en groeperen van bundels.
- [Eigen bundels](utilisation/repertoire.md#eigen-bundels), als eenvoudige PDF of om als boekje te drukken.
- [Koptekst van de programma's](utilisation/programmes.md#koptekst-van-de-pdf) wijzigbaar, en [programma's van een periode](utilisation/programmes.md#programmas-van-een-periode) in één PDF.
- [Instellingen](administration/reglages.md) in kaarten, met zoekfunctie.
- [Installatie](installation/docker-compose.md) met één vraag per scherm, met terugzetten van een back-up.
- [Configuratie-assistent](administration/reglages.md#configuratie-assistent).

### 0.2.0-alpha.10

- [Export van het repertoire](utilisation/repertoire.md) met filters; import met voorbeeld, geschiedenis en verwijderen van een import.
- Maandplanning: meerdere vieringen selecteren om [toe te wijzen of te verwijderen](utilisation/affecter.md), en toewijzen aan een hele reeks.
- E-mailserver: certificaat van een interne instantie, en ‘De verbinding testen’.
- [MCP-connector voor assistenten](administration/assistants.md), voorbehouden aan beheerders.

Lees vóór het bijwerken [Van 0.1 naar 0.2.0](installation/mise-a-jour.md).

*Automatische vertaling, verbeteringen welkom.*
