# Konfiguration

Die Datei `.env` neben `compose.yaml` enthält die zum Start nötigen Einstellungen. Übernehmen Sie Änderungen mit `docker compose up -d`. Wirkung haben nur die Variablen, die `compose.yaml` an die Anwendung weitergibt. Die übrigen Einstellungen (Organisation, Zeitzone, E-Mail-Server, Zwei-Faktor-Authentifizierung, Aufbewahrung der Daten, Sicherungen) werden in der Anwendung im Menü Einstellungen vorgenommen.

## Unverzichtbar

| Variable | Standard | Aufgabe |
| --- | --- | --- |
| `CLE_SECRETE` | keiner (Pflicht) | Geheimnis der Anwendung, mindestens 50 Zeichen |
| `BASE_MDP` | keiner (Pflicht) | Passwort der Datenbank, mindestens 16 Zeichen |
| `URL_PUBLIQUE` | `http://localhost:8000` | Adresse der Seite, in E-Mails und QR-Codes verwendet; nur ihre Domain wird akzeptiert |

Bewahren Sie eine Kopie von `CLE_SECRETE` an einem sicheren Ort auf, getrennt von den Sicherungen: Diese enthalten sie nicht, und sie ist nützlich, um [auf einem neuen Server wiederherzustellen](sauvegardes.md#auf-einem-neuen-server). Sie verschlüsselt die Geheimnisse der Zwei-Faktor-Authentifizierung sowie das Passwort des E-Mail-Servers, die Zugänge zu den Speicherorten der Sicherungen und den Geheimsatz der Sicherungen, die in den Einstellungen gespeichert sind. Geht sie verloren oder wird geändert, werden alle Benutzer abgemeldet, und diese Geheimnisse müssen neu eingegeben werden.

## Sicherungen

| Variable | Standard | Aufgabe |
| --- | --- | --- |
| `DOSSIER_HOTE_SAUVEGARDES` | leer (Volume `sauvegardes`) | [Ordner des Servers](sauvegardes.md#ordner-des-servers) für die Sicherungen; Pfad, der mit `/` oder `./` beginnt |

## Erster Start

| Variable | Standard | Aufgabe |
| --- | --- | --- |
| `JETON_INSTALLATION` | leer | Zugangscode, den der [Installationsassistent](docker-compose.md) verlangt. Leer: Die Anwendung berechnet einen und zeigt ihn in `docker compose logs app` an |

## Akzeptierte Domain

Die Anwendung antwortet nur auf Anfragen an die Domain von `URL_PUBLIQUE`. Jeder andere Name, auch `localhost` oder die IP-Adresse des Servers, erhält einen Fehler 400, außer wenn `URL_PUBLIQUE` ihn nennt. Öffnen Sie mit dem Standardwert `http://localhost:8000` und nicht `http://127.0.0.1:8000`.

## Netzwerk und HTTPS

| Variable | Standard | Aufgabe |
| --- | --- | --- |
| `ECOUTE` | `127.0.0.1:8000` | Adresse und Port, auf denen die Anwendung auf dem Server lauscht |
| `COMPOSE_PROFILES` | leer | `https`: startet den mitgelieferten HTTPS-Proxy |
| `DOMAINE` | `localhost` | Domainname des mitgelieferten Proxys, identisch mit dem von `URL_PUBLIQUE` |
| `PROXYS_DE_CONFIANCE` | 1, wenn `URL_PUBLIQUE` https ist, sonst 0 | Zahl der Proxys vor der Anwendung |
| `HSTS` | aus | Dauer in Sekunden, während der der Browser nur HTTPS akzeptiert |
| `REDIRIGER_HTTPS` | aus | `1`: Die Anwendung leitet HTTP auf HTTPS um (mit dem mitgelieferten Proxy unnötig) |
| `CSP` | blockierend | `signaler`: Die Inhaltsrichtlinie meldet nur in der Konsole des Browsers. Nur für den Fall, dass eine Seite nicht mehr funktioniert, und als Fehler zu melden. `appliquer` hat keine Wirkung |

`HSTS` und `REDIRIGER_HTTPS` wirken nur, wenn `URL_PUBLIQUE` mit `https://` beginnt. Beginnen Sie mit `HSTS=3600`, denn Browser, die den Header erhalten haben, behalten ihn für die angegebene Dauer. Bei automatischem HTTPS schreibt der Generator `HSTS=31536000` (ein Jahr).

Lassen Sie `ECOUTE` auf `127.0.0.1`. Mit einer anderen Adresse ist der Port der Anwendung von außen erreichbar, und ein Besucher kann seine IP-Adresse fälschen. Beschränken Sie diesen Port dann mit einer Firewall auf Ihren Proxy oder setzen Sie ohne Proxy `PROXYS_DE_CONFIANCE=0`.

## Aus der 0.1 übernommene Variablen

`SMTP_HOTE`, `SMTP_PORT`, `SMTP_UTILISATEUR`, `SMTP_MDP`, `SMTP_EXPEDITEUR` und `FUSEAU` werden beim ersten Start einmalig in die Datenbank kopiert und danach ignoriert. Der Generator fragt weder nach dem E-Mail-Server noch nach der Zeitzone. Enthält Ihre `.env` diese Variablen schon, werden sie bei der [Aktualisierung](mise-a-jour.md) übernommen. Der E-Mail-Server wird unter Einstellungen › E-Mail-Server eingestellt, die Zeitzone unter Einstellungen › Sprache und Kalender. `compose.yaml` gibt diese Variablen während der 0.2.0 noch weiter.

## Eingabe der Werte

Der Generator schreibt die Werte in Anführungszeichen und maskiert `\`, `"` und `$` mit einem umgekehrten Schrägstrich. Bei der Eingabe von Hand setzen Sie jeden Wert, der `$` oder `#` enthält, in einfache Anführungszeichen.

*Automatische Übersetzung, Korrekturen sind willkommen.*
