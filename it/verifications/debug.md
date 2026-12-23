# Modalità di debug attiva

Gravità: errore.

## Che cosa significa

La variabile `DEBUG` vale `1`: le pagine di errore mostrano il codice e le impostazioni.

## Come correggere

Il `compose.yaml` fornito non trasmette questa variabile: vi è stata aggiunta. Togliete la riga `DEBUG` da `compose.yaml` (e da `.env` se c'è). Applicate con `docker compose up -d`.
