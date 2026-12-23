# Debugmodus actief

Ernst: fout.

## Wat dit betekent

De variabele `DEBUG` is `1`: de foutpagina's tonen de code en de instellingen.

## Hoe u dit oplost

Het meegeleverde `compose.yaml` geeft deze variabele niet door: ze is eraan toegevoegd. Verwijder de regel `DEBUG` uit `compose.yaml` (en uit `.env` als ze daar staat). Pas toe met `docker compose up -d`.
