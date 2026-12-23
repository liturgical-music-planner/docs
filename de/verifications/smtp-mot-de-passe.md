# Passwort des E-Mail-Servers unlesbar

Schweregrad: Fehler.

## Was das bedeutet

Das gespeicherte Passwort kann nicht mehr entschlüsselt werden, weil sich der geheime Schlüssel (`CLE_SECRETE`) seit dem Speichern geändert hat. Die E-Mails werden womöglich nicht mehr gesendet.

## Wie man es behebt

Geben Sie das Passwort unter Einstellungen › E-Mail-Server erneut ein und speichern Sie. Sie können auch den alten Wert von `CLE_SECRETE` wieder in `.env` eintragen und dann `docker compose up -d` ausführen.
