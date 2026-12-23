# Inhoudsbeveiligingsbeleid blokkeert niet

Ernst: waarschuwing.

## Wat dit betekent

`CSP=signaler` staat in `.env`. Inhoud die het beveiligingsbeleid (`Content-Security-Policy`) verbiedt, wordt in de console van de browser gemeld, maar niet geblokkeerd. Standaard wordt ze geblokkeerd.

## Hoe u dit oplost

Verwijder `CSP=signaler` uit `.env`. Pas toe met `docker compose up -d`. Als een scherm niet meer werkt zodra het beleid blokkeert, meld het dan als fout.
