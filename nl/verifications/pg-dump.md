# pg_dump ontbreekt of is te oud

Ernst: fout.

## Wat dit betekent

`pg_dump` ontbreekt of is ouder dan de PostgreSQL-server. Er is geen enkele back-up mogelijk.

## Hoe u dit oplost

Houd de dienst `base` op de PostgreSQL-versie die het gepubliceerde `compose.yaml` voorziet. Met het gepubliceerde image: `docker compose pull` en dan `docker compose up -d`. Image dat u zelf hebt gebouwd: bouw het opnieuw met een PostgreSQL-client die minstens even recent is.
