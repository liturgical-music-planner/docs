# Neuigkeiten

Die Änderungen jeder Version stehen auf der
[Seite der Versionen](https://github.com/liturgical-music-planner/lmp/releases).

## 0.2.0

- Installationsassistent im Browser.
- E-Mail-Server und Zeitzone werden in der Anwendung eingestellt.
- Nur die Domain von `URL_PUBLIQUE` wird akzeptiert.
- Sicherungen an mehrere Speicherorte, Verbindung mit Nextcloud ohne Eingabe eines Passworts, Auslösen ohne Besuch, Ordner des Servers frei wählbar.
- Die Kontaktdaten einer angenommenen Orgelanfrage werden behalten, solange dieselbe E-Mail-Adresse reserviert.
- Der Hinweis „HSTS ausgeschaltet“ entfällt; „Automatisches Löschen nicht aktiviert“ wird zu einer Warnung.
- Die Sprachen der Gottesdienste sind jetzt eine Option.
- Ein Teil kann die Noten eines anderen übernehmen, zum Beispiel der Ruf vor dem Evangelium die Noten des Psalms.
- Ein außerhalb der Anwendung erstelltes Programm kann als PDF hochgeladen werden.
- AELF-Lesungen auf der Seite des Gottesdienstes.
- Liturgischer Kalender: Import mit Vorschau und Vergleich mit AELF.
- Prüfung auf neue Versionen, abschaltbar, mit den Befehlen zum Aktualisieren.
- Das automatische Löschen umfasst nun auch die von der Verwaltung eingegebenen Reservierungen, dazu die Schaltfläche „Diese anfragende Person löschen“.
- Anwendung auf Französisch, Italienisch, Spanisch, Englisch, Deutsch und Niederländisch (automatische Übersetzungen, Korrekturen willkommen).

### 0.2.0-alpha.13

- [Suche nach Gesängen über ihren Text](utilisation/repertoire.md) und Suche beim Tippen, um zwei Datenblätter [zusammenzuführen](utilisation/repertoire.md#gesänge).
- [Export des Repertoires](utilisation/repertoire.md#exportieren): „Alles exportieren“ und eingeklappte Filter.
- [Rollenvergabe](utilisation/attribution.md): Filter, direkte Wahl im Raster, Belastung als Balken, Ansicht „Nach Person“ nach Zeitfenstern; sie ersetzt das Zuteilen für mehrere Gottesdienste.
- [Dauerzuteilungen](utilisation/attribution.md#dauerzuteilungen).
- [Programme vorbereiten](utilisation/preparer-programmes.md): Ansichten Zusammenstellen, Liste und Übersicht, Auswahl im Kalender.
- Teile des Standardprogramms und [Stellen](utilisation/offices.md#bedarf-je-nach-tag) je nach Tag einstellbar.
- Überarbeitete [Wiederholung](utilisation/offices.md#3-gottesdienste-anlegen) eines Gottesdienstes.
- [Programme als PDF](utilisation/programmes.md#programme-eines-zeitraums): Filter und „Meine Programme“.
- [Seite einer Sammlung](utilisation/repertoire.md#seite-einer-sammlung), Einbände, [Anhänge](utilisation/repertoire.md#anhänge) und [Aktionen für mehrere Elemente](utilisation/repertoire.md#mehrere-elemente-auf-einmal-bearbeiten).
- [Verbundene Orte](utilisation/offices.md#verbundene-orte) und [Zeitleiste der Orgeln](utilisation/orgues.md#zeitleiste-je-orgel).
- [Verzeichnis](utilisation/annuaire.md): Jede Zeile öffnet ein Datenblatt.
- [Externe](utilisation/exterieurs.md#einen-eintrag-löschen): nur noch eine Schaltfläche „Löschen“.
- [Einstellungen](administration/reglages.md) neu gruppiert.
- [Gottesdienst anlegen](utilisation/offices.md#3-gottesdienste-anlegen): leere Uhrzeit und Serie von einem Jahr, wenn „Bis zum“ leer ist.
- Standardprogramm: [kein Gloria am 2. November und Kästchen für die Osteroktav](utilisation/repertoire.md#tage-eines-teils).
- [Rollenvergabe](utilisation/attribution.md): Ansicht „Nach Person“ nach Zeitfenstern, Belastung nur als Balken, Seite aus dem Menü entfernt.
- [Programme vorbereiten](utilisation/preparer-programmes.md): Kopieren auf die ähnlichen Gottesdienste des Tages, Noten in einem Fenster, Übersicht über eine Woche mit Gruppierung, übernommene Noten zählen als erfasst.
- [Veröffentlichen der Planung](utilisation/offices.md#4-veröffentlichen): Kästchen, um auch die fertigen Programme zu veröffentlichen.
- [Standardnoten](utilisation/repertoire.md#standardnoten), Feld „Messordinarium“, Anhänge aus der Liste entfernt, Einbände und (auf Wunsch) archivierte Gesänge im Export.
- [Orgeln](utilisation/orgues.md#überschneidungen): Hinweis, wenn an einem belegten Ort bereits eine Orgel reserviert ist.
- [Externe](utilisation/exterieurs.md#einen-eintrag-löschen): Schaltfläche „Freigeben“ vor dem Löschen.
- [„Meine Geräte vergessen“](administration/double-authentification.md) entfernt auch die verbundenen Assistenten.
- Karte „Einrichtungsassistenten erneut starten“ in den Einstellungen.
- [Verbundene Assistenten (MCP)](administration/assistants.md): auch in der stabilen Version verfügbar, standardmäßig ausgeschaltet, Administratoren vorbehalten.

### 0.2.0-alpha.12

- Bildschirm zur [Rollenvergabe](utilisation/attribution.md), als Raster oder nach Person, mit Warnungen und gesammeltem Versand der Hinweise.
- Seite [„Programme vorbereiten“](utilisation/preparer-programmes.md): drei Ansichten, vollständige Messe, Notizen der Besprechung, gemeinsame Veröffentlichung.
- Neue Installationen: Die Anwendung hat keine [Verwaltungsrechte mehr auf der Datenbank](installation/docker-compose.md#konten-der-datenbank).
- Seite [„Vor der Installation“](installation/avant-d-installer.md).
- Schwellen [„Kürzlich gesungen“ und „Gut bekannt“](utilisation/preparer-programmes.md#ein-programm-zusammenstellen) unter Einstellungen › Repertoire einstellbar (standardmäßig 8 Wochen und 5-mal).
- [Änderung der E-Mail-Adresse](administration/double-authentification.md#änderung-der-e-mail-adresse): Ein Hinweis geht an die alte Adresse, außer wenn ein Administrator die einer anderen Person ändert.
- [Lesungen](utilisation/programmes.md#lesungen-von-aelf): Bei der ersten Vesper steht in der Kopfzeile „Erste Vesper:“, gefolgt vom Namen des folgenden Tages.
- Schnellere Seiten.

### 0.2.0-alpha.11

- Feld [„Messe“](utilisation/repertoire.md#messordinarium) bei den Gesängen.
- [Liedtexte](utilisation/repertoire.md#liedtexte) in Fett und Kursiv; verbessertes Auslesen aus den Noten.
- [Liedblatt](utilisation/programmes.md#liedblatt) mit den Liedtexten, standardmäßig aktiviert.
- Gruppierte Gesangsliste; Kategorie, Sortierung und Gruppierung der Sammlungen.
- [Eigene Sammlungen](utilisation/repertoire.md#eigene-sammlungen), als einfaches PDF oder zum Drucken als Broschüre.
- Änderbarer [Kopf der Programme](utilisation/programmes.md#kopf-des-pdf) und [Programme eines Zeitraums](utilisation/programmes.md#programme-eines-zeitraums) in einem PDF.
- [Einstellungen](administration/reglages.md) als Karten geordnet, mit Suche.
- [Installation](installation/docker-compose.md) mit einer Frage je Bildschirm, mit Wiederherstellung einer Sicherung.
- [Konfigurationsassistent](administration/reglages.md#konfigurationsassistent).

### 0.2.0-alpha.10

- [Export des Repertoires](utilisation/repertoire.md) mit Filtern; Import mit Vorschau, Verlauf und Löschen eines Imports.
- Monatsplanung: Auswahl mehrerer Gottesdienste zum [Einteilen oder Löschen](utilisation/affecter.md) und Einteilen für eine ganze Serie.
- E-Mail-Server: Zertifikat einer internen Stelle und „Verbindung testen“.
- [MCP-Konnektor für Assistenten](administration/assistants.md), Administratoren vorbehalten.

Lesen Sie vor dem Aktualisieren [Von 0.1 auf 0.2.0 wechseln](installation/mise-a-jour.md).
