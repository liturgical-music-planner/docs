# Befehle in der Befehlszeile

Diese Befehle werden auf dem Server in dem Ordner ausgeführt, der `compose.yaml` enthält. Die übliche Nutzung erfolgt in der Anwendung: Die Befehle dienen der Fehlerbehebung, der Wiederherstellung und Skripten.

Mit `docker compose exec app` läuft der Befehl in der gestarteten Anwendung. Mit `docker compose run --rm app` läuft er in einem vorübergehenden Container, der danach entfernt wird.

```{note}
Der Zugriff auf den Server gibt alle Rechte an der Anwendung. Beschränken Sie ihn auf vertrauenswürdige Personen.
```

| Befehl | Aufgabe |
| --- | --- |
| [`create_admin`](#create-admin) | ein Konto zum Administrator machen oder eines anlegen |
| [`backup`](#backup) | eine Sicherung erstellen |
| [`restore`](#restore) | die Sicherungen auflisten, eine wiederherstellen |
| [`erase_data`](#erase-data) | fällige personenbezogene Daten löschen |
| [`duplicate_emails`](#duplicate-emails) | doppelte E-Mail-Adressen auflisten |
| [`import_calendar`](#import-calendar) | den AELF-Kalender lesen |
| [`check_version`](#check-version) | nach einer neuen Version suchen |
| [`demo`](#demo) | eine Demonstrationsseite zurücksetzen |

(create-admin)=
## create_admin

Notlösung, wenn sich kein Administrator mehr anmelden kann. Das erste Konto wird mit dem [Installationsassistenten](docker-compose.md) angelegt.

```
docker compose exec app python manage.py create_admin prenom.nom@exemple.org
```

Ein bestehendes Konto wird Administrator und wieder aktiviert. Eine unbekannte Adresse legt das Konto an. Der Befehl zeigt einen 3 Tage gültigen Zugangslink an. Der Vorgang wird protokolliert. Der Installationsassistent öffnet sich nicht wieder.

| Option | Wirkung |
| --- | --- |
| `--first-name` | Vorname, nur beim Anlegen des Kontos verwendet |
| `--last-name` | Name, nur beim Anlegen des Kontos verwendet |
| `--remove-two-factor` | entfernt auch die Zwei-Faktor-Authentifizierung des Kontos |

Solange sich ein Administrator anmelden kann, verwenden Sie die Seite „Benutzer“.

(backup)=
## backup

Erstellt eine verschlüsselte Sicherung an jeden eingerichteten Speicherort und zeigt ihren Namen an. Richten Sie zuerst die [Sicherungen](sauvegardes.md) unter Einstellungen › Sicherungen ein.

```
docker compose exec -T app python manage.py backup
```

| Option | Wirkung |
| --- | --- |
| `--if-due` | sichert nur, wenn die eingestellte Häufigkeit es verlangt; die Anwendung ruft ihn selbst stündlich auf |
| `--startup` | dem Start der Anwendung vorbehalten: verwirft eine durch einen Abbruch unterbrochene Sicherung, ohne eine zu erstellen. Führen Sie ihn nicht von Hand aus |
| `--new-passphrase` | liest einen neuen Geheimsatz von der Standardeingabe, erstellt damit eine Sicherung und übernimmt ihn |

```{warning}
Mit `--new-passphrase` löscht jeder Speicherort seine alten Sicherungen, sobald er eine neue erhalten hat.
```

Verwenden Sie in der Anwendung „Jetzt sichern“ (Einstellungen › Sicherungen). Der Geheimsatz wird ebenfalls auf dieser Seite geändert.

(restore)=
## restore

Ohne Argument listet er die Sicherungen auf. Mit dem Namen einer Sicherung oder dem Pfad einer Datei ersetzt er die Datenbank und die hochgeladenen Dateien durch deren Inhalt.

```{warning}
Die Wiederherstellung ersetzt alle aktuellen Daten. Was seit der Sicherung eingegeben wurde, geht verloren. Halten Sie zuerst die Anwendung an und folgen Sie der [Anleitung zur Wiederherstellung](sauvegardes.md).
```

Da die Anwendung angehalten ist, verwenden Sie `run --rm` anstelle von `exec`, in einem Terminal und ohne die Option `-T`:

```
docker compose stop app
docker compose run --rm app python manage.py restore
docker compose run --rm app python manage.py restore lmp-AAAAMMJJ-HHMMSS.sauvegarde
docker compose up -d
```

Der Befehl verlangt, `RESTAURER` einzutippen, dann den Geheimsatz. Danach ist das Senden der Sicherungen [ausgesetzt](sauvegardes.md#senden-wieder-aufnehmen). Er führt auch `erase_data` aus.

| Option | Wirkung |
| --- | --- |
| `--destination` | Speicherort, von dem die Sicherung geholt wird: `local`, `nextcloud`, `webdav`, `kdrive`, `pcloud`, `s3`, `dropbox` oder `google` |

(erase-data)=
## erase_data

Löscht die personenbezogenen Daten, die die unter Einstellungen › Personenbezogene Daten festgelegten Fristen überschritten haben, und zeigt die Zahl der bearbeiteten Elemente an. Ohne Wirkung, solange die Vorschau auf dieser Seite nicht bestätigt ist.

```{warning}
Das Löschen ist endgültig.
```

```
docker compose exec app python manage.py erase_data
```

Keine eigenen Optionen. Die Anwendung führt ihn selbst einmal täglich beim ersten Besuch einer angemeldeten Person aus. Normalerweise müssen Sie ihn nicht ausführen.

(duplicate-emails)=
## duplicate_emails

Listet die E-Mail-Adressen auf, die bei mehreren Konten oder Externen stehen, mit den Namen. Ändert nichts. Zeigt nichts an, wenn es keine Dubletten gibt.

```
docker compose exec app python manage.py duplicate_emails
```

Keine eigenen Optionen. Die Seite „Externe“ zeigt dieselbe Warnung an.

(import-calendar)=
## import_calendar

Liest den AELF-Kalender, wenn ein Zeitraum angefordert wurde oder AELF neue Tage veröffentlicht hat. Ändert den Kalender nicht: Die Unterschiede warten in der Anwendung auf Ihre Zustimmung.

```
docker compose exec app python manage.py import_calendar
```

Keine eigenen Optionen. Die Anwendung führt ihn selbst stündlich aus. Normalerweise müssen Sie ihn nicht ausführen.

(check-version)=
## check_version

Sucht auf GitHub, ob eine neuere Version veröffentlicht ist, höchstens einmal täglich. Installiert nichts. Ohne Wirkung, wenn die Suche unter Einstellungen › Neue Versionen deaktiviert ist.

```
docker compose exec app python manage.py check_version
```

Keine eigenen Optionen. Die Anwendung führt ihn selbst stündlich aus. Normalerweise müssen Sie ihn nicht ausführen.

(demo)=
## demo

Einer Demonstrationsseite vorbehalten. Er erzeugt erfundene Daten neu, datiert bezogen auf den Tag der Ausführung.

```{warning}
Dieser Befehl löscht die gesamte Datenbank und die hochgeladenen Dateien. Führen Sie ihn nie auf Ihrer Instanz aus.
```

```
docker compose exec app python manage.py demo
```

Keine eigenen Optionen. Er verweigert die Ausführung, wenn die Einstellung `DEMO` nicht aktiviert ist oder die Datenbank ein Konto enthält, dessen Adresse nicht auf `@exemple.org` endet. Keine Seite der Anwendung ersetzt ihn.

*Automatische Übersetzung, Korrekturen sind willkommen.*
