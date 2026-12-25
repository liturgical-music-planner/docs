# Aktualisierung

1. Lesen Sie die [Neuigkeiten](../nouveautes.md) der Zielversion.
2. Erstellen Sie eine Sicherung mit `docker compose exec -T app python manage.py backup`. Die [Sicherungen](sauvegardes.md) müssen unter Einstellungen › Sicherungen eingerichtet sein. Notieren Sie den angezeigten Dateinamen und die aktuelle Versionsnummer.
3. Ändern Sie in `compose.yaml` die Versionsnummer des Images (Zeile `image: ghcr.io/liturgical-music-planner/lmp:…`).
4. Laden Sie das Image herunter und starten Sie neu:

```
docker compose pull
docker compose up -d
```

Die Datenbank wird beim Start migriert. Prüfen Sie danach Einstellungen › Übersicht.

## Von 0.1 auf 0.2.0 wechseln

> 0.2.0: Die Befehle haben englische Namen; ändern Sie Ihre geplanten Aufgaben, die die alten Namen aufrufen.

| Alt | Neu |
| --- | --- |
| `sauvegarder` | `backup` |
| `--si-due` | `--if-due` |
| `--demarrage` | `--startup` |
| `--nouvelle-phrase` | `--new-passphrase` |
| `restaurer` | `restore` |
| `--emplacement` | `--destination` |
| `creer_responsable` | `create_admin` |
| `--prenom` | `--first-name` |
| `--nom` | `--last-name` |
| `--retirer-double-auth` | `--remove-two-factor` |
| `effacer_donnees` | `erase_data` |
| `doublons_email` | `duplicate_emails` |

Ersetzen Sie in Schritt 3 die gesamte Datei `compose.yaml` durch die der 0.2.0, nicht nur die Versionsnummer. Behalten Sie Ihre Datei `.env`: Ersetzen Sie sie nicht durch eine erzeugte Datei. Haben Sie `compose.yaml` geändert, übertragen Sie Ihre Änderungen.

- Die Variablen `SMTP_*` und `FUSEAU` werden beim ersten Start in die Datenbank kopiert und danach ignoriert. Prüfen Sie dann Einstellungen › E-Mail-Server und Einstellungen › Sprache und Kalender.
- Nur die Domain von `URL_PUBLIQUE` wird [akzeptiert](configuration.md#akzeptierte-domain). Eine Verbindung über `localhost`, die IP-Adresse oder einen anderen Namen ergibt einen Fehler 400. Prüfen Sie vor der Aktualisierung `URL_PUBLIQUE`, beim mitgelieferten Proxy `DOMAINE`, oder die [Weitergabe des Headers `Host`](proxy-https.md#eigener-proxy) durch Ihren Proxy.
- Die [Sicherungen](sauvegardes.md) laufen nun ohne Besuch. Das aktuelle Ziel wird zu einem Speicherort, ohne neue Eingabe. Eine alte `crontab`-Zeile `backup --if-due` ist überflüssig geworden.
- Der Dienst `app` hat eine Zustandsprüfung, sichtbar mit `docker compose ps`.
- Die Option [Gottesdienste in mehreren Sprachen](../administration/reglages.md#sprachen-der-gottesdienste) bleibt angehakt.
- Hat die Orgelverwaltung Reservierungen für einen eingetippten Namen erfasst, hält das automatische Löschen der Orgelanfragen an. Prüfen Sie die Liste „Demnächst zu löschen“ und aktivieren Sie es unter Einstellungen › Personenbezogene Daten erneut.
- Das Feld **AELF-Gottesdienst** wird für Gottesdienstarten ausgefüllt, deren Name mit messe, laudes, vêpres, complies … beginnt. Prüfen Sie es.
- Für Psalm und Ruf vor dem Evangelium stellen Sie beim Teil „übernimmt die Noten von“ ein.
- Der Server muss `api.aelf.org` (Lesungen und Kalender) und GitHub (Suche nach neuen Versionen) erreichen können.

## Zur vorherigen Version zurückkehren

Die alte Nummer wieder einzusetzen genügt nicht, der Aufbau der Datenbank kann sich geändert haben. Man muss auch die Sicherung aus Schritt 2 wiederherstellen; die seither eingegebenen Daten sind verloren. Setzen Sie die alte Nummer wieder in `compose.yaml` ein, dann:

```
docker compose pull
docker compose stop app
docker compose run --rm app python manage.py restore lmp-AAAAMMJJ-HHMMSS.sauvegarde
docker compose up -d
```

Der Befehl verlangt, `RESTAURER` einzutippen, dann den Geheimsatz (siehe [Wiederherstellen](sauvegardes.md#wiederherstellen)). Zeigt die Anwendung danach an, dass das Senden ausgesetzt ist, [nehmen Sie es wieder auf](sauvegardes.md#senden-wieder-aufnehmen).

*Automatische Übersetzung, Korrekturen sind willkommen.*
