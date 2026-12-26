# Gottesdienste vorbereiten

Legen Sie zuerst die Orte, die Gottesdienstarten und die Dienste an, dann die Gottesdienste, und veröffentlichen Sie sie.

## 1. Orte, Gottesdienstarten und Dienste

Legen Sie die **Orte** an, dann die Arten unter **Aufbau der Gottesdienste**, Reiter **Gottesdienstarten**. Eine Art legt Dauer, Ort, standardmäßigen Bedarf und, wenn die Option [Gottesdienste in mehreren Sprachen](../administration/reglages.md#sprachen-der-gottesdienste) angehakt ist, die Sprachen fest. Ihr Feld **AELF-Gottesdienst** (Messe, Lesehore, Laudes, Terz, Sext, Non, Vesper, Komplet oder keiner) gibt an, welche Texte die Schaltfläche [„Lesungen“](programmes.md#lesungen-von-aelf) ihrer Gottesdienste anbietet. Seine Änderung ändert bestehende Gottesdienste nicht. Beim Anlegen einer Art legt „Neue Gruppe“ eine Gruppe an und führt dann zum Formular zurück. Was Sie schon eingegeben hatten, bleibt nicht erhalten: Legen Sie die Gruppe an, bevor Sie den Rest ausfüllen. Gleichwertige Gottesdienste (Prozession oder eucharistische Anbetung) können sich eine Art teilen; das Feld **Titel** des Gottesdienstes gibt an, um welchen es sich handelt.

Um zwei verwendete Arten zu vereinen, verschiebt **Übertragen** nach einer Rückfrage alle Gottesdienste der einen in die andere, ohne die Teams zu ändern. Die geleerte Art kann danach gelöscht werden.

Die **Gruppen** fassen mehrere Arten in einem Reiter der Planung zusammen. Fügen Sie einer Gruppe eine Art über die Schaltfläche „+“ der Gruppe hinzu, mit der Sie auch eine neue anlegen können, oder indem Sie sie mit der Maus hineinziehen.

### Bedarf je nach Tag

Auf dem Datenblatt einer Gottesdienstart beschränkt **Je nach Tag**, unter jeder Personenzahl, diese Zahl auf bestimmte Tage: „Sonntage“, „Sonntage und Hochfeste“, „Sonntage, Hochfeste und Feste“ oder „Werktags (außer Hochfesten und Festen)“. Sie können auch den Advent oder die Fastenzeit ausschließen und die **Anzahl an den anderen Tagen** angeben. Zum Beispiel: sonntags ein Organist, werktags keiner.

„Außer im Advent“ und „außer in der Fastenzeit“ gelten weder für Hochfeste noch für Feste. Die Karwoche zählt zur Fastenzeit.

Dieselben Auswahlmöglichkeiten gibt es für die [Teile des Standardprogramms](repertoire.md#teile-zeiten-und-standardprogramme).

Die Seite **Dienste** führt die Fähigkeiten auf (Organist, Kantor …). Ihre Reihenfolge ist die der Anzeige und wird mit dem Griff oder den Pfeiltasten geändert. Auf kleinen Bildschirmen zeigen die Schaltflächen zum Bearbeiten, Übertragen und Löschen nur ihr Symbol. Die ersten beiden bleiben sichtbar, wenn in der Monatsplanung der Platz fehlt. Eine neue Instanz enthält nur die Art „Messe“ und die Dienste „Vorsänger“ und „Organist“.

## 2. Dienste zuweisen

Haken Sie unter Benutzer oder Externe die Dienste jeder Person an. Ohne Dienst wird niemand zur Einteilung vorgeschlagen.

Ein Dienst kann andere einschließen. Schließt „Chorleiter“ den „Kantor“ ein, wird ein Chorleiter für Kantorenstellen vorgeschlagen, ein Kantor aber nicht zum Leiten, solange dieser Dienst nicht angehakt ist.

### Durch Rechtevorlagen zugewiesene Dienste

Das Feld „Zugewiesene Dienste“ einer Vorlage führt die Dienste auf, die sie mitbringt (standardmäßig trägt die Vorlage „Organist“ den gleichnamigen Dienst). Wird die Vorlage einem Konto zugewiesen, erhält es diese Dienste, die nötig sind, um sich zu melden. Hat ein Konto das Recht, sich zu melden, ohne den Dienst zu haben, weist die Seite des Gottesdienstes darauf hin.

Wird die Vorlage entfernt, entfallen nur die Dienste, die sie vergeben hatte und die keine andere Vorlage des Kontos trägt. Ein von Hand angehakter Dienst bleibt, und entfernt man von Hand einen durch eine Vorlage vergebenen Dienst, wird er von ihr gelöst.

Beim Ändern einer zugewiesenen Vorlage wird gefragt, ob sie „auf x Benutzer angewendet“ werden soll. Die eingeklappte Liste hat ein Kästchen je Person; Personen, deren Rechte von Hand angepasst wurden, sind gekennzeichnet und abgewählt. „Speichern und anwenden auf x“ überträgt nur die Änderungen (Rechte und Dienste) auf sie. „Speichern, ohne die Benutzer zu ändern“ gilt nur für künftige Zuweisungen. Um eine verwendete Vorlage aufzugeben, verschiebt **Übertragen** die Personen, Stellen und Gottesdienstarten auf eine andere und löscht sie dann.

## 3. Gottesdienste anlegen

**Neuer Gottesdienst** legt einen einzelnen oder wiederholten Gottesdienst an, höchstens für ein Jahr. Jedes Datum ist ein eigenständiger Gottesdienst.

Unter **Wiederholung** wählen Sie:

- **Einmal**;
- **Bestimmte Tage**: Haken Sie die Wochentage an oder verwenden Sie „Alle“ oder „Woche“ (Montag bis Samstag). „Alle“ legt den Abstand der Wochen fest;
- **Jeden Monat**: am selben Kalendertag, am selben Wochentag (der 2. Sonntag) oder am letzten.

Die Serie endet am Datum „Bis zum“ oder nach der angegebenen Zahl von Gottesdiensten. Bleibt „Bis zum“ leer, gilt das Datum ein Jahr nach dem ersten. Die Anwendung zeigt, wie viele Gottesdienste angelegt werden und welche Teile des Programms nur an bestimmten Tagen vorgesehen sind.

Für eine tägliche Messe genügt eine einzige Serie: Programm und Stellen jedes Datums folgen den Einstellungen der Art für diesen Tag.

In einer Serie von Messen wird am Karfreitag und am Karsamstag kein Gottesdienst angelegt, außer wenn Sie den Tag anhaken.

Die [Dauerzuteilungen](attribution.md#dauerzuteilungen) vergeben die freien Stellen der neuen Gottesdienste.

Die Werte der gewählten Art (Dauer, Personenbedarf, Standardprogramm) werden als Hinweistext angezeigt. Ein eingegebener Wert gilt für die ganze Serie; beim Standardprogramm haken Sie mindestens einen Teil an. Die Uhrzeit wird nie vorgeschlagen: Geben Sie sie ein. In der Planung öffnet das „+“ eines Feldes das Anlegen mit ausgefülltem Datum und Art.

Ist die Option „Gottesdienste in mehreren Sprachen“ nicht angehakt, werden die Sprachen weder abgefragt noch angezeigt. Ist sie angehakt, werden die **Sprachen** in der Liste der Schaltfläche „+ Sprachen“ angehakt, die eine Suche erlaubt; ohne Auswahl gelten die der Art. Ihre Kürzel folgen auf den Namen des Gottesdienstes, zum Beispiel „Messe (FR, IT)“. Die Planung zeigt sie nur an, wenn sie von denen der Art abweichen.

## Verbundene Orte

Auf dem Datenblatt eines Ortes bezeichnet **ein Ereignis hier belegt auch** die Orte, die gleichzeitig belegt werden, zum Beispiel eine zum Kirchenschiff offene Kapelle. Die Verbindung wirkt nur in eine Richtung: Für die Gegenrichtung haken Sie sie auch beim anderen Ort an. Verbindungen verketten sich nicht: Belegt A den Ort B und B den Ort C, belegt A nicht C.

Wird ein Gottesdienst angelegt, verschoben oder wiederhergestellt, während ein anderer zur selben Zeit denselben oder einen verbundenen Ort belegt, warnt die Anwendung, ohne zu blockieren. Die [Orgeln](orgues.md#belegung) berücksichtigen diese Verbindungen.

## 4. Veröffentlichen

**Veröffentlichen** Sie einen Zeitraum. Die Vorschau führt die betroffenen Gottesdienste, die zu besetzenden Stellen und die Personen auf, die informiert werden. Vor der Veröffentlichung sind die Gottesdienste Entwürfe, für Kantoren und Organisten unsichtbar, und niemand wird informiert.

Sind Programme des Zeitraums fertig (jeder Teil ausgefüllt), aber noch im Entwurf, erscheint das Kästchen „Auch … fertige Programme veröffentlichen“. Es ist nicht angehakt. Es zählt nur die Programme, die Sie zusammenstellen dürfen, auch die bereits veröffentlichter Gottesdienste. Es gilt für den gesamten gewählten Zeitraum.

## Ändern und löschen

- Die Änderung eines Gottesdienstes einer Serie betrifft nur ihn, außer wenn „Diese Änderungen auf die folgenden Termine der Serie übertragen“ angehakt ist; nur die geänderten Felder werden übertragen.
- Wird Datum oder Uhrzeit geändert, müssen die eingeteilten Personen neu bestätigen, außer im Modus „Direkte Einteilung“.
- Wird eine Stelle entfernt, wird die Person entfernt, die sie innehatte. Leere Stellen werden zuerst entfernt.
- **Löschen** gilt, von einem Gottesdienst aus, für dieses Datum, die folgenden oder die ganze Serie; von der Planung aus für alle Gottesdienste einer oder mehrerer Arten (Schaltfläche „Alle Arten“) in einem Zeitraum, mit einer zu prüfenden Liste. Das Löschen ist endgültig.
- Eine verwendete Art, ein verwendeter Dienst, Ort oder Externe kann nicht gelöscht, aber umbenannt werden.
- Wird ein Gottesdienst gleichzeitig geändert, gilt die letzte Speicherung.
