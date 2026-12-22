# Prérequis

- Un serveur avec Docker et Docker Compose. L'image de l'application est téléchargée, rien n'est à compiler. Elle est publiée pour `amd64` et `arm64`.
- Pour un accès depuis Internet, un nom de domaine qui pointe vers le serveur et le HTTPS (voir [Proxy HTTPS](proxy-https.md)). Le proxy fourni nécessite que les ports 80 et 443 soient libres et ouverts.
- Un serveur SMTP (facultatif, recommandé). Sans lui, il n'y a ni mot de passe oublié ni avis par e-mail, et les liens d'accès se transmettent à la main.
- Un stockage en ligne (Nextcloud, WebDAV, kDrive, pCloud, Dropbox ou compatible S3) pour les [sauvegardes](sauvegardes.md) (facultatif).
