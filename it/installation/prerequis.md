# Prerequisiti

- Un server con Docker e Docker Compose. L'immagine dell'applicazione viene scaricata, non c'è nulla da compilare. È pubblicata per `amd64` e `arm64`.
- Per l'accesso da Internet, un nome di dominio che punta al server e l'HTTPS (vedi [Proxy HTTPS](proxy-https.md)). Il proxy fornito richiede che le porte 80 e 443 siano libere e aperte.
- Un server SMTP (facoltativo, consigliato). Senza di esso non ci sono né il recupero della password dimenticata né avvisi per e-mail, e i link di accesso si trasmettono a mano.
- Uno spazio di archiviazione online (Nextcloud, WebDAV, kDrive, pCloud, Dropbox o compatibile S3) per i [backup](sauvegardes.md) (facoltativo).
