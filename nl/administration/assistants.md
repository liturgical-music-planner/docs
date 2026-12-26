# Verbonden assistenten (MCP)

Via de connector kan een assistent met kunstmatige intelligentie, bijvoorbeeld Claude of ChatGPT, de toepassing raadplegen en, als u dat toelaat, wijzigen. Ze gebruikt het protocol MCP (*Model Context Protocol*), dat dient om een assistent op een toepassing aan te sluiten.

```{warning}
De connector stuurt gegevens naar een externe dienst en kan toelaten ze te wijzigen. Maak een [back-up](../installation/sauvegardes.md) voordat u schrijven toestaat.

- De assistent leest alles wat het account dat hem toestaat ziet, ook de namen. Wat hij leest, gaat naar zijn uitgever, volgens diens voorwaarden.
- Hij kan zich vergissen, of een opdracht volgen die in een tekst verborgen zit.
- Met schrijfrecht kan hij in enkele seconden veel elementen wijzigen of verwijderen.
```

De connector is ook in de stabiele versies beschikbaar. Hij staat standaard uit en is voorbehouden aan beheerders.

## Activeren

1. Open Instellingen › **Verbonden assistenten (MCP)**.
2. Vink het vakje aan dat de connector voor assistenten (MCP) activeert.
3. Schrijven stelt u apart in, met het vakje dat schrijven door assistenten toestaat. Laat het uit voor een assistent die alleen leest.
4. Sla op. De pagina toont het **Adres om aan de assistent te geven**: het adres van uw installatie gevolgd door `/mcp`.

## Claude of ChatGPT aansluiten

1. Voeg in de assistent een MCP-connector toe en plak het adres. Waar die instelling staat, hangt af van de assistent en van uw abonnement: zie zijn documentatie.
2. De assistent opent uw toepassing. Meld u aan met een beheerdersaccount.
3. De pagina **Een assistent toestaan** toont de naam van de toepassing die toegang vraagt en het terugkeeradres. Die naam geeft de toepassing zelf op; hij wordt niet gecontroleerd. Aanvaard alleen als u de aanvraag zelf net hebt gestart.
4. Als de assistent ook wil schrijven, verschijnt het vakje ‘Ook schrijven toestaan’. Het staat uit. Schrijven kan alleen als het ook in de instellingen is toegestaan.
5. Klik op ‘Toestaan’.

De toepassing gebruikt OAuth: u kopieert geen wachtwoord en geen token in de assistent.

Een online assistent moet uw installatie via internet kunnen bereiken. De toegang wordt geweigerd zolang het account de verplichte tweestapsverificatie nog moet activeren of het gebruik van zijn gegevens nog moet aanvaarden.

## Wat de assistent kan doen

Hij handelt in naam van het account dat hem heeft toegestaan, met diens rechten. Om een reeks vieringen aan te maken, moet hij een einddatum of een aantal vieringen opgeven.

| Domein | Lezen | Met schrijfrecht |
|---|---|---|
| Repertoire | Liederen zoeken en bekijken. | Een lied aanmaken, wijzigen, archiveren, verwijderen. |
| Bundels | De bundels en hun inhoudstafel bekijken, de pagina's van de PDF lezen. | Een bundel aanmaken, wijzigen, verwijderen; zijn inhoudstafel aanvullen en verbeteren. |
| Planning | De vieringen, taken en vrijwilligers bekijken; personen voorstellen; het voorbeeld van een toewijzing of verwijdering tonen. | Vieringen aanmaken, wijzigen, annuleren, publiceren, verwijderen; toewijzen; een vrijwilliger antwoorden. |
| Programma's | Een programma bekijken, liederen voorstellen, de voorgestelde partituren opsommen. | Een programma samenstellen en publiceren; een voorgestelde partituur beantwoorden. |
| Orgels | De orgels, reserveringen en aanvragen bekijken. | Reserveren, wijzigen, annuleren; een aanvraag beantwoorden. |

De betrokken personen worden verwittigd zoals wanneer u in de toepassing handelt. Het publiceren van vieringen kan niet ongedaan worden gemaakt. Na een antwoord van een assistent op een orgelaanvraag vertrekt er geen e-mail: verwittig een aanvrager zonder account zelf.

## Wat hij niet kan

- Een PDF-bestand versturen: partituren en bundels zet u in de toepassing.
- Accounts, rollen of instellingen beheren.
- Het repertoire exporteren of importeren.

## De inhoudstafel van een bundel invoeren

1. Maak in de toepassing de bundel aan of open hem, en zet er met ‘Wijzigen’ zijn PDF in.
2. Sta de assistent toe, met schrijfrecht.
3. Vraag hem de inhoudstafel van deze bundel aan te vullen. Hij leest de pagina's per hoogstens 4 en voegt de regels per hoogstens 30 toe.
4. Lees de inhoudstafel na. De tekst van een gescande pagina wordt automatisch herkend en kan fouten bevatten. De pagina's van de inhoudstafel zijn die van de PDF, niet de gedrukte nummers.

## Toegang intrekken

- **Mijn profiel › Toegestane assistenten**: ‘Toegang intrekken’. Elke beheerder ziet daar de zijne.
- Het wachtwoord wijzigen of klikken op ‘[Mijn toestellen vergeten](double-authentification.md)’ trekt alle assistenten van het account in. Het account uitschakelen of het de beheerdersstatus ontnemen ook.
- De connector uitzetten trekt ieders toestemmingen in.
- Na een [terugzetten](../installation/sauvegardes.md) moeten de assistenten opnieuw worden toegestaan.

Toestemmingen, intrekkingen en elke schrijfactie worden in het [logboek](journal.md) geschreven.

*Automatische vertaling, verbeteringen welkom.*
