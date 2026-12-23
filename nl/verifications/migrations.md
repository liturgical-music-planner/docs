# Database niet bijgewerkt

Ernst: fout.

## Wat dit betekent

Sommige migraties van de database zijn niet toegepast.

## Hoe u dit oplost

Ze worden bij het starten toegepast: herstart de toepassing met `docker compose restart app`. Lukt dat niet, voer dan `docker compose exec app python manage.py migrate` uit en bekijk `docker compose logs app`.
