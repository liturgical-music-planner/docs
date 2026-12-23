# E-Mail-Passwort noch in der Datei .env

Schweregrad: Warnung.

## Was das bedeutet

Die Variable `SMTP_MDP` ist noch ausgefüllt, obwohl der E-Mail-Server in der Anwendung gespeichert ist. Die Variablen `SMTP_*` wurden einmal übernommen und werden seither ignoriert: Das Passwort steht unnötig im Klartext da.

## Wie man es behebt

Prüfen Sie die Werte unter Einstellungen › E-Mail-Server, entfernen Sie die Zeilen `SMTP_*` aus der Datei `.env` und führen Sie dann `docker compose up -d` aus, um die Anwendung neu zu starten.
