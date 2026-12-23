# HTTPS nicht erkannt

Schweregrad: Fehler.

## Was das bedeutet

`URL_PUBLIQUE` ist https, aber die Anfrage erreicht die Anwendung als http.

## Wie man es behebt

Der Proxy muss den Header `X-Forwarded-Proto` weitergeben (siehe [HTTPS-Proxy](../installation/proxy-https.md)). Prüfen Sie außerdem, dass Sie nicht direkt auf den Port der Anwendung zugreifen.
