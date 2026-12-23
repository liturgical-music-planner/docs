# Installeren met Docker Compose

## 1. De bestanden voorbereiden

Open de [generator](https://setup.liturgicalmusicplanner.org/). De bestanden worden in de browser berekend, er worden geen gegevens verstuurd.

| Veld | Doel |
| --- | --- |
| Adresse publique (openbaar adres) | adres van de site, zonder pad, bijvoorbeeld `https://lmp.exemple.org` |
| HTTPS automatique (automatische HTTPS) | zet de meegeleverde proxy aan; het adres moet met `https://` beginnen, zonder poort |
| Écoute de l'application (Réglages avancés) (luisteradres, geavanceerde instellingen) | `adresse:port` op de server, standaard `127.0.0.1:8000` |
Klik op ‘Générer les fichiers’ (bestanden genereren), download `compose.yaml` en `.env` en zet ze in dezelfde map. Als de browser `.env` een andere naam heeft gegeven, geeft u het die naam terug.

`.env` bevat het wachtwoord van de database (`BASE_MDP`) en de geheime sleutel (`CLE_SECRETE`), willekeurig gekozen. Bewaar een kopie op een veilige plaats. Vervang op een bestaande installatie nooit deze twee waarden.

## 2. Starten

```
docker compose up -d
```

De database wordt bij het starten ingericht.

## 3. De installatieassistent volgen

Open het adres dat in `URL_PUBLIQUE` staat. Alleen dit domein wordt [aanvaard](configuration.md#aanvaard-domein). Zolang er geen account is, leidt elke pagina naar de assistent.

Hij vraagt eerst het installatietoken: de waarde van `JETON_INSTALLATION` in `.env` (de generator maakt en toont ze) of, als die leeg is, het token dat wordt getoond door:

```
docker compose logs app
```

Stappen:

1. beheerdersaccount, met alle rechten;
2. naam van de organisatie en tijdzone;
3. e-mailserver, niet verplicht. ‘De verbinding testen’ en ‘Een test versturen’ controleren de invoer, zoals bij Instellingen › E-mailserver;
4. liturgische kalender, niet verplicht: de basiskalender importeren en die [elke dag met AELF vergelijken](../utilisation/calendrier-liturgique.md#vergelijken-met-aelf);
5. einde.

Nadat het account is aangemaakt, antwoordt de assistent aan ieder ander met 404. Als u hem onderbreekt, werk de instellingen dan af in het menu Instellingen.

## 4. Controleren

Meld u aan en open Instellingen › Overzicht. Elke waarschuwing heeft een [uitlegpagina](../verifications/index.md). De knop ‘De verzendingen testen’ test de e-mail en de bestemming van de back-ups. Stel daarna de [back-ups](sauvegardes.md) in.

## Geen enkele beheerder meer bereikbaar

In nood maakt de opdracht [`create_admin`](commandes.md#create_admin), uitgevoerd op de server, een account beheerder of maakt er een aan.
