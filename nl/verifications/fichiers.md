# Niet kunnen schrijven in de map van de bestanden

Ernst: fout.

## Wat dit betekent

De toepassing kan niet schrijven in `/fichiers`: geen enkel bestand versturen werkt.

## Hoe u dit oplost

Controleer dat het volume goed is aangekoppeld en toebehoort aan de gebruiker `app` van de container: `docker compose exec -u root app chown -R app /fichiers`.
