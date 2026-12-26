# Gesangsprogramm eines Gottesdienstes

*Automatische Übersetzung, Korrekturen willkommen.*

Auf der Seite eines Gottesdienstes öffnet **Zusammenstellen** das Programm, ohne die Seite zu verlassen. Dafür braucht man das Recht „Programme zusammenstellen“ oder bei diesem Gottesdienst eine Stelle, deren Dienst „stellt das Programm seiner Gottesdienste zusammen“ (standardmäßig der Chorleiter, unter Dienste einstellbar).

## Zusammenstellen

- Die Suche in einer Zeile schlägt nur die Gesänge dieses Teils vor, zuerst diejenigen, die eine Sammlung für die Feier des Tages vorsieht, dann die der liturgischen Zeit. Die Eingabe einiger Buchstaben filtert diese Gesänge; „Alles anzeigen“ öffnet das ganze Repertoire.
- Die vorgeschlagenen Gesänge erscheinen in der Form „Kürzel Nummer · Titel“, wenn sie einen Verweis haben.
- Mit dem Recht „Repertoire verwalten“ steht nach einer Eingabe am Ende der Liste ein Link zum Anlegen. Er öffnet das Datenblatt des neuen Gesangs in einem neuen Tab; das laufende Programm bleibt geöffnet.
- Der Teil „Benutzerdefiniert“ wird von Hand benannt und sucht im ganzen Repertoire.
- Der Griff oder die Pfeile ändern die Reihenfolge, „+“ fügt demselben Teil einen Gesang hinzu, das Kreuz entfernt die Zeile. Eine Zeile kann auch nur einen Text enthalten („Stille“).
- „Anderes Programm kopieren …“ ersetzt die angezeigten Zeilen. Vor dem Betätigen der Schaltfläche wird nichts gespeichert.

Die Suche erfasst auch die Liedtexte.

Um mehrere Gottesdienste nacheinander vorzubereiten, siehe [Programme vorbereiten](preparer-programmes.md).

## Dieselben Noten für zwei Teile

Dient eine Seite für zwei Gesänge, zum Beispiel Psalm und Ruf vor dem Evangelium, kann der zweite die Noten des ersten übernehmen. Wählen Sie in der Liste **Noten** der Zeile „Dieselben Noten wie „…““.

Diese Auswahl wird angeboten, wenn der Teil die Einstellung **übernimmt die Noten von** hat (unter **Aufbau der Gottesdienste**, beim Teil). Das Programm wählt sie vor, und Sie können sie in jeder Zeile ändern. Das PDF druckt die Seite nur einmal. Ebenso, wenn zwei Gesänge auf denselben Seiten einer Sammlung stehen.

Eine neue Installation verknüpft den Ruf vor dem Evangelium bereits mit dem Psalm. Nach einer Aktualisierung nehmen Sie diese Einstellung selbst vor.

## Außerhalb der Anwendung erstelltes Programm (PDF)

Wird das Programm in einer anderen Software vorbereitet, können die Personen, die Programme zusammenstellen, es als einzelnes PDF mit der Schaltfläche **PDF hochladen** beim Gottesdienst senden.

- Das PDF verdeckt das in der Anwendung eingegebene Programm. **PDF entfernen** löscht die Datei und zeigt wieder das eingegebene Programm.
- Es ist sofort nach dem Hochladen sichtbar, ohne Veröffentlichungsschritt.
- Angemeldete Personen mit Zugriff auf den Gottesdienst sehen es, ebenso die eingeteilten Externen über ihren Link, auch ohne Rechte an den Noten. Sonst sieht es niemand.
- **Programm ansehen (PDF)**, **Herunterladen**, **PDF ersetzen** und **PDF entfernen** finden Sie beim Gottesdienst.

## Veröffentlichung

