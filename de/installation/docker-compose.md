# Mit Docker Compose installieren

*Automatische Übersetzung, Korrekturen willkommen.*

## 1. Die Dateien vorbereiten

Öffnen Sie den [Generator](https://setup.liturgicalmusicplanner.org/). Die Dateien werden im Browser berechnet, es werden keine Daten gesendet.

| Feld | Aufgabe |
| --- | --- |
| Öffentliche Adresse | Adresse der Seite, ohne Pfad, zum Beispiel `https://lmp.exemple.org` |
| Automatisches HTTPS | aktiviert den mitgelieferten Proxy; die Adresse muss mit `https://` beginnen, ohne Port |
| Lauschadresse der Anwendung (erweiterte Einstellungen) | `adresse:port` auf dem Server, standardmäßig `127.0.0.1:8000` |

Klicken Sie auf die Schaltfläche zum Erzeugen der Dateien, laden Sie dann `compose.yaml` und `.env` herunter und legen Sie sie in denselben Ordner. Hat der Browser `.env` umbenannt, geben Sie ihr diesen Namen zurück.

`.env` enthält das Passwort der Datenbank (`BASE_MDP`) und den geheimen Schlüssel (`CLE_SECRETE`), zufällig erzeugt. Bewahren Sie eine Kopie an einem sicheren Ort auf. Ersetzen Sie diese beiden Werte bei einer bestehenden Instanz nie.

## 2. Starten

```
docker compose up -d
```

Die Datenbank wird beim Start angelegt.

### Konten der Datenbank

Bei einer neuen Installation verwendet die Anwendung das PostgreSQL-Konto `lmp` ohne Verwaltungsrechte. Um PostgreSQL zu verwalten:

```
docker compose exec base psql -U postgres
```

Das Konto `postgres` hat kein Passwort. Es ist nur aus dem Container `base` heraus nutzbar.

Eine Aktualisierung verlangt nichts und ändert die Konten einer bestehenden Installation nicht. Diese erhält das Konto ohne Verwaltungsrechte erst, wenn Sie [ihre Sicherung](sauvegardes.md#vom-browser-aus-auf-einer-neuen-instanz) auf einer neuen Installation wiederherstellen.

## 3. Dem Installationsassistenten folgen

Öffnen Sie die in `URL_PUBLIQUE` angegebene Adresse. Nur diese Domain wird [akzeptiert](configuration.md#akzeptierte-domain). Solange kein Konto existiert, führt jede Seite zum Assistenten.

Er verlangt zuerst den Installationscode: den Wert von `JETON_INSTALLATION` in `.env` (der Generator erzeugt und zeigt ihn) oder, wenn er leer ist, den Code, den folgender Befehl anzeigt:

```
docker compose logs app
```

```{warning}
Der Installationscode ist so viel wert wie ein Zugang zum Server. Geben Sie ihn nie weiter.
```

Der Assistent stellt eine Frage je Bildschirm. Zuerst bietet er „Neue Installation“ oder „[Eine Sicherung wiederherstellen](sauvegardes.md#vom-browser-aus-auf-einer-neuen-instanz)“ an, dann verlangt er den Code.

Bei einer neuen Installation fragt er danach:

1. Ihren Vor- und Nachnamen;
2. Ihre E-Mail-Adresse;
3. Ihr Passwort. In diesem Schritt wird das Administratorkonto angelegt, das alle Rechte hat;
4. den Namen der Organisation;
5. die Sprache;
6. die Zeitzone.

Auf dem letzten Bildschirm öffnet „Instanz einrichten“ den [Konfigurationsassistenten](../administration/reglages.md#konfigurationsassistent). „Später“ führt zur Startseite. Der E-Mail-Server und der liturgische Kalender werden im Konfigurationsassistenten oder in den Einstellungen festgelegt.

Nach dem Anlegen des Kontos antwortet der Assistent jeder anderen Person mit 404. Unterbrechen Sie ihn, nehmen Sie die restlichen Einstellungen im Menü Einstellungen vor.

## 4. Prüfen

Melden Sie sich an und öffnen Sie Einstellungen › Übersicht. Jede Warnung hat ihre [Erklärungsseite](../verifications/index.md). Die Schaltfläche „Versand testen“ probiert die E-Mail und das Ziel der Sicherungen aus. Richten Sie anschließend die [Sicherungen](sauvegardes.md) ein.

## Kein Administrator mehr erreichbar

Als Notlösung macht der auf dem Server ausgeführte Befehl [`create_admin`](commandes.md#create_admin) ein Konto zum Administrator oder legt eines an.
