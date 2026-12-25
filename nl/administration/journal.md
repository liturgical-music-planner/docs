# Logboek

De pagina **Logboek** is toegankelijk voor wie dat recht heeft. Elke regel is een actie: datum, niveau, gebruiker, module, actie, element, detail. U kunt er op woord zoeken, filteren op niveau (het gekozen niveau en de ernstigere) of op module, en op kolom sorteren.

| Niveau | Wat wordt ingeschreven | Standaardbewaartermijn |
|---|---|---|
| Critical | Mislukte pagina (technisch detail in `docker compose logs app`), aanmelding geblokkeerd na te veel verkeerde wachtwoorden. | 180 dagen |
| Warning | Daarbij: rechten, toegangslinks, uitgeschakelde accounts, verwijderingen en elke wijziging van een voorbij element (met de oude waarde). | 90 dagen |
| Info | Daarbij: publicaties, annuleringen, wijzigingen van instellingen, aangemaakte accounts. Standaardniveau. | 30 dagen |
| Debug | Daarbij: elke aanmaak, wijziging en toewijzing. Het logboek groeit snel. | 15 dagen |

Het niveau kiest u bij Instellingen, ‘Logboek en foutopsporing’. Het geldt alleen voor nieuwe regels, en de lagere niveaus worden niet getoond. Wachtwoorden, telefoonnummers, redenen van afwezigheid en contactgegevens worden nooit overgenomen; alleen dat ze veranderd zijn, wordt genoteerd.

De bewaartermijnen stelt u op dezelfde plaats in, in dagen, een per niveau (0: nooit gewist), zonder gemeenschappelijk maximum. De Franse privacyautoriteit CNIL raadt aan een logboek 6 maanden tot 1 jaar te bewaren. Verlopen regels worden eenmaal per dag gewist, bij het eerste bezoek. Het logboek staat in de database en zit in de back-ups; u hoeft geen rotatie van bestanden te voorzien.

*Automatische vertaling, verbeteringen welkom.*
