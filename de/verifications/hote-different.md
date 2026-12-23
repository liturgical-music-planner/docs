# Adresse weicht von der öffentlichen Adresse ab

Schweregrad: Warnung.

## Was das bedeutet

Sie rufen die Seite unter einer anderen Adresse als `URL_PUBLIQUE` auf, zum Beispiel mit einem anderen Port. Die Links in den E-Mails und die QR-Codes führen zu letzterer. Eine andere Domain wird mit einem Fehler 400 abgelehnt.

## Wie man es behebt

Ist `URL_PUBLIQUE` falsch, korrigieren Sie sie in `.env`. Übernehmen Sie das mit `docker compose up -d`. Sonst verwenden Sie die öffentliche Adresse. Hinter Ihrem eigenen Proxy prüfen Sie, dass er den Header `Host` weitergibt.
