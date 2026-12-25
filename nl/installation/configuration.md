# Configuratie

Het bestand `.env`, naast `compose.yaml`, bevat de instellingen die nodig zijn om te starten. Pas wijzigingen toe met `docker compose up -d`. Alleen de variabelen die `compose.yaml` aan de toepassing doorgeeft, hebben effect. De andere instellingen (organisatie, tijdzone, e-mailserver, tweestapsverificatie, bewaren van gegevens, back-ups) doet u in de toepassing, menu Instellingen.

## Onmisbaar

| Variabele | Standaard | Doel |
| --- | --- | --- |
| `CLE_SECRETE` | geen (verplicht) | geheim van de toepassing, minstens 50 tekens |
| `BASE_MDP` | geen (verplicht) | wachtwoord van de database, minstens 16 tekens |
| `URL_PUBLIQUE` | `http://localhost:8000` | adres van de site, gebruikt in de e-mails en QR-codes; alleen het domein ervan wordt aanvaard |

Bewaar een kopie van `CLE_SECRETE` op een veilige plaats, apart van de back-ups: die bevatten ze niet, en ze is nuttig om [op een nieuwe server terug te zetten](sauvegardes.md#op-een-nieuwe-server). Ze versleutelt de geheimen van de tweestapsverificatie, het wachtwoord van de e-mailserver, de toegangsgegevens van de back-uplocaties en de wachtwoordzin van de back-ups die in de instellingen zijn opgeslagen. Als ze verloren of veranderd is, worden alle gebruikers afgemeld en moeten deze geheimen opnieuw worden ingevoerd.

## Back-ups

| Variabele | Standaard | Doel |
| --- | --- | --- |
| `DOSSIER_HOTE_SAUVEGARDES` | leeg (volume `sauvegardes`) | [map op de server](sauvegardes.md#map-op-de-server) voor de back-ups; pad dat begint met `/` of `./` |

## Eerste start

| Variabele | Standaard | Doel |
| --- | --- | --- |
| `JETON_INSTALLATION` | leeg | token dat de [installatieassistent](docker-compose.md) vraagt. Leeg: de toepassing berekent er een en toont het in `docker compose logs app` |

## Aanvaard domein

De toepassing antwoordt alleen op verzoeken naar het domein van `URL_PUBLIQUE`. Elke andere naam, ook `localhost` of het IP-adres van de server, krijgt een fout 400, behalve als `URL_PUBLIQUE` die aanduidt. Met de standaardwaarde opent u `http://localhost:8000` en niet `http://127.0.0.1:8000`.

## Netwerk en HTTPS

| Variabele | Standaard | Doel |
| --- | --- | --- |
| `ECOUTE` | `127.0.0.1:8000` | adres en poort waarop de toepassing op de server luistert |
| `COMPOSE_PROFILES` | leeg | `https`: start de meegeleverde HTTPS-proxy |
| `DOMAINE` | `localhost` | domeinnaam van de meegeleverde proxy, dezelfde als die van `URL_PUBLIQUE` |
| `PROXYS_DE_CONFIANCE` | 1 als `URL_PUBLIQUE` met https is, anders 0 | aantal proxy's vóór de toepassing |
| `HSTS` | uit | duur in seconden waarin de browser alleen HTTPS aanvaardt |
| `REDIRIGER_HTTPS` | uit | `1`: de toepassing stuurt HTTP door naar HTTPS (niet nodig met de meegeleverde proxy) |
| `CSP` | blokkerend | `signaler`: het inhoudsbeleid meldt alleen in de console van de browser. Alleen gebruiken als een scherm niet meer werkt, en dan als fout melden. `appliquer` heeft geen effect |

`HSTS` en `REDIRIGER_HTTPS` werken alleen als `URL_PUBLIQUE` met `https://` begint. Begin met `HSTS=3600`, want browsers die de header hebben ontvangen, bewaren hem tijdens de opgegeven duur. Met automatische HTTPS schrijft de generator `HSTS=31536000` (een jaar).

Laat `ECOUTE` op `127.0.0.1`. Met een ander adres is de poort van de toepassing van buitenaf bereikbaar en kan een bezoeker zijn IP-adres vervalsen. Beperk die poort dan met een firewall tot uw proxy of stel, zonder proxy, `PROXYS_DE_CONFIANCE=0` in.

## Variabelen uit 0.1

`SMTP_HOTE`, `SMTP_PORT`, `SMTP_UTILISATEUR`, `SMTP_MDP`, `SMTP_EXPEDITEUR` en `FUSEAU` worden één keer naar de database gekopieerd, bij de eerste start, en daarna genegeerd. De generator vraagt de e-mailserver en de tijdzone niet. Als uw `.env` deze variabelen al bevat, worden ze bij het [bijwerken](mise-a-jour.md) overgenomen. De e-mailserver stelt u in bij Instellingen › E-mailserver, de tijdzone bij Instellingen › Taal en kalender. `compose.yaml` geeft deze variabelen tijdens 0.2.0 nog door.

## Waarden invoeren

De generator zet de waarden tussen aanhalingstekens en plaatst een omgekeerde schuine streep vóór `\`, `"` en `$`. Voert u met de hand in, zet dan elke waarde met `$` of `#` tussen enkele aanhalingstekens.

*Automatische vertaling, verbeteringen welkom.*
