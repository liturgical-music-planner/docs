# Requirements

- A server with Docker and Docker Compose. The application image is downloaded; nothing has to be compiled. It is published for `amd64` and `arm64`.
- For access from the internet, a domain name pointing to the server, and HTTPS (see [HTTPS proxy](proxy-https.md)). The proxy supplied needs ports 80 and 443 to be free and open.
- An SMTP server (optional, recommended). Without it, there is no forgotten password function and no e-mail notices, and access links are passed on by hand.
- Online storage (Nextcloud, WebDAV, kDrive, pCloud, Dropbox or S3-compatible) for [backups](sauvegardes.md) (optional).
