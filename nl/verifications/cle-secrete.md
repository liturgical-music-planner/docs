# Geheime sleutel te kort

Ernst: fout.

## Wat dit betekent

`CLE_SECRETE` telt minder dan 50 tekens.

## Hoe u dit oplost

Zet in `.env` een lange willekeurige waarde, bijvoorbeeld het resultaat van `openssl rand -hex 32`. Pas toe met `docker compose up -d`.

```{warning}
Een andere sleutel meldt alle gebruikers af en maakt de opgeslagen geheimen onleesbaar (tweestapsverificatie, wachtwoord van de e-mailserver, wachtwoord van de bestemming en wachtwoordzin van de back-ups); die moet u opnieuw invoeren.
```

Voor een geblokkeerde beheerder: `docker compose exec app python manage.py create_admin son@email --remove-two-factor`.
