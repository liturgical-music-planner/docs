# Wachtwoord van de e-mailserver onleesbaar

Ernst: fout.

## Wat dit betekent

Het opgeslagen wachtwoord kan niet meer worden ontsleuteld, omdat de geheime sleutel (`CLE_SECRETE`) sinds het opslaan is veranderd. De e-mails vertrekken mogelijk niet meer.

## Hoe u dit oplost

Voer het wachtwoord opnieuw in bij Instellingen › E-mailserver en sla op. U kunt ook de oude waarde van `CLE_SECRETE` in `.env` terugzetten en `docker compose up -d` uitvoeren.
