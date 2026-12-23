# Zahl der Proxys passt nicht

Schweregrad: Warnung.

## Was das bedeutet

`PROXYS_DE_CONFIANCE` entspricht nicht den Proxys, die die Anfrage durchläuft:

- ein Proxy ist vorhanden, aber der Wert ist 0: Alle Besucher teilen dieselbe Grenze für Versuche;
- es gibt mehr Proxys als eingestellt;
- ein Proxy wird erwartet, aber der Header `X-Forwarded-For` fehlt.

## Wie man es behebt

Stellen Sie in `.env` die tatsächliche Zahl der Proxys ein (1 mit dem mitgelieferten Proxy, 2 mit einem CDN davor, 0 ohne Proxy), oder lassen Sie Ihren Proxy `X-Forwarded-For` weitergeben. Übernehmen Sie das mit `docker compose up -d`.
