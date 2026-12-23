# HTTPS-proxy

De toepassing biedt HTTP aan. Wilt u ze op het internet zetten, plaats er dan een reverse proxy vóór die voor HTTPS zorgt.

## Meegeleverde proxy (Caddy)

In `.env`:

```
URL_PUBLIQUE=https://lmp.exemple.org
COMPOSE_PROFILES=https
DOMAINE=lmp.exemple.org
```

`DOMAINE` moet het domein van `URL_PUBLIQUE` zijn, anders antwoordt de toepassing met een fout 400.

Voer `docker compose up -d` uit. Het certificaat wordt automatisch aangevraagd en vernieuwd; de poorten 80 en 443 moeten open zijn naar het internet. Terwijl de toepassing herstart, toont de proxy een pagina ‘Indisponible’ die vanzelf herlaadt.

De [generator](https://setup.liturgicalmusicplanner.org/) voegt `HSTS=31536000` toe. Browsers die deze header hebben ontvangen, gebruiken een jaar lang alleen HTTPS, zonder weg terug.

## HSTS met uw eigen proxy

HSTS staat standaard uit. Zodra HTTPS stabiel werkt, zet u het [in `.env`](configuration.md) of op uw proxy aan.

## Uw eigen proxy

Laat `COMPOSE_PROFILES` leeg en zet het adres met https in `URL_PUBLIQUE`. De proxy moet:

- de header `Host` met het domein van `URL_PUBLIQUE` doorgeven, anders antwoordt de toepassing met een fout 400;
- de header `X-Forwarded-Proto` vervangen (niet die van de bezoeker overnemen);
- het adres van de bezoeker toevoegen aan `X-Forwarded-For`;
- grote verzendingen aanvaarden (een PDF kan standaard 500 MB wegen, hoogstens 1 000 MB, en er kunnen er meerdere tegelijk worden geüpload).

Voorbeeld voor nginx, aan te passen en in het `server`-blok met https te zetten:

```nginx
location / {
    proxy_pass http://127.0.0.1:8000;
    proxy_set_header Host $host;
    proxy_set_header X-Forwarded-Proto $scheme;
    proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
    client_max_body_size 1100m;
}
```

Staat de proxy op een andere machine, wijzig dan `ECOUTE` zodat hij de toepassing kan bereiken en beperk die poort met een firewall tot de proxy. Als de poort open is zonder proxy ervoor, stelt u `PROXYS_DE_CONFIANCE=0` in.

## Aantal proxy's

Het aanmelden, ‘wachtwoord vergeten’ en de openbare pagina's beperken het aantal pogingen per IP-adres. `PROXYS_DE_CONFIANCE` geeft aan hoeveel proxy's er vertrouwd worden om dat adres te bepalen, bijvoorbeeld 2 als er een CDN of tweede proxy vóór de eerste staat.

- Waarde te klein: alle bezoekers delen dezelfde limiet.
- Waarde te groot, of poort van de toepassing naar het internet open naast de proxy: een bezoeker kan zijn adres vervalsen.
