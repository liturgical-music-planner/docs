# Wer darf was

Eine Rechtevorlage ist eine Zusammenstellung von Rechten und Diensten. Jedes Konto hat eigene Rechte: Wird eine Vorlage zugewiesen, werden sie auf das Konto kopiert, die Verbindung zur Vorlage bleibt erhalten; danach können sie Person für Person ergänzt oder eingeschränkt werden. Die Änderung einer Vorlage ändert kein Konto ohne ausdrückliche Aufforderung (siehe weiter unten).

## Name und Vorname

Sie sind Pflichtangaben. Der Installationsassistent fragt sie beim ersten Administrator ab. Ein mit `create_admin` ohne die Optionen `--first-name` und `--last-name` angelegtes Konto hat leere Felder und muss sie bei der Anmeldung ausfüllen, bevor es auf den Rest zugreifen kann. Dasselbe gilt, wenn Name oder Vorname noch „Nom“ oder „Prénom“ lauten. Nur Abmeldung, Zwei-Faktor-Authentifizierung und Logo bleiben zugänglich.

## Administrator

Das Kästchen „Administrator: alle Rechte“ auf der Seite Rechte gibt den gesamten Rechtekatalog, unabhängig von den eigenen Rechten des Kontos. Nur ein Administrator kann einen weiteren ernennen oder die Rechte eines Administrators sehen und ändern. Der letzte aktive Administrator kann weder entfernt noch deaktiviert werden. Die Rechte können anderen Konten weiterhin einzeln zugewiesen werden.

Die Pflicht zur Zwei-Faktor-Authentifizierung für „Administratoren“ betrifft nur Konten mit diesem Kästchen, und nur ein Administrator kann die Einstellung „Zwei-Faktor-Authentifizierung verpflichtend für“ ändern. Wird ein Administrator ernannt, verlieren die bereits an dieses Konto gesendeten Zugangslinks ihre Gültigkeit.

## Rechte zuweisen

Auf der Seite **Rechte** einer Person sind die angehakten Kästchen ihre Rechte. Die Wahl einer Vorlage hakt die Rechte an, die sie gibt; vor „Speichern“ wird nichts gespeichert. Die Vermerke zum Hinzugefügten und „entfernt“ zeigen Abweichungen von ihren Vorlagen, und eine spätere Änderung einer Vorlage ändert das Konto nicht. „Alle anhaken“ wirkt auf eine Kategorie oder auf alles.

| Ausgangsvorlage | Was sie erlaubt |
|---|---|
| Technischer Administrator | Konten, Protokoll, Einstellungen der Instanz. |
| Kapellmeister | Alles außer den Einstellungen der Instanz. |
| Organist, Kantor | Die veröffentlichte Planung sehen, sich melden, Noten ansehen. Der Organist kann außerdem die Orgeln sehen und reservieren und ein Problem melden. |
| Orgelverwaltung | Datenblätter der Orgeln, Reservierungen, Anfragen, Wartung, Meldungen. |

Ohne jedes Recht sieht eine Person ihre Startseite, ihre Benachrichtigungen, ihre Abwesenheiten und die veröffentlichten Gottesdienste, bei denen sie eingeteilt ist.
