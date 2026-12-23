# Geheimer Schlüssel zu kurz

Schweregrad: Fehler.

## Was das bedeutet

`CLE_SECRETE` hat weniger als 50 Zeichen.

## Wie man es behebt

Setzen Sie in `.env` einen langen Zufallswert, zum Beispiel das Ergebnis von `openssl rand -hex 32`. Übernehmen Sie das mit `docker compose up -d`.

```{warning}
Ein neuer Schlüssel meldet alle Benutzer ab und macht die gespeicherten Geheimnisse unlesbar (Zwei-Faktor-Authentifizierung, Passwort des E-Mail-Servers, Passwort des Ziels und Geheimsatz der Sicherungen), die neu einzugeben sind.
```

Für einen gesperrten Administrator: `docker compose exec app python manage.py create_admin son@email --remove-two-factor`.
