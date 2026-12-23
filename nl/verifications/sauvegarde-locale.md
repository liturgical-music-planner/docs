# Back-ups op de server zelf

Ernst: informatie.

## Wat dit betekent

De back-ups blijven in een map op de server: ze beschermen niet tegen een defect van die server.

## Hoe u dit oplost

Voeg bij Instellingen › Back-ups een locatie op een andere server toe, of kopieer de map regelmatig ergens anders: `docker compose cp app:/sauvegardes ./copie`. In dat tweede geval blijft het bericht zichtbaar.
