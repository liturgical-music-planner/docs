# Site zonder versleuteling (http)

Ernst: fout.

## Wat dit betekent

`URL_PUBLIQUE` begint met `http://`: wachtwoorden en gegevens gaan onversleuteld over het netwerk.

## Hoe u dit oplost

Stel HTTPS in (zie [HTTPS-proxy](../installation/proxy-https.md)) en zet daarna een adres met `https://` in `URL_PUBLIQUE`. Pas toe met `docker compose up -d`.
