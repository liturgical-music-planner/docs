# E-mailwachtwoord staat nog in het bestand .env

Ernst: waarschuwing.

## Wat dit betekent

De variabele `SMTP_MDP` is nog ingevuld, terwijl de e-mailserver in de toepassing is opgeslagen. De variabelen `SMTP_*` zijn één keer overgenomen en worden daarna genegeerd: het wachtwoord blijft dus zonder reden leesbaar staan.

## Hoe u dit oplost

Controleer de waarden bij Instellingen › E-mailserver, verwijder de regels `SMTP_*` uit `.env` en voer `docker compose up -d` uit om de toepassing te herstarten.
