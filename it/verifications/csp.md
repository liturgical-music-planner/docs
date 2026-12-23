# Politica di sicurezza dei contenuti non bloccante

Gravità: avvertenza.

## Che cosa significa

`CSP=signaler` è presente in `.env`. I contenuti vietati dalla politica di sicurezza (`Content-Security-Policy`) sono segnalati nella console del browser, ma non bloccati. Per impostazione predefinita sono bloccati.

## Come correggere

Togliete `CSP=signaler` da `.env`. Applicate con `docker compose up -d`. Se una schermata non funziona più con la politica bloccante, segnalatelo come anomalia.
