# Verbundene Assistenten (MCP)

*Automatische Übersetzung, Korrekturen willkommen.*

Über den Konnektor kann ein Assistent mit künstlicher Intelligenz, zum Beispiel Claude oder ChatGPT, die Anwendung einsehen und, wenn Sie es erlauben, ändern. Er verwendet das Protokoll MCP (*Model Context Protocol*), mit dem ein Assistent an eine Anwendung angeschlossen wird.

```{warning}
Der Konnektor übermittelt Daten an einen externen Dienst und kann deren Änderung ermöglichen. Machen Sie eine [Sicherung](../installation/sauvegardes.md), bevor Sie das Schreiben erlauben.

- Der Assistent liest alles, was das Konto sieht, das ihn zulässt, Namen eingeschlossen. Was er liest, geht an seinen Anbieter, zu dessen Bedingungen.
- Er kann sich irren oder einer in einem Text versteckten Anweisung folgen.
- Mit Schreibrecht kann er in wenigen Sekunden viele Einträge ändern oder löschen.
```

Der Konnektor ist auch in den stabilen Versionen verfügbar. Er ist standardmäßig ausgeschaltet und Administratoren vorbehalten.

## Aktivieren

1. Öffnen Sie Einstellungen › **Verbundene Assistenten (MCP)**.
2. Haken Sie „Den Konnektor für Assistenten (MCP) aktivieren“ an.
3. Das Schreiben wird getrennt eingestellt, mit „Das Schreiben durch Assistenten erlauben“. Lassen Sie es abgewählt für einen Assistenten, der nur lesen soll.
4. Speichern Sie. Die Seite zeigt die **Adresse für den Assistenten**: die Adresse Ihrer Instanz, gefolgt von `/mcp`.

## Claude oder ChatGPT anschließen

1. Fügen Sie im Assistenten einen MCP-Konnektor hinzu und fügen Sie die Adresse ein. Wo diese Einstellung liegt, hängt vom Assistenten und von Ihrem Abonnement ab: Sehen Sie in seiner Dokumentation nach.
2. Der Assistent öffnet Ihre Anwendung. Melden Sie sich mit einem Administratorkonto an.
3. Die Seite **Einen Assistenten zulassen** nennt den Namen der Anwendung, die den Zugriff verlangt, und die Rücksprungadresse. Den Namen gibt die Anwendung selbst an, er wird nicht geprüft. Stimmen Sie nur zu, wenn Sie diese Anfrage gerade selbst gestartet haben.
4. Verlangt der Assistent auch das Schreiben, erscheint das Kästchen „Auch das Schreiben erlauben“. Es ist nicht angehakt. Schreiben ist nur möglich, wenn es auch in den Einstellungen erlaubt ist.
5. Klicken Sie auf „Zulassen“.

Die Anwendung verwendet OAuth: Sie kopieren weder ein Passwort noch ein Token in den Assistenten.

Ein Online-Assistent muss Ihre Instanz über das Internet erreichen können. Der Zugriff wird verweigert, solange das Konto noch die verpflichtende Zwei-Faktor-Authentifizierung aktivieren oder der Nutzung seiner Daten zustimmen muss.

## Was der Assistent kann

Er handelt im Namen des Kontos, das ihn zugelassen hat, mit dessen Rechten. Um eine Serie von Gottesdiensten anzulegen, muss er ein Enddatum oder eine Zahl von Gottesdiensten angeben.

| Bereich | Lesen | Mit Schreibrecht |
|---|---|---|
| Repertoire | Gesänge suchen und ansehen. | Einen Gesang anlegen, ändern, archivieren, löschen. |
| Sammlungen | Sammlungen und ihr Inhaltsverzeichnis ansehen, die Seiten des PDF lesen. | Eine Sammlung anlegen, ändern, löschen; ihr Inhaltsverzeichnis ergänzen und korrigieren. |
| Planung | Gottesdienste, Stellen und Freiwillige sehen; Personen vorschlagen; die Vorschau einer Einteilung oder Löschung zeigen. | Gottesdienste anlegen, ändern, absagen, veröffentlichen, löschen; einteilen; einem Freiwilligen antworten. |
| Programme | Ein Programm ansehen, Gesänge vorschlagen, vorgeschlagene Noten auflisten. | Ein Programm zusammenstellen und veröffentlichen; auf vorgeschlagene Noten antworten. |
| Orgeln | Orgeln, Reservierungen und Anfragen sehen. | Reservieren, ändern, stornieren; auf eine Anfrage antworten. |

Die betroffenen Personen werden benachrichtigt, wie wenn Sie in der Anwendung handeln. Die Veröffentlichung von Gottesdiensten lässt sich nicht rückgängig machen. Beantwortet ein Assistent eine Orgelanfrage, wird keine E-Mail gesendet: Benachrichtigen Sie eine anfragende Person ohne Konto selbst.

## Was er nicht kann

- Eine PDF-Datei senden: Noten und Sammlungen werden in der Anwendung hochgeladen.
- Konten, Rollen oder Einstellungen verwalten.
- Das Repertoire exportieren oder importieren.

## Das Inhaltsverzeichnis einer Sammlung erfassen

1. Legen Sie in der Anwendung die Sammlung an oder öffnen Sie sie, dann laden Sie über „Bearbeiten“ ihr PDF hoch.
2. Lassen Sie den Assistenten mit Schreibrecht zu.
3. Bitten Sie ihn, das Inhaltsverzeichnis dieser Sammlung zu ergänzen. Er liest die Seiten in Gruppen von höchstens 4 und fügt die Zeilen in Blöcken von höchstens 30 hinzu.
4. Lesen Sie das Inhaltsverzeichnis gegen. Der Text einer eingescannten Seite wird automatisch erkannt und kann Fehler enthalten. Die Seitenzahlen des Inhaltsverzeichnisses sind die des PDF, nicht die gedruckten Nummern.

## Einen Zugriff entziehen

- **Mein Profil › Zugelassene Assistenten**: „Zugriff entziehen“. Jeder Administrator sieht dort seine eigenen.
- Ein Passwortwechsel oder ein Klick auf „[Meine Geräte vergessen](double-authentification.md)“ entfernt alle Assistenten des Kontos. Ebenso das Deaktivieren des Kontos oder der Entzug des Administratorstatus.
- Das Abwählen von „Den Konnektor für Assistenten (MCP) aktivieren“ entzieht allen die Zulassung.
- Nach einer [Wiederherstellung](../installation/sauvegardes.md) müssen die Assistenten erneut zugelassen werden.

Zulassungen, Entzüge und jeder Schreibvorgang werden im [Protokoll](journal.md) vermerkt.
