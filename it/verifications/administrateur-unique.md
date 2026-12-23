# Un solo amministratore

Gravità: informazione.

## Che cosa significa

C'è un solo account amministratore attivo. Se perde l'accesso, sarà necessario intervenire sul server.

## Come correggere

Nominate un secondo amministratore (in «Utenti», pagina Permessi della persona, casella «Amministratore: tutti i permessi»), oppure sul server: `docker compose exec app python manage.py create_admin autre@email`.
