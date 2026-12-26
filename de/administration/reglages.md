# Einstellungen der Instanz

Die Seite **Einstellungen** zeigt eine Karte je Rubrik. „Übersicht“ steht oben. Die anderen Karten sind gruppiert: Anwendung, Module, Personen und Daten, Versand, Wartung. Die Administratoren haben außerdem oben die Karte „Einrichtungsassistenten erneut starten“.

Klicken Sie auf eine Karte, um ihre Seite zu öffnen. Das Feld „Eine Einstellung suchen“ findet eine Rubrik oder eine Einstellung nach ihrem Namen oder verwandten Wörtern und führt zu ihrer Seite.

Für jede Rubrik gilt ein Recht: Man kann jemandem „Identität“ anvertrauen, ohne ihm den Rest zu öffnen. „Sprache und Kalender“, „Personen und Bestätigungen“, „E-Mails“, „Personenbezogene Daten“, „Sicherheit“, „Protokoll und Fehlersuche“ und „Neue Versionen“ teilen dasselbe Recht. Die Administratoren haben zusätzlich „Übersicht“, „[Konfigurationsassistent](#konfigurationsassistent)“, „E-Mail-Server“ und „Sicherungen“.

| Rubrik | Inhalt |
|---|---|
| Identität | Name, Name des Dienstes, Logo, Symbol des Reiters, oberer Teil des Menüs, oberer Teil der Anmeldeseite (bei Bedarf abweichend), Farben. |
| Sprache und Kalender | Sprache der Anwendung, Wochenbeginn neuer Konten, Zeitzone, Sprachen der Gottesdienste, AELF-Region und Kalendervergleich. |
| Personen und Bestätigungen | Reihenfolge der Personen (Name oder Vorname), „Schreiben an“, Aktionen mit Rückfrage. |
| Planung | Einteilungsmodus, mehrere Stellen je Person, Belastungsregeln, Fristen für Dringlichkeit und Erinnerungen, Gültigkeit der Links der Externen (standardmäßig 90 Tage). |
| Repertoire | Aufbewahrung der letzten Noten eines bereits gesungenen Gesangs, Höchstgröße eines PDF (standardmäßig 500 MB, höchstens 1 000), Format des Liedblatts (standardmäßig A4 quer als Broschüre gefaltet, A4 oder A5 hoch), gedruckte Liedtexte auf dem Liedblatt (standardmäßig aktiviert), Import der Lesungsstellen, Benachrichtigung des Teams, wenn ein Programm wieder Entwurf wird, Inhalt des Deckblatts, [Kopf der Programme](../utilisation/programmes.md#kopf-des-pdf), [Deckblatt der eigenen Sammlungen](../utilisation/repertoire.md#deckblatt). |
| Orgeln | Direkte oder zu bestätigende Reservierung (getrennt für Benutzer und Externe), Überschneidungen, Zeit vor und nach einem Gottesdienst (standardmäßig 20 und 0 Minuten), Vorlauf der Wartungserinnerungen (30 Tage). |
| E-Mails | Layout, Fußzeile, Texte und Versand der E-Mails. |
| Personenbezogene Daten | Rechtliche Seiten, Einwilligung, Aufbewahrungsdauern. |
| Sicherheit | Verpflichtende Zwei-Faktor-Authentifizierung. |
| Protokoll und Fehlersuche | Stufe des Protokolls, Aufbewahrungsdauer jeder Stufe, Debug-Kopie der E-Mails. |
| Neue Versionen | Suche nach neuen Versionen und angekündigte Versionen. |

Nur ein Administrator kann die Sprache der Anwendung, die Zeitzone, die verpflichtende Zwei-Faktor-Authentifizierung und die Einstellungen zu neuen Versionen ändern.

## Konfigurationsassistent

Der Konfigurationsassistent stellt nacheinander Fragen und bereitet dann die Einstellungen und einen Teil der Inhalte vor. Er ist Administratoren vorbehalten. Öffnen Sie ihn über die Karte „Einrichtungsassistenten erneut starten“ in den Einstellungen oder am Ende der [Installation](../installation/docker-compose.md). Sie können ihn jederzeit erneut starten.

Die Fragen betreffen:

- den Namen, das Logo und die Farbe;
- die Orte, die Stellen, die üblichen Gottesdienste und die Zahl der Personen je Gottesdienst;
- die Einteilungen, die Belastungsgrenzen, die Erinnerungen, die Externen und die Minderjährigen;
- die Vorbereitung der Gesänge, die Orgeln und den liturgischen Kalender;
- den E-Mail-Server und die Sicherungen;
- den Kontakt für personenbezogene Daten, die Aufbewahrungsdauern und das Impressum.

„Überspringen“ lässt eine Frage unbeantwortet. „Zurück“ führt zur vorherigen Frage. „Beginnen“ startet neu, ohne die früheren Antworten.

Der letzte Bildschirm führt die Änderungen auf. **Vor „Anwenden“ wird nichts gespeichert**, außer beim E-Mail-Server und bei den Sicherungen: Diese beiden Bildschirme führen zu ihrer Seite der Einstellungen, wo sofort gespeichert wird.

Der Assistent löscht nichts. Orte und Stellen können umbenannt oder hinzugefügt werden.

Die üblichen Gottesdienste legen die fehlenden Gottesdienstarten an. Die Planung wird nur vorbereitet, wenn Sie das mit „Auch den Plan vorbereiten“ verlangen: 4, 13, 26 oder 52 Wochen, als Entwurf. Bereits vorhandene Gottesdienste werden nicht verdoppelt.

Die Aufbewahrungsdauern löschen nichts, solange das Löschen nicht unter Einstellungen › Personenbezogene Daten bestätigt wurde.

## Identität

Das Logo ist ein PNG-, JPEG- oder WebP-Bild von höchstens 1 MB, sichtbar schon auf der Anmeldeseite. Es wird bei den hochgeladenen Dateien und nicht in der Datenbank gespeichert; die [Sicherungen](../installation/sauvegardes.md) enthalten es.

Das Symbol des Reiters, das der Browser neben dem Seitentitel anzeigt, kann durch ein PNG-, JPEG- oder WebP-Bild von höchstens 1 MB ersetzt werden, am besten quadratisch. SVG- und .ico-Dateien werden abgelehnt. „Zum Standardsymbol zurückkehren“ entfernt es. Das Symbol der Anwendung auf dem Startbildschirm des Telefons ändert sich nicht.

Das Feld für Name und Dienst wird über dem Namen der Organisation („Dienst // Organisation“) im Menü, in den E-Mails und in den PDF-Dateien angezeigt. Es ist standardmäßig leer.

## Personen und Bestätigungen

Wer eine Seite mit nicht gespeicherten Änderungen verlässt, wird in der gesamten Anwendung um Bestätigung gebeten. Beim Schließen des Reiters und beim Zurückgehen erscheint die Frage des Browsers. „Abbrechen“ in einem Formular verwirft ohne Rückfrage.

Eine Aktion, deren Rückfrage abgewählt ist, wird beim Klick ausgeführt. Manche Löschungen fragen immer nach: ein Team leeren, mehrere Termine einer Serie, die Gottesdienste einer Art, eine Notenausgabe, eine Sammlung oder eine Zeile ihres Inhaltsverzeichnisses löschen.

## Sprache und Kalender

Die Zeitzone gilt für die angezeigten und per E-Mail gesendeten Uhrzeiten. Nach einer Änderung werden bereits eingegebene Gottesdienste verschoben angezeigt.

Jede Person kann in ihrem Profil ihren Wochenbeginn (Montag oder Sonntag) ändern.

### Sprache der Anwendung

Die Anwendung gibt es auf Französisch, Italienisch, Spanisch, Englisch, Deutsch und Niederländisch. Der Administrator wählt die „Sprache der Anwendung“ im Installationsassistenten und danach unter Einstellungen › Sprache und Kalender. Jede Person kann unter [Mein Profil](../utilisation/menu.md) eine andere wählen.

Die ohne Anmeldung geöffneten Seiten, darunter die privaten Links, richten sich nach der Sprache des Browsers. Kennt die Anwendung diese nicht, verwendet sie die vom Administrator eingestellte Sprache. Benachrichtigungen und E-Mails werden in der Sprache des Empfängers versendet.

Bei der Installation werden die Teile, die Dienste, die Gottesdienstarten, die Rechtevorlagen und der Kalender in der gewählten Sprache angelegt. Ein späterer Sprachwechsel benennt sie nicht um. Eine bereits installierte Instanz behält ihre Namen.

Die Texte von AELF bleiben auf Französisch. Die Übersetzungen sind automatisch erstellt, Korrekturen sind willkommen.

### Sprachen der Gottesdienste

Mit dem Kästchen „Gottesdienste in mehreren Sprachen“ lassen sich die Sprachen jedes Gottesdienstes und jeder Gottesdienstart wählen. Ist es nicht angehakt (so bei einer neuen Installation), werden die Sprachen weder abgefragt noch angezeigt, und jeder neue Gottesdienst erhält die darunter gewählte „Sprache der Gottesdienste“. Bereits eingetragene Sprachen bleiben erhalten. Wenn Sie das Kästchen anhaken, erhalten die Gottesdienstarten ohne Sprache diese Sprache. Das Repertoire ist nicht betroffen. Nach einer Aktualisierung ist das Kästchen angehakt.

### AELF

Die **Region des AELF-Kalenders** (standardmäßig Frankreich) wird für die [Lesungen](../utilisation/programmes.md#lesungen-von-aelf) und den [liturgischen Kalender](../utilisation/calendrier-liturgique.md#mit-aelf-vergleichen) verwendet. Der tägliche Vergleich des Kalenders mit AELF ist standardmäßig angehakt.

## Sicherheit

Die Zwei-Faktor-Authentifizierung kann freiwillig oder verpflichtend sein. Siehe [Zwei-Faktor-Authentifizierung](double-authentification.md).

## Neue Versionen

Die Anwendung prüft einmal täglich in der öffentlichen Versionsliste auf GitHub, ob eine neue Version erschienen ist, ohne Daten der Instanz zu senden. Entfernen Sie das Häkchen bei „täglich prüfen, ob eine neue Version erschienen ist“, um das abzustellen.

„Angekündigte Versionen“ (Stable, Beta oder Alpha) ändert nur die angekündigten Versionen und die zu kopierenden Befehle in der Übersicht. Nichts wird von selbst installiert. Beta und Alpha dienen zum Testen.

## Planung

### Einteilungsmodus

| Modus | Ablauf |
|---|---|
| Direkte Einteilung | Die eingeteilte Person gilt als anwesend. |
| Zu bestätigen | Sie antwortet von der Startseite oder der Seite des Gottesdienstes aus. |
| Freiwilligkeit | Sie meldet sich, und eine verantwortliche Person wählt aus. |

Im Freiwilligkeitsmodus kann eine verantwortliche Person auch jemanden einteilen, der sich nicht gemeldet hat; diese Person muss dann bestätigen. Bei jeder Meldung (Seite des Gottesdienstes oder Karte „Ausstehende Meldungen“ der Startseite) teilt **Annehmen** die Person ein, bestätigt, und benachrichtigt sie. **Ablehnen** zieht die Meldung zurück, ohne sie zu benachrichtigen. Nach einem Moduswechsel bleiben die vorhandenen Meldungen bestehen und können angenommen, abgelehnt oder zurückgezogen werden, aber außerhalb der Freiwilligkeit kann keine hinzukommen.

Ein Moduswechsel ändert bestehende Einteilungen nicht. Nach dem Wechsel zur direkten Einteilung bleiben erwartete Antworten erwartet, und neue Einteilungen sind sofort bestätigt.

### Dringlichkeit und Erinnerungen

Drei Fristen, in Tagen vor dem Gottesdienst, bestimmen die Dringlichkeit: zu besetzende Stellen (7), Entwürfe (14), erwartete Antworten (3). Der Wert 0 schaltet die Meldung ab. Die Startseite zeigt Dringendes in Rot. Ist die Option angehakt, wird außerdem einmal je Gottesdienst eine Benachrichtigung an die Verantwortlichen für Stellen und Entwürfe und an die Person für ihre Antwort gesendet. Sie wird beim ersten Besuch des Tages erzeugt, gleich wer die Seite besucht.

## E-Mails

Erforderlich ist das Recht „Allgemeine Einstellungen ändern“. Alle E-Mails (die sechs zur Orgel und die zum Konto: Zugangslink, Passwort vergessen, Bestätigungscode, Warnung zur Zwei-Faktor-Authentifizierung) verwenden dasselbe HTML-Layout mit einer Textfassung. Schlägt das Layout fehl, geht die E-Mail als reiner Text raus, und der Vorfall wird in den Logs vermerkt, ohne Link, Code oder Adresse.

Die Konto-E-Mails haben keinen änderbaren Text und werden immer gesendet. Ihre Schaltfläche öffnet den Link, der auch darunter und in der Textfassung im Klartext steht.

### Layout

Die gemeinsamen Einstellungen sind Akzentfarbe (leer: die der Instanz), Hintergrund, Position und Größe des Logos (oder kein Logo), Breite, Stil der Schaltfläche (gefüllt oder umrandet, abgerundet oder nicht) und eine Farbe je Orgel-E-Mail (standardmäßig: angenommen grün, geändert orange, abgelehnt oder storniert rot). Diese Farbe ist die des Streifens neben der Zusammenfassung, der obere Streifen behält die Akzentfarbe. Der Text bleibt auf der Farbe lesbar, und der Stand steht immer ausgeschrieben da. „Ursprüngliches Layout wiederherstellen“ löscht nach einer Rückfrage diese Einstellungen und die Fußzeile, nicht aber die Texte.

Die Fußzeile (standardmäßig leer) besteht aus einem kurzen Text und bis zu fünf Links (Beschriftung, Adresse mit https, http oder mailto, freiwillig ein Bild). Alles wird als Text angezeigt, nie als HTML.

Die Bilder-Mediathek, über einen Link auf dieser Seite erreichbar, nimmt PNG, JPEG und GIF bis 2 MB und höchstens 4 000 Pixel an, deren Inhalt geprüft wird (nie SVG), und speichert sie als PNG mit höchstens 600 Pixeln. Ein von der Fußzeile verwendetes Bild kann nicht gelöscht werden. Die Bilder werden an die E-Mail angehängt, nie von einer externen Adresse geladen, und sind wie das Logo in den Sicherungen enthalten.

### Vorschau und Test

„Vorschau“, für jede E-Mail und für eine Konto-E-Mail verfügbar, zeigt die aktuelle Eingabe ohne zu speichern in einem abgeschotteten Rahmen (keine Skripte, Bilder als `data:`, strenger Sicherheits-Header). „Mir einen Test senden“ sendet diese Eingabe mit Beispieldaten nur an die Adresse des angemeldeten Kontos (5 Tests je 10 Minuten). Diese Schaltfläche fehlt, wenn die Instanz keine E-Mails verschickt.

### Aktionen

Die E-Mails eines Moduls werden in einer eingeklappten Gruppe je Modul eingestellt (derzeit: Orgeln).

- „Diese E-Mail senden“: nicht angehakt, wird nichts und auch keine zugehörige Vorlage gesendet, und die Verwaltung wird gebeten, selbst zu benachrichtigen.
- „Vor dem Senden nachfragen“ (angenommen, gekürzt, abgelehnt): Nach „Annehmen“ oder „Ablehnen“ bietet eine Seite, ohne das Schreiben anzuzeigen und auch ohne JavaScript, „Entscheiden und E-Mail senden“, „Entscheiden ohne zu senden“ (die Verwaltung wird gebeten, selbst zu benachrichtigen) oder „Abbrechen“ (es wird nichts entschieden) an.

Standardmäßig wird alles ohne Nachfrage gesendet.

### Freies HTML

Erforderlich ist das Recht „Freies HTML der E-Mails schreiben“, das nur Administratoren haben. Ohne dieses Recht wird das Feld weder angezeigt noch ist es änderbar: Ein gesendeter Wert wird ignoriert, und das Zurücksetzen des Layouts behält das freie HTML.

Das HTML ersetzt das visuelle Layout und die Fußzeile aller E-Mails. Der Platzhalter `{contenu}` erhält den Text der E-Mail mit seinen Kästen und seiner Schaltfläche. Er darf nur einmal vorkommen, in einem Text und nicht in einem Attribut.

Das HTML wird beim Speichern geprüft (`verifier_html`, Standardbibliothek):

- höchstens 20 000 Zeichen;
- erlaubte Tags: Tabellen, div, span, p, br, hr, a, b, strong, i, em, u, small, center, h1 bis h4, Listen;
- erlaubte Attribute: style, class, Tabellenlayout, `href` mit https, http oder mailto;
- abgelehnt: script, iframe, object, embed, form, style, link, meta, base, img (keine Bilder), `on…`-Handler, `javascript:` und `data:`, `url(` in einem Stil, Kommentare, fehlerhafte Tags.

Die Prüfung wird bei jedem Versand wiederholt. Ist das HTML ungültig oder schlägt seine Darstellung fehl, geht die E-Mail mit dem visuellen Layout raus (Fehler in den Logs vermerkt), und als reiner Text, falls auch dieses fehlschlägt. Die abgeschottete Vorschau gibt das freie HTML mit demselben Sicherheits-Header wieder. Jede Änderung wird protokolliert.

## E-Mail-Server

Nur für Administratoren. Ohne Server wird keine E-Mail gesendet.

| Feld | Inhalt |
|---|---|
| Server | Name des SMTP-Servers. Leer: kein Versand. |
| Port | Standardmäßig 587. 465 verwendet SSL; bei anderen Ports wird TLS aktiviert, wenn ein Benutzername oder ein Zertifikat einer Zertifizierungsstelle angegeben ist. |
| Benutzername | Freiwillig. |
| Passwort | Verschlüsselt in der Datenbank, wird nie wieder angezeigt. Leer: Das gespeicherte Passwort bleibt. Ändern sich Server oder Port, muss es neu eingegeben oder gelöscht werden. |
| Absender | Eine Adresse oder `Name <Adresse>`. Leer: der Benutzername, sonst `webmaster@localhost`. |
| Zertifikat der Zertifizierungsstelle | Freiwillig, im PEM-Format. Siehe unten. |

Füllen Sie **Zertifikat der Zertifizierungsstelle** nur aus, wenn eine interne Stelle das Zertifikat des Servers ausgestellt hat. Fügen Sie das Zertifikat dieser Stelle ein, von `-----BEGIN CERTIFICATE-----` bis `-----END CERTIFICATE-----`, ohne privaten Schlüssel. Es kommt zu den üblichen Stellen hinzu, nur für die E-Mails. Die Verbindung ist dann immer verschlüsselt, auch ohne Benutzername.

„Verbindung testen“ prüft mit der aktuellen Eingabe die Verbindung, die Anmeldung und ob der Server den Absender und Ihre Adresse annimmt. Es wird keine Nachricht gesendet. „Test senden“ sendet eine E-Mail an die Adresse des angemeldeten Kontos. Beide Schaltflächen speichern nichts und teilen die Begrenzung der Versuche mit „Versand testen“. Die drei Aktionen verlangen das Passwort des Kontos.

## Protokoll und Fehlersuche

Zu den Stufen und zur Aufbewahrung siehe [Protokoll](journal.md).

### Debug-Kopie

Diese Einstellung (Einstellungen › Protokoll und Fehlersuche) verlangt das Recht „Debug-Kopie der E-Mails einstellen“, das nur Administratoren haben. Die angegebene Adresse erhält die Orgel-E-Mails als Blindkopie, nie die Konto-E-Mails (Codes, Zugangslinks, Passwort vergessen). Sie ist standardmäßig leer. Ein Hinweisbalken weist in den Einstellungen auf die Kopie hin; jede Änderung der Adresse und jede Kopie werden protokolliert.

## Übersicht

Nur für Administratoren; dies ist die erste Karte der Einstellungen. Er führt die Warnungen zu Sicherheit und Konfiguration auf, von der schwersten zur leichtesten (Fehler, Warnung, Information): Debugging, geheimer Schlüssel und Passwort der Datenbank, HTTPS, öffentliche Adresse und Proxys, E-Mails, Zwei-Faktor-Authentifizierung und Zahl der Administratoren, Sicherungen und `pg_dump`, Migrationen, Ordner und Speicherplatz der Dateien, automatisches Löschen der Daten. Angezeigt werden nur erkannte Probleme, und jedes hat seine [Erklärungsseite](../verifications/index.md).

Der Abschnitt „Version der Anwendung“ zeigt die installierte Version. Gibt es eine neuere, zeigt er ihre Neuerungen und die zu kopierenden Befehle zum [Aktualisieren](../installation/mise-a-jour.md). Die Anwendung aktualisiert sich nie von selbst. Alpha- und Beta-Versionen werden nur einer Instanz angeboten, die bereits eine verwendet.

„Versand testen“ sendet eine Test-E-Mail an den angemeldeten Administrator und testet die Speicherorte der Sicherungen (5 Tests je 10 Minuten). Das bloße Anzeigen der Seite kontaktiert keinen Dienst.

## Verbundene Assistenten (MCP)

Seite nur für Administratoren, unter Wartung. Sie aktiviert den [Konnektor für Assistenten](assistants.md), der standardmäßig ausgeschaltet ist.

## Sicherungen

Nur für Administratoren. Hier fügt man einen oder mehrere Speicherorte hinzu (Ordner des Servers, Nextcloud, WebDAV), jeder vor dem Speichern getestet, dann den Geheimsatz. Die Häufigkeit ist für alle gleich, die Aufbewahrung wird je Speicherort eingestellt. Siehe [Sicherungen und Wiederherstellung](../installation/sauvegardes.md).

Der Geheimsatz wird nicht aufbewahrt. Ohne ihn sind die Sicherungen unlesbar: Notieren Sie ihn außerhalb des Servers und bewahren Sie auch `.env` auf. Jeder Schritt verlangt erneut das Passwort des Kontos. Wird der Geheimsatz neu erzeugt, werden alle alten Sicherungen gelöscht, sobald eine neue gelungen ist.

Die Seite zeigt je Speicherort den letzten Erfolg, den letzten Fehlschlag und die Liste der Sicherungen sowie die Schaltfläche „Jetzt sichern“. Die Sicherung läuft im Hintergrund: Laden Sie die Seite neu. Die Administratoren sehen einen Hinweisbalken, solange nichts eingerichtet ist, nach einem Fehlschlag oder wenn der letzte Erfolg älter ist als die Häufigkeit plus ein Tag. Ein Fehlschlag sendet ihnen außerdem eine Benachrichtigung und, wenn die Instanz E-Mails verschickt, eine E-Mail. Die [Wiederherstellung](../installation/sauvegardes.md) erfolgt über die Befehlszeile.

*Automatische Übersetzung, Korrekturen sind willkommen.*
