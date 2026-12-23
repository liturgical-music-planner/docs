# pg_dump assente o troppo vecchio

Gravità: errore.

## Che cosa significa

`pg_dump` è assente o più vecchio del server PostgreSQL. Non è possibile alcun backup.

## Come correggere

Mantenete il servizio `base` alla versione di PostgreSQL prevista dal `compose.yaml` pubblicato. Con l'immagine pubblicata: `docker compose pull` poi `docker compose up -d`. Se l'immagine è costruita da voi: ricostruitela con un client PostgreSQL almeno altrettanto recente.
