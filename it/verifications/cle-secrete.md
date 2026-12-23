# Chiave segreta troppo corta

Gravità: errore.

## Che cosa significa

`CLE_SECRETE` ha meno di 50 caratteri.

## Come correggere

Impostate in `.env` un lungo valore casuale, per esempio il risultato di `openssl rand -hex 32`. Applicate con `docker compose up -d`.

```{warning}
Cambiare la chiave disconnette tutti gli utenti e rende illeggibili i segreti salvati (autenticazione a due fattori, password del server di posta, password della destinazione e passphrase dei backup), che vanno inseriti di nuovo.
```

Per un amministratore bloccato: `docker compose exec app python manage.py create_admin son@email --remove-two-factor`.
