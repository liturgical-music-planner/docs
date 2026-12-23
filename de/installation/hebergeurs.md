# Bei einem Hosting-Anbieter installieren

Anleitungen für einige französische und europäische Anbieter, von der einfachsten zur technischsten sortiert.

```{warning}
Diese Anleitungen wurden nicht mit LMP getestet; sie stammen aus der Dokumentation der Anbieter, deren Oberflächen sich geändert haben können.
```

## Was in jedem Fall nötig ist

- Ein VPS mit Docker Compose und dauerhaften Volumes.
- Ein Domainname mit einem DNS-A-Eintrag auf den Server, und offene Ports 80 und 443.
- Eine Datei `.env` mit `BASE_MDP`, `CLE_SECRETE`, `COMPOSE_PROFILES=https`, `DOMAINE` und `URL_PUBLIQUE`. Der [Generator](docker-compose.md) erzeugt sie, und jede Variable ist unter [Konfiguration](configuration.md) beschrieben.
- Für die E-Mails ein externer SMTP-Dienst auf Port 587, in der Anwendung eingestellt.

## Auswählen

| Anbieter | Land | Schwierigkeit |
| --- | --- | --- |
| [Hostinger](#hostinger) | Litauen | ohne Befehlszeile, nicht bestätigt |
| [OVHcloud](#ovhcloud) | Frankreich | empfohlen |
| [Scaleway](#scaleway) | Frankreich | SSH |
| [Infomaniak](#infomaniak) | Schweiz | SSH, Docker zu installieren |
| [Hetzner](#hetzner) | Deutschland | SSH |

## Hostinger

Das Werkzeug Docker Manager installiert im Browser. Die Unterstützung des integrierten HTTPS unserer `compose.yaml` ist nicht bestätigt.

1. Öffnen Sie in hPanel **VPS > Manage > OS & Panel > Operating System > Change OS > Docker**. Dieser Vorgang löscht den Server.
2. Öffnen Sie **Docker Manager > Compose**, dann „Compose manually“ oder „Compose from URL“.
3. Geben Sie den Inhalt von `compose.yaml` und die Variablen der Datei `.env` an und klicken Sie auf **Deploy**.

Das erste Konto wird mit dem [Installationsassistenten](docker-compose.md) angelegt. Setzen Sie `JETON_INSTALLATION` in den Variablen, um die Protokolle nicht lesen zu müssen. Der E-Mail-Versand ist dort auf 5 Nachrichten je Minute begrenzt.

Quellen (auf Englisch): [erster Container mit Docker Manager](https://www.hostinger.com/support/12040815-how-to-deploy-your-first-container-with-hostinger-docker-manager/), [Port 25 gesperrt](https://www.hostinger.com/support/7854530-is-smtp-port-25-blocked-on-hostinger-vps/).

## OVHcloud

1. Bestellen Sie einen VPS mit der vorinstallierten Anwendung „Docker“. Sie wird in den „Local Zones“ nicht angeboten.
2. Verbinden Sie sich per SSH mit den per E-Mail erhaltenen Zugangsdaten.
3. Prüfen Sie, dass `docker compose version` eine Versionsnummer anzeigt.
4. Folgen Sie [Mit Docker Compose installieren](docker-compose.md).

Quellen (auf Englisch): [erste Schritte mit einer vorinstallierten Anwendung](https://docs.ovhcloud.com/en/guides/bare-metal-cloud/virtual-private-servers/apps-first-steps), [Docker auf einem VPS](https://docs.ovhcloud.com/en/guides/bare-metal-cloud/virtual-private-servers/install-docker-on-vps).

## Scaleway

1. Fügen Sie Ihren SSH-Schlüssel hinzu und erstellen Sie dann eine Instanz mit dem „InstantApps“-Image Docker.
2. Haken Sie unter **Security groups** **Enable SMTP** an. Der Versand ist standardmäßig gesperrt, auch auf Port 587.
3. Folgen Sie [Mit Docker Compose installieren](docker-compose.md).

Diese Punkte wurden nur in Auszügen gelesen. Prüfen Sie sie in den Quellen (auf Englisch): [Docker InstantApp](https://www.scaleway.com/en/docs/tutorials/docker-instantapp/), [E-Mail-Versand](https://www.scaleway.com/en/docs/instances/how-to/send-emails-from-your-instance/).

## Infomaniak

1. Bestellen Sie einen „VPS Lite“ oder einen „Cloud VPS“.
2. Installieren Sie Docker nach der [Dokumentation von Docker](https://docs.docker.com/engine/install/).
3. Öffnen Sie im Manager unter **Firewall** die Ports 80 und 443.
4. Folgen Sie [Mit Docker Compose installieren](docker-compose.md). Da Port 25 gesperrt ist, verwenden Sie 587 oder 465 für die E-Mails.

Quelle (auf Englisch): [Ports in der Firewall öffnen](https://www.infomaniak.com/en/support/faq/2822/vps-cloud-vps-lite-allow-incoming-and-outgoing-ports-in-the-firewall).

## Hetzner

1. Erstellen Sie auf console.hetzner.com einen Server mit der Anwendung „Docker CE“, die Docker und Docker Compose enthält.
2. Fügen Sie Ihren SSH-Schlüssel hinzu.
3. Folgen Sie [Mit Docker Compose installieren](docker-compose.md). Die Ports 25 und 465 sind gesperrt, verwenden Sie 587 für die E-Mails.

Quellen (auf Englisch): [Anwendung Docker CE](https://docs.hetzner.com/cloud/apps/list/docker-ce), [häufige Fragen](https://docs.hetzner.com/cloud/servers/faq/).

## Ungeeignete Hosting-Angebote

- Scalingo: Die Dateien werden [beim Neustart gelöscht](https://doc.scalingo.com/platform/app/filesystem).
- Clever Cloud im Docker-Modus: [weder Compose noch Dateispeicher](https://www.clever.cloud/developers/doc/deploy/applications/docker/).
