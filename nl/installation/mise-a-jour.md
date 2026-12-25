# Bijwerken

1. Lees [wat er nieuw is](../nouveautes.md) in de versie waarnaar u gaat.
2. Maak een back-up met `docker compose exec -T app python manage.py backup`. De [back-ups](sauvegardes.md) moeten ingesteld zijn bij Instellingen › Back-ups. Noteer de getoonde bestandsnaam en het huidige versienummer.
3. Wijzig in `compose.yaml` het versienummer van het image (regel `image: ghcr.io/liturgical-music-planner/lmp:…`).
4. Download het image en start opnieuw:

```
docker compose pull
docker compose up -d
```

De database wordt bij het starten omgezet. Controleer daarna Instellingen › Overzicht.

## Van 0.1 naar 0.2.0

> 0.2.0: de opdrachten hebben Engelse namen; wijzig uw geplande taken die de oude namen gebruiken.

| Oud | Nieuw |
| --- | --- |
| `sauvegarder` | `backup` |
| `--si-due` | `--if-due` |
| `--demarrage` | `--startup` |
| `--nouvelle-phrase` | `--new-passphrase` |
| `restaurer` | `restore` |
| `--emplacement` | `--destination` |
| `creer_responsable` | `create_admin` |
| `--prenom` | `--first-name` |
| `--nom` | `--last-name` |
| `--retirer-double-auth` | `--remove-two-factor` |
| `effacer_donnees` | `erase_data` |
| `doublons_email` | `duplicate_emails` |

Vervang in stap 3 het hele bestand `compose.yaml` door dat van 0.2.0, niet alleen het versienummer. Houd uw bestand `.env`: vervang het niet door een gegenereerd bestand. Hebt u `compose.yaml` aangepast, neem uw wijzigingen dan over.

- De variabelen `SMTP_*` en `FUSEAU` worden bij de eerste start naar de database gekopieerd en daarna genegeerd. Controleer daarna Instellingen › E-mailserver en Instellingen › Taal en kalender.
- Alleen het domein van `URL_PUBLIQUE` wordt [aanvaard](configuration.md#aanvaard-domein). Een verbinding via `localhost`, het IP-adres of een andere naam geeft een fout 400. Controleer vóór het bijwerken `URL_PUBLIQUE`, `DOMAINE` met de meegeleverde proxy, of het [doorgeven van de header `Host`](proxy-https.md#uw-eigen-proxy) door uw proxy.
- De [back-ups](sauvegardes.md) vertrekken nu zonder bezoek. De huidige bestemming wordt een locatie, zonder opnieuw in te voeren. Een oude `crontab`-regel `backup --if-due` is niet meer nodig.
- De dienst `app` heeft een gezondheidscontrole, zichtbaar met `docker compose ps`.
- De optie [vieringen in meerdere talen](../administration/reglages.md#talen-van-de-vieringen) blijft aangevinkt.
- Als het orgelbeheer reserveringen op een getypte naam heeft ingevoerd, stopt het automatisch wissen van orgelaanvragen. Controleer de lijst ‘Binnenkort te wissen’ en activeer het opnieuw bij Instellingen › Persoonsgegevens.
- Het veld **AELF-viering** wordt ingevuld voor de soorten vieringen waarvan de naam begint met mis, lauden, vespers, completen… Controleer het.
- Stel voor de psalm en de acclamatie ‘neemt de partituur over van’ in op het moment.
- De server moet `api.aelf.org` (lezingen en kalender) en GitHub (zoeken naar nieuwe versies) kunnen bereiken.

## Terug naar de vorige versie

Het oude nummer terugzetten is niet genoeg, de structuur van de database kan veranderd zijn. U moet ook de back-up van stap 2 terugzetten; de gegevens die daarna zijn ingevoerd, gaan verloren. Zet het oude nummer terug in `compose.yaml` en voer dan uit:

```
docker compose pull
docker compose stop app
docker compose run --rm app python manage.py restore lmp-AAAAMMJJ-HHMMSS.sauvegarde
docker compose up -d
```

De opdracht vraagt u `RESTAURER` te typen en daarna de wachtwoordzin (zie [Terugzetten](sauvegardes.md#terugzetten)). Als de toepassing daarna zegt dat de verzendingen onderbroken zijn, [hervat ze dan](sauvegardes.md#verzendingen-hervatten).

*Automatische vertaling, verbeteringen welkom.*
