# Aantal proxy's klopt niet

Ernst: waarschuwing.

## Wat dit betekent

`PROXYS_DE_CONFIANCE` komt niet overeen met de proxy's die het verzoek passeert:

- er is een proxy, maar de waarde is 0: alle bezoekers delen dezelfde limiet van pogingen;
- er zijn meer proxy's dan de ingestelde waarde;
- er wordt een proxy verwacht, maar de header `X-Forwarded-For` ontbreekt.

## Hoe u dit oplost

Zet in `.env` het echte aantal proxy's (1 met de meegeleverde proxy, 2 met een CDN ervoor, 0 zonder proxy), of laat uw proxy `X-Forwarded-For` doorgeven. Pas toe met `docker compose up -d`.
