# HTTPS niet herkend

Ernst: fout.

## Wat dit betekent

`URL_PUBLIQUE` is met https, maar het verzoek komt met http bij de toepassing aan.

## Hoe u dit oplost

De proxy moet de header `X-Forwarded-Proto` doorgeven (zie [HTTPS-proxy](../installation/proxy-https.md)). Controleer ook dat u niet rechtstreeks de poort van de toepassing gebruikt.
