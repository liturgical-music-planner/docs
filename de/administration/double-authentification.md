# Zwei-Faktor-Authentifizierung

Jeder Benutzer kann sie unter **Mein Profil › Zwei-Faktor-Authentifizierung** aktivieren.

## Verfahren

Nach dem Passwort wird ein Code verlangt. Er kommt von einer App zum Erzeugen von Codes (QR-Code oder Schlüssel) oder per E-Mail, wenn die Instanz E-Mails verschickt. Eines, das andere oder beide können aktiv sein, und zur Anmeldung genügt ein Code. Ist die App aktiv, wird nicht von selbst eine E-Mail gesendet; die Schaltfläche „Code per E-Mail erhalten“ sendet eine, wenn auch E-Mail aktiv ist.

Die E-Mail enthält auch einen Link, der im selben Browser zu öffnen ist. Bei der Anmeldung füllt er den Code vorab aus. Beim Hinzufügen dieses Verfahrens führt er zu einer Seite, die erst nach einem Klick auf „Zur Anwendung“ etwas bestätigt, mit dem Kästchen, 30 Tage lang auf diesem Gerät nicht nach einem Code zu fragen.

## Hinzufügen, entfernen, ersetzen

Jedes Verfahren wird einzeln hinzugefügt und entfernt, und die App kann ersetzt werden (neues Telefon). Hinzufügen, Entfernen, Ersetzen und Neuerzeugen der Codes verlangen das aktuelle Passwort. Wird das letzte Verfahren entfernt, ist die Zwei-Faktor-Authentifizierung deaktiviert, außer wenn sie verpflichtend ist.

Jedes Verfahren zeigt an, seit wann es aktiviert ist, außer denen, die vor der Speicherung der Daten aktiviert wurden. Die App kann einen freiwilligen Namen erhalten (40 Zeichen), der auf dieser Seite änderbar ist und beim Entfernen oder Telefonwechsel gelöscht wird.

Bei jeder Aktivierung, jedem Hinzufügen, Entfernen, Ersetzen, Neuerzeugen der Codes oder Entfernen durch einen Administrator erhält die Person eine Warn-E-Mail ohne Code und ohne Geheimnis, wenn die Instanz E-Mails verschickt. Das Aktivieren, Hinzufügen oder Ersetzen eines Verfahrens und „Meine Geräte vergessen“ beenden ihre anderen Sitzungen; die laufende Sitzung bleibt offen.

## Notfallcodes und gemerkte Geräte

- Das Sicherheitspaket umfasst zehn Notfallcodes zur einmaligen Verwendung, die nur einmal bei der Aktivierung oder beim Neuerzeugen angezeigt werden. Drucken Sie sie aus. Die Schaltfläche „Kopieren“ kopiert einen Code je Zeile, sonst nichts; die Codes sind nicht nummeriert.
- Bei der Anmeldung bietet „Ich habe keinen Zugang zu diesem Verfahren“ das andere aktive Verfahren an, dann die Notfallcodes, die vorher nirgends erwähnt werden.
- Das Kästchen „Dieses Gerät 30 Tage merken“ erspart 30 Tage lang den Code. „Meine Geräte vergessen“ hebt das auf und beendet die anderen Sitzungen, ebenso jede Passwortänderung oder das Hinzufügen eines Verfahrens. Diese Schaltfläche entzieht dem Konto auch die [verbundenen Assistenten](assistants.md).

## Pflicht

Sie wird unter Einstellungen › Sicherheit eingestellt (niemand, Administratoren, alle). Die betroffenen Personen sehen 14 Tage lang, ab ihrer ersten angesehenen Seite, eine Erinnerung; danach ist nur noch die Aktivierung zugänglich. Externe sind nicht betroffen.

Ein Administrator, für den die Pflicht gilt, muss die App haben und kann sie nicht entfernen. E-Mail allein genügt nicht, kann aber hinzukommen: Ein Administrator, der nur E-Mail hat, meldet sich noch mit E-Mail-Code an und hat nach Ablauf der Frist nur noch Zugriff auf die Seite zum Hinzufügen der App. Für andere Konten genügt das eine oder das andere Verfahren. Ohne Pflicht behält ein Administrator die Wahl.

## Änderung der E-Mail-Adresse

Um die Adresse eines Kontos zu ändern, das seine Codes per E-Mail erhält, braucht man auch das Recht „Rechte zuweisen“. Um Ihre eigene zu ändern, entfernen Sie zuerst das Verfahren E-Mail, nachdem Sie die App hinzugefügt haben, falls es das einzige ist.

## Sperre und Wiederherstellung

- Nach 10 falschen Codes wird das Konto 5 Minuten gesperrt, unabhängig von der Sitzung. Die Sperre wird protokolliert.
- Nach 30 abgelehnten Codes innerhalb von 24 Stunden wird das Konto 24 Stunden gesperrt. Die Person erhält bei der ersten Sperre eine E-Mail. „Passwort vergessen“ (neues Passwort) hebt die Sperre auf.
- Hat die Person keinen Zugriff mehr auf ihr Konto, klickt ein Administrator (Recht „Rechte zuweisen“) unter Benutzer auf „Zwei-Faktor-Authentifizierung entfernen“ und sendet dann einen neuen Zugangslink.
- Für den letzten Administrator führen Sie auf dem Server folgenden Befehl aus, der das Konto auch zum Administrator macht: `docker compose exec app python manage.py create_admin adresse --remove-two-factor`.

*Automatische Übersetzung, Korrekturen sind willkommen.*
