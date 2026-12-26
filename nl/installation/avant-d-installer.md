# Vóór u installeert

Liturgical Music Planner, of LMP, is een vrije webtoepassing om de liturgische muziek te plannen: vieringen, repertoire en partituren, orgels, contactenlijst. Ze wordt op een server geïnstalleerd. Deze pagina helpt u beslissen of u dat kunt doen.

## Eerst uitproberen

De demo staat op dit adres: <https://demo.liturgicalmusicplanner.org>. U hoeft niets te installeren.

- De aanmeldpagina toont verzonnen accounts.
- De demo is om te bekijken. Er kan niets in worden gewijzigd.
- De gegevens worden elke nacht om 3 uur (tijd van Parijs) teruggezet.

## Wie kan installeren

Meestal moet u voor de installatie opdrachten op een server typen. Hebt u dat nooit gedaan, vraag dan hulp: een vrijwilliger die servers beheert, een informaticus of de informaticadienst van het bisdom.

Wie de toepassing gebruikt, hoeft niet dezelfde te zijn als wie ze installeert.

Wie installeert, moet:

- op afstand op de server kunnen aanmelden en opdrachten uitvoeren;
- de domeinnaam en de netwerkpoorten kunnen instellen;
- de twee bestanden die de [generator](https://setup.liturgicalmusicplanner.org/) maakt, op de server kunnen zetten.

Bij sommige [hostingbedrijven](hebergeurs.md) kunt u zonder opdrachtregel installeren. Die werkwijzen zijn niet met LMP getest.

## Wat u nodig hebt

- Een server, dat wil zeggen een computer die altijd aanstaat.
- Een domeinnaam, dat wil zeggen het adres van de site, voor toegang via internet.
- Een account om e-mails te versturen. Niet verplicht, maar aanbevolen.
- Een online opslag voor de back-ups, buiten de server. Niet verplicht.

De technische details staan bij de [vereisten](prerequis.md).

### Geheugen en schijf

De toepassing en haar database gebruiken in rust ongeveer 200 MB geheugen. Het verbruik bij zware belasting is niet gemeten. Voorzie 2 GB geheugen.

De Docker-images, dat wil zeggen de bestanden van de software, nemen ongeveer 1 GB schijfruimte in. Daar komen de partituren bij. Voorzie 20 GB schijfruimte.

## Kosten en tijd

De software is gratis, onder de licentie AGPL-3.0. De prijzen hieronder zijn op 25 december 2026 genoteerd. Controleer ze voordat u bestelt.

| Uitgave | Richtprijs |
| --- | --- |
| Kleine server | ongeveer 5 tot 12 € per maand, volgens de leverancier, de looptijd en de btw |
| Domeinnaam met `.fr` | ongeveer 10 € per jaar |

Bij sommige leveranciers is ook het versturen van e-mails betalend.

Hoe lang een installatie duurt en hoeveel tijd het onderhoud per maand vraagt, is nog niet gemeten.

## Na de installatie

Iemand moet blijvend voor de toepassing zorgen.

- De [back-ups](sauvegardes.md) instellen. Ze zijn versleuteld met een wachtwoordzin. Zonder die zin zijn ze onleesbaar.
- De wachtwoordzin en het instellingenbestand `.env` buiten de server bewaren.
- [Bijwerken](mise-a-jour.md), na een back-up.
- Bij een storing [terugzetten](sauvegardes.md#terugzetten).
- De toegang tot de server alleen aan vertrouwde personen geven. Die toegang geeft alle rechten op de toepassing.

## Persoonsgegevens

De toepassing bewaart namen en adressen. De AVG, de Europese verordening over persoonsgegevens, is van toepassing. Dit onderdeel is geen juridisch advies.

Voordat u de toepassing voor de mensen openstelt:

1. Ga met het bisdom na wie verwerkingsverantwoordelijke is. Vraag of er een functionaris voor gegevensbescherming (DPO) is. Die is vooral verplicht voor overheidsinstellingen en grootschalige verwerkingen.
2. Schrijf het bestand in het [register van verwerkingsactiviteiten](https://www.cnil.fr/fr/RGPD-le-registre-des-activites-de-traitement) in (CNIL, Franse toezichthouder).
3. Informeer de personen. De CNIL geeft [voorbeelden van informatievermeldingen](https://www.cnil.fr/fr/passer-laction/rgpd-exemples-de-mentions-dinformation).
4. Kies de rechtsgrond, dat wil zeggen de reden die het bewaren van deze gegevens toelaat.
5. Behandel gegevens die de godsdienst kunnen onthullen als gevoelig.
6. Controleer dat u met het hostingbedrijf een verwerkersovereenkomst hebt (artikel 28 van de AVG). Die staat vaak in de voorwaarden.
7. Vraag voor minderjarigen de toestemming van de ouders en voer zo weinig mogelijk in. Zie de [aanbeveling van de CNIL over de ouderlijke toestemming](https://www.cnil.fr/fr/recommandation-4-rechercher-le-consentement-dun-parent-pour-les-mineurs-de-moins-de-15-ans).

In de toepassing kunt u de pagina's ‘Wettelijke vermeldingen’, ‘Persoonsgegevens’ en ‘Cookies’ opstellen (zie [Informatie en toestemming](../administration/information-et-accord.md)). U kunt er ook de bewaartermijnen instellen en een account anonimiseren. Het automatisch wissen moet in de instellingen worden geactiveerd.

## Als u niet zelf kunt installeren

Probeer de demo om te zien of de toepassing u past. Zoek daarna een persoon of een dienst die ze voor u wil hosten.

*Automatische vertaling, verbeteringen welkom.*
