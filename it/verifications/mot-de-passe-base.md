# Password del database troppo corta

Gravità: avvertenza.

## Che cosa significa

La password di PostgreSQL ha meno di 16 caratteri.

## Come correggere

1. Cambiatela nel database: `docker compose exec base psql -U lmp -d lmp`, poi `\password lmp`, poi `\q`.
2. Riportate lo stesso valore in `BASE_MDP` nel file `.env`.
3. `docker compose up -d`
