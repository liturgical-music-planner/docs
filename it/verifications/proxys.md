# Numero di proxy incoerente

Gravità: avvertenza.

## Che cosa significa

`PROXYS_DE_CONFIANCE` non corrisponde ai proxy attraversati dalla richiesta:

- c'è un proxy ma il valore è 0: tutti i visitatori condividono lo stesso limite di tentativi;
- ci sono più proxy del valore impostato;
- è atteso un proxy ma manca l'intestazione `X-Forwarded-For`.

## Come correggere

Impostate in `.env` il numero reale di proxy (1 con il proxy fornito, 2 con un CDN davanti, 0 senza proxy), oppure fate trasmettere `X-Forwarded-For` dal vostro proxy. Applicate con `docker compose up -d`.
