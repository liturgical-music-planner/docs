# Backup sul server stesso

Gravità: informazione.

## Che cosa significa

I backup restano in una cartella del server: non proteggono da un suo guasto.

## Come correggere

Aggiungete una destinazione su un altro server in Impostazioni › Backup, oppure copiate regolarmente la cartella altrove: `docker compose cp app:/sauvegardes ./copie`. In questo secondo caso, il messaggio resta visibile.
