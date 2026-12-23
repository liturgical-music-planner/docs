# Vereisten

- Een server met Docker en Docker Compose. Het image van de toepassing wordt gedownload, u hoeft niets te compileren. Het is gepubliceerd voor `amd64` en `arm64`.
- Voor toegang via het internet: een domeinnaam die naar de server verwijst, en HTTPS (zie [HTTPS-proxy](proxy-https.md)). Voor de meegeleverde proxy moeten de poorten 80 en 443 vrij en open zijn.
- Een SMTP-server (niet verplicht, aanbevolen). Zonder is er geen ‘wachtwoord vergeten’ en geen bericht per e-mail, en geeft u de toegangslinks met de hand door.
- Online opslag (Nextcloud, WebDAV, kDrive, pCloud, Dropbox of S3-compatibel) voor de [back-ups](sauvegardes.md) (niet verplicht).
