# Cartella dei file non scrivibile

Gravità: errore.

## Che cosa significa

L'applicazione non può scrivere in `/fichiers`: nessun caricamento di file funziona.

## Come correggere

Controllate che il volume sia montato e appartenga all'utente `app` del contenitore: `docker compose exec -u root app chown -R app /fichiers`.
