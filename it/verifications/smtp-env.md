# Password della posta ancora nel file .env

Gravità: avvertenza.

## Che cosa significa

La variabile `SMTP_MDP` è ancora compilata, mentre il server di posta è salvato nell'applicazione. Le variabili `SMTP_*` sono state riprese una sola volta, poi ignorate: la password resta in chiaro senza motivo.

## Come correggere

Controllate i valori in Impostazioni › Server di posta, togliete le righe `SMTP_*` dal file `.env`, poi eseguite `docker compose up -d` per riavviare l'applicazione.
