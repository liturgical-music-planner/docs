# Mit Docker Compose installieren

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

## 3. Dem Installationsassistenten folgen

Öffnen Sie die in `URL_PUBLIQUE` angegebene Adresse. Nur diese Domain wird [akzeptiert](configuration.md#akzeptierte-domain). Solange kein Konto existiert, führt jede Seite zum Assistenten.

Er verlangt zuerst den Installationscode: den Wert von `JETON_INSTALLATION` in `.env` (der Generator erzeugt und zeigt ihn) oder, wenn er leer ist, den Code, den folgender Befehl anzeigt:

```
docker compose logs app
```

Schritte:

1. Administratorkonto, das alle Rechte hat;
2. Name der Organisation und Zeitzone;
3. E-Mail-Server, freiwillig. „Verbindung testen“ und „Test senden“ prüfen die Eingabe, wie unter Einstellungen › E-Mail-Server;
4. Liturgischer Kalender, freiwillig: den Grundkalender importieren und ihn [täglich mit AELF vergleichen](../utilisation/calendrier-liturgique.md#mit-aelf-vergleichen);
5. Ende.

Nach dem Anlegen des Kontos antwortet der Assistent jeder anderen Person mit 404. Unterbrechen Sie ihn, nehmen Sie die restlichen Einstellungen im Menü Einstellungen vor.

## 4. Prüfen

Melden Sie sich an und öffnen Sie Einstellungen › Übersicht. Jede Warnung hat ihre [Erklärungsseite](../verifications/index.md). Die Schaltfläche „Versand testen“ probiert die E-Mail und das Ziel der Sicherungen aus. Richten Sie anschließend die [Sicherungen](sauvegardes.md) ein.

## Kein Administrator mehr erreichbar

Als Notlösung macht der auf dem Server ausgeführte Befehl [`create_admin`](commandes.md#create_admin) ein Konto zum Administrator oder legt eines an.
