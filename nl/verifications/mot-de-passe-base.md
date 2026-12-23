# Wachtwoord van de database te kort

Ernst: waarschuwing.

## Wat dit betekent

Het wachtwoord van PostgreSQL telt minder dan 16 tekens.

## Hoe u dit oplost

1. Wijzig het in de database: `docker compose exec base psql -U lmp -d lmp`, dan `\password lmp`, dan `\q`.
2. Neem dezelfde waarde over in `BASE_MDP` van het bestand `.env`.
3. `docker compose up -d`
