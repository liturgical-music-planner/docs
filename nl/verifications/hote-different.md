# Ander adres dan het openbare adres

Ernst: waarschuwing.

## Wat dit betekent

U bezoekt de site via een ander adres dan `URL_PUBLIQUE`, bijvoorbeeld met een andere poort. De links in de e-mails en de QR-codes verwijzen naar dat laatste. Een ander domein wordt geweigerd met een fout 400.

## Hoe u dit oplost

Als `URL_PUBLIQUE` fout is, verbeter het dan in `.env`. Pas toe met `docker compose up -d`. Gebruik anders het openbare adres. Achter uw eigen proxy controleert u dat hij de header `Host` doorgeeft.
