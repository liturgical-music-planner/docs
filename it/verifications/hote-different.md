# Indirizzo diverso dall'indirizzo pubblico

Gravità: avvertenza.

## Che cosa significa

State consultando il sito con un indirizzo diverso da `URL_PUBLIQUE`, per esempio con un'altra porta. I link delle e-mail e i codici QR portano a quest'ultimo. Un altro dominio è rifiutato con un errore 400.

## Come correggere

Se `URL_PUBLIQUE` è sbagliato, correggetelo in `.env`. Applicate con `docker compose up -d`. Altrimenti, usate l'indirizzo pubblico. Dietro il vostro proxy, controllate che trasmetta l'intestazione `Host`.
