# HTTPS non riconosciuto

Gravità: errore.

## Che cosa significa

`URL_PUBLIQUE` è in https, ma la richiesta arriva all'applicazione in http.

## Come correggere

Il proxy deve trasmettere l'intestazione `X-Forwarded-Proto` (vedi [Proxy HTTPS](../installation/proxy-https.md)). Controllate anche di non accedere direttamente alla porta dell'applicazione.
