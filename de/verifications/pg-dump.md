# pg_dump fehlt oder ist zu alt

Schweregrad: Fehler.

## Was das bedeutet

`pg_dump` fehlt oder ist älter als der PostgreSQL-Server. Keine Sicherung ist möglich.

## Wie man es behebt

Behalten Sie beim Dienst `base` die PostgreSQL-Version bei, die die veröffentlichte `compose.yaml` vorsieht. Mit dem veröffentlichten Image: `docker compose pull`, dann `docker compose up -d`. Bei einem selbst gebauten Image: Bauen Sie es mit einem mindestens ebenso neuen PostgreSQL-Client neu.