Einen Entwurf sehen nur die Personen, die Programme zusammenstellen. Ist das Programm veröffentlicht, informiert jedes Speichern, das es ändert, die eingeteilten Personen. „Wieder in den Entwurf setzen“ blendet es für das Team bis zur nächsten Veröffentlichung aus; das Team wird darüber informiert, außer wenn diese Option unter Einstellungen, Repertoire, abgewählt ist. Hat inzwischen jemand anderes das Programm geändert, meldet die Anwendung das, bevor seine Arbeit überschrieben wird.

## Kopf des PDF

Der Kopf des Deckblatts und des Liedblatts wird unter Einstellungen › Repertoire im Feld für die Kopfzeile der Programme geändert. Eine Zeile des Feldes ergibt eine Zeile im PDF. Leeres Feld: der ursprüngliche Kopf.

| Variable | Ersetzt durch |
|---|---|
| `{logo}` | das Logo |
| `{equipe}` | den Namen des Dienstes und der Organisation |
| `{titre}` | den Gottesdienst |
| `{celebration}` | die Feier des Tages |
| `{date}` | Datum und Uhrzeit |
| `{lieu}` | den Ort |
| `{langues}` | die Sprachen des Gottesdienstes |
| `{livret}` | die Namen der Sammlungen, aus denen die Gesänge stammen |

Eine Zeile mit einer leeren Variable entfällt. Die unter „Deckblatt der Programme“ abgewählten Elemente werden aus dem Kopf entfernt.

Der ursprüngliche Kopf ist kompakt: das Logo, der Name des Dienstes und der Organisation, dann Datum, Ort und Sprachen in einer Zeile.

## Ein Programm exportieren

Ein Programm lässt sich nur exportieren (PDF, Liedblatt, Zeitraum), wenn der Gottesdienst veröffentlicht ist und das Programm mit mindestens einem Gesang veröffentlicht oder durch ein hochgeladenes PDF ersetzt ist. Ein Entwurf oder ein leeres Programm lässt sich nicht exportieren, gleich mit welchem Konto.

Fehlt nur die Veröffentlichung des Gottesdienstes, weist seine Seite die Personen darauf hin, die Programme zusammenstellen oder die Planung veröffentlichen.

## Meine Noten (PDF)

Jede erwartete Person kann eine einzige Datei öffnen und herunterladen: ein Deckblatt mit dem Inhaltsverzeichnis, dann ihre Noten in der Reihenfolge. Für jeden Gesang wird ihre persönliche Ausgabe genommen, sonst die ihrem Dienst bei diesem Gottesdienst vorbehaltene, sonst die im Programm gewählte. Ein Gesang ohne Noten steht mit einem Vermerk im Inhaltsverzeichnis. Die Nummern im Inhaltsverzeichnis sind die Seiten der Datei und stehen oben rechts auf jeder Notenseite. Das Inhaltsverzeichnis behält den Verweis auf die Sammlung („Kürzel Nummer“), wenn es ihn gibt.

Die Schaltfläche „Noten (PDF)“ erzeugt die einfache Fassung ohne zusätzliche Leerseiten. Drei weitere Schaltflächen stehen zur Verfügung.

Für den Broschürendruck optimiert
: Dieselbe Datei, aber eine Notenausgabe von zwei oder mehr Seiten beginnt links auf einer Doppelseite, notfalls nach einer nicht nummerierten Leerseite. Die Reihenfolge des Programms bleibt erhalten.

Nur Programm
: Das Deckblatt ohne Noten, sichtbar für alle, die das Programm sehen.

