# Voraussetzungen

- Ein Server mit Docker und Docker Compose. Das Image der Anwendung wird heruntergeladen, es ist nichts zu kompilieren. Es wird für `amd64` und `arm64` veröffentlicht.
- Für den Zugriff aus dem Internet ein Domainname, der auf den Server zeigt, und HTTPS (siehe [HTTPS-Proxy](proxy-https.md)). Für den mitgelieferten Proxy müssen die Ports 80 und 443 frei und offen sein.
- Ein SMTP-Server (freiwillig, empfohlen). Ohne ihn gibt es weder „Passwort vergessen“ noch Hinweise per E-Mail, und die Zugangslinks werden von Hand weitergegeben.
- Ein Online-Speicher (Nextcloud, WebDAV, kDrive, pCloud, Dropbox oder S3-kompatibel) für die [Sicherungen](sauvegardes.md) (freiwillig).
