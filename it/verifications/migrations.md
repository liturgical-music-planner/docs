# Database non aggiornato

Gravità: errore.

## Che cosa significa

Alcune migrazioni del database non sono applicate.

## Come correggere

Sono applicate all'avvio: riavviate l'applicazione con `docker compose restart app`. In alternativa, eseguite `docker compose exec app python manage.py migrate` e consultate `docker compose logs app`.
