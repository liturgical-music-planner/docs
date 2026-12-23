# HTTPS-Proxy

Die Anwendung liefert HTTP. Um sie im Internet bereitzustellen, setzen Sie einen Reverse-Proxy davor, der HTTPS übernimmt.

## Mitgelieferter Proxy (Caddy)

In `.env`:

```
URL_PUBLIQUE=https://lmp.exemple.org
COMPOSE_PROFILES=https
DOMAINE=lmp.exemple.org
```

`DOMAINE` muss die Domain von `URL_PUBLIQUE` sein, sonst antwortet die Anwendung mit einem Fehler 400.

Führen Sie `docker compose up -d` aus. Das Zertifikat wird automatisch bezogen und erneuert; die Ports 80 und 443 müssen im Internet offen sein. Während eines Neustarts der Anwendung zeigt der Proxy eine Seite „nicht verfügbar“, die sich von selbst neu lädt.

Der [Generator](https://setup.liturgicalmusicplanner.org/) fügt `HSTS=31536000` hinzu. Browser, die diesen Header erhalten haben, verwenden ein Jahr lang nur HTTPS, ohne Möglichkeit zur Rückkehr.

## HSTS mit eigenem Proxy

HSTS ist standardmäßig deaktiviert. Sobald HTTPS stabil läuft, aktivieren Sie es [in `.env`](configuration.md) oder auf Ihrem Proxy.

## Eigener Proxy

Lassen Sie `COMPOSE_PROFILES` leer und geben Sie in `URL_PUBLIQUE` die https-Adresse an. Der Proxy muss:

- den Header `Host` mit der Domain von `URL_PUBLIQUE` weitergeben, sonst antwortet die Anwendung mit einem Fehler 400;
- den Header `X-Forwarded-Proto` ersetzen (nicht den des Besuchers übernehmen);
- die Adresse des Besuchers an `X-Forwarded-For` anhängen;
- große Uploads annehmen (ein PDF kann standardmäßig 500 MB, höchstens 1 000 MB groß sein, und mehrere können auf einmal hochgeladen werden).

Beispiel für nginx, anzupassen und in den `server`-Block für https einzusetzen:

```nginx
location / {
    proxy_pass http://127.0.0.1:8000;
    proxy_set_header Host $host;
    proxy_set_header X-Forwarded-Proto $scheme;
    proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
    client_max_body_size 1100m;
}
```

Steht der Proxy auf einem anderen Rechner, ändern Sie `ECOUTE`, damit er die Anwendung erreichen kann, und beschränken Sie diesen Port mit einer Firewall auf den Proxy. Ist der Port ohne vorgeschalteten Proxy offen, setzen Sie `PROXYS_DE_CONFIANCE=0`.

## Zahl der Proxys

Anmeldung, „Passwort vergessen“ und die öffentlichen Seiten begrenzen die Zahl der Versuche je IP-Adresse. `PROXYS_DE_CONFIANCE` gibt an, wie vielen Proxys bei der Ermittlung dieser Adresse vertraut wird, zum Beispiel 2, wenn ein CDN oder ein zweiter Proxy vor dem ersten steht.

- Wert zu klein: Alle Besucher teilen dieselbe Grenze.
- Wert zu groß oder Port der Anwendung neben dem Proxy zum Internet offen: Ein Besucher kann seine Adresse fälschen.
