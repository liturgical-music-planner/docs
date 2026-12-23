# Requisitos previos

- Un servidor con Docker y Docker Compose. La imagen de la aplicación se descarga, no hay que compilar nada. Se publica para `amd64` y `arm64`.
- Para acceder desde Internet, un nombre de dominio que apunte al servidor y HTTPS (véase [Proxy HTTPS](proxy-https.md)). El proxy incluido necesita que los puertos 80 y 443 estén libres y abiertos.
- Un servidor SMTP (opcional, recomendado). Sin él no hay recuperación de contraseña ni avisos por correo, y los enlaces de acceso se transmiten a mano.
- Un almacenamiento en línea (Nextcloud, WebDAV, kDrive, pCloud, Dropbox o compatible con S3) para las [copias de seguridad](sauvegardes.md) (opcional).
