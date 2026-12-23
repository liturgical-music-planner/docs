# Slechts één beheerder

Ernst: informatie.

## Wat dit betekent

Er is maar één actief beheerdersaccount. Als die persoon zijn toegang verliest, moet er op de server worden ingegrepen.

## Hoe u dit oplost

Benoem een tweede beheerder (bij ‘Gebruikers’, pagina Rechten van de persoon, vakje ‘Beheerder: alle rechten’), of op de server: `docker compose exec app python manage.py create_admin autre@email`.