Liedblatt
: Das Programm vorne, mit Titeln, Verweisen und Notizen, dann die Liedtexte. Siehe [Liedblatt](#liedblatt).

## Liedblatt

Die erste Seite zeigt das Programm. Die folgenden Seiten bringen die Liedtexte, in der Reihenfolge des Programms. Ein zweimal eingesetzter Gesang wird nur einmal gedruckt. Ein Gesang ohne Text steht nur im Programm.

Die Liedtexte sind den Personen vorbehalten, die die Noten des Gottesdienstes herunterladen können. Die anderen erhalten das Blatt nur mit dem Programm.

Die Liedtexte werden so gedruckt, wie sie im Datenblatt des Gesangs stehen, auch die [aus einem PDF ausgelesenen](repertoire.md#liedtexte), die noch nicht gegengelesen sind. Lesen Sie sie vor dem Drucken.

Zwei Einstellungen stehen unter Einstellungen › Repertoire:

- „Liedtexte auf das Liedblatt drucken“, standardmäßig angehakt. Ist es abgewählt, enthält das Blatt nur das Programm.
- Das Format des Liedblatts: A4 quer als Broschüre gefaltet (Standard), A4 hoch oder A5 hoch.

In der Broschüre stehen zwei A5-Seiten auf jeder Seite eines A4-Blattes im Querformat. Drucken Sie beidseitig. Bei mehreren Blättern behalten Sie die Reihenfolge und falten Sie sie zusammen.

## Lesungen

Bei Gottesdienstarten, deren Standardprogramm das verlangt, stehen die Stellenangaben der Lesungen über dem Programm. Sie werden von Hand eingegeben.

## Lesungen von AELF

Auf der Seite eines Gottesdienstes oder seines Programms zeigt die Schaltfläche **Lesungen** die Texte der Messe oder des Stundengebets des Tages. Sie erscheint, wenn bei der Gottesdienstart das Feld **AELF-Gottesdienst** ausgefüllt ist.

- Die Anwendung wählt die Feier nach der Uhrzeit und der Feier des Gottesdienstes. Über die Reiter lässt sie sich wechseln. Sind mehrere Tage oder mehrere Messen möglich, bittet sie Sie zu wählen.
- Die Texte werden beim Aufruf von der Website von AELF gelesen. Sie werden weder gespeichert noch in die PDF-Dateien übernommen und tragen den Vermerk „Liturgische Texte © AELF, Paris“. Sie sind auf Französisch.
- Man muss mit einem Konto angemeldet sein. Die privaten Links der Externen zeigen sie nicht an.
- Die Region (standardmäßig Frankreich) wird unter Einstellungen › Sprache und Kalender eingestellt.
- AELF veröffentlicht seine Texte etwa zehn Monate im Voraus.

## Programme eines Zeitraums

Auf der Seite der Planung fasst **Programme (PDF)** die Programme eines Zeitraums ohne die Noten in einer Datei zusammen. Vorgeschlagen werden die Daten der angezeigten Woche oder des angezeigten Monats.

Drei Filter verkleinern die Datei:

- **Gottesdienste**: eine Gruppe oder eine Gottesdienstart;
- **Nur Sonntage und Feste**;
- **Nur die, die mich betreffen**: die Gottesdienste, bei denen Sie eine Stelle haben.

Auf der Startseite öffnet **Meine Programme (PDF)** dieselbe Seite mit diesem letzten Filter angehakt.

Die Datei enthält die Gottesdienste, die Sie einzeln öffnen können, ohne die abgesagten. Als PDF hochgeladene Programme werden unverändert übernommen. Können Gottesdienste des Zeitraums nicht übernommen werden (nicht veröffentlicht oder ohne veröffentlichtes Programm mit Gesängen), führt die Anwendung sie vor dem Herunterladen auf; klicken Sie erneut auf **Herunterladen**, um die Datei zu erhalten.

Der Zeitraum umfasst höchstens 366 Tage. Die darin enthaltenen hochgeladenen PDF-Dateien dürfen zusammen nicht größer als 200 MB sein.

## Externe

Über ihren Zugangslink sieht eine externe Person das veröffentlichte Programm ihrer Gottesdienste (eingeklappt, „Gesänge ansehen“ öffnet es), öffnet ihre Noten und sieht Namen und Dienste des übrigen Teams, ohne Kontaktdaten. Ein Programm in Vorbereitung zeigt „Nicht veröffentlicht“. Hat sie eine Stelle, die das Programm zusammenstellt, kann sie es auch bis zum Ende des Gottesdienstes ändern. Diese Befugnis hat jede Person, die den Link besitzt; er kann widerrufen werden und läuft ab.
