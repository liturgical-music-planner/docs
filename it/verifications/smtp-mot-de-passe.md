# Password del server di posta illeggibile

Gravità: errore.

## Che cosa significa

La password salvata non può più essere decifrata, perché la chiave segreta (`CLE_SECRETE`) è cambiata dopo il salvataggio. Le e-mail rischiano di non partire più.

## Come correggere

Digitate di nuovo la password in Impostazioni › Server di posta e salvate. Potete anche rimettere il vecchio valore di `CLE_SECRETE` in `.env`, poi eseguire `docker compose up -d`.
