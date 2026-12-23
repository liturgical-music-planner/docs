# Sito servito senza cifratura (http)

Gravità: errore.

## Che cosa significa

`URL_PUBLIQUE` inizia con `http://`: password e dati circolano in chiaro.

## Come correggere

Predisponete l'HTTPS (vedi [Proxy HTTPS](../installation/proxy-https.md)), poi un indirizzo in `https://` in `URL_PUBLIQUE`. Applicate con `docker compose up -d`.
