# Niet kunnen schrijven in de map van de back-ups

Ernst: fout.

## Wat dit betekent

De toepassing kan niet schrijven in `/sauvegardes`: de locatie ‘Map op de server’ werkt niet.

## Hoe u dit oplost

Controleer dat het volume goed is aangekoppeld en toebehoort aan de gebruiker `app` van de container: `docker compose exec -u root app chown -R app /sauvegardes`.
