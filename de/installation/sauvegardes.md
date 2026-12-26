# Sicherungen und Wiederherstellung

Eine Sicherung enthält die Datenbank (ohne die Anmeldesitzungen) und die hochgeladenen Dateien, mit einem Geheimsatz verschlüsselt. Sie enthält nicht die Datei `.env`, die getrennt aufzubewahren ist.

```{warning}
Der Geheimsatz wird von der Anwendung nicht aufbewahrt. Ohne ihn sind die Sicherungen unlesbar. Notieren Sie ihn außerhalb des Servers.
```

## Einrichten

Unter Einstellungen › Sicherungen (Administratoren), Schaltfläche „Sicherungen einrichten“, dann „Speicherort hinzufügen“:

1. Wählen Sie den Speicherort.
2. Füllen Sie seine Felder aus. Die Anwendung schreibt eine Testdatei und löscht sie wieder; schlägt der Test fehl, wird nichts gespeichert.
3. Die Anwendung erzeugt den Geheimsatz und zeigt ihn nur einmal an: Kopieren Sie ihn, notieren Sie ihn außerhalb des Servers und haken Sie das Kästchen an. Es folgt die erste Sicherung. Dieser Satz ist einzig: Er gilt für alle Ihre Sicherungen, auch für später hinzugefügte Speicherorte.

| Speicherort | Anzugeben |
| --- | --- |
| Ordner des Servers | nur die Aufbewahrungsdauer |
| Nextcloud | die Adresse Ihrer Nextcloud; melden Sie sich dann auf ihrer Seite an und kehren Sie zurück, um zu bestätigen, dass Sie den Zugriff erlaubt haben |
| WebDAV | die Adresse des Ordners (er muss existieren), Benutzername und Passwort |
| kDrive (Infomaniak) | die Nummer des kDrive, der Ordner, Ihre E-Mail und ein App-Passwort |
| pCloud | die Region des Kontos, der Ordner, Ihre E-Mail und Ihr Passwort |
| S3-kompatibler Speicher | die Adresse des Dienstes, die Region, der Name des Buckets (er muss existieren), der Ordner, Zugriffsschlüssel und geheimer Schlüssel |
| Dropbox | der Schlüssel [Ihrer eigenen Dropbox-App](#dropbox), der Ordner, dann der von Dropbox angezeigte Code |
| Google Drive | die Client-ID und das Client-Geheimnis [Ihrer eigenen Google-App](#google-drive), der Ordner; melden Sie sich dann auf der Seite von Google an: Die Rückkehr erfolgt automatisch |

Sie können von jeder Art einen hinzufügen: Jede Sicherung wird an alle gesendet. Die Häufigkeit ist gemeinsam, die Aufbewahrungsdauer (0: alles behalten) wird je Speicherort eingestellt. Ein Fehlschlag bei einem verhindert die anderen nicht.

Bei Nextcloud, Dropbox und Google Drive wird kein Passwort dieser Dienste in der Anwendung eingegeben.

## Ordner der Sicherungen

Für Nextcloud, kDrive, pCloud, S3, Dropbox und Google Drive wird der Ordner `lmp-backup` vorgeschlagen. Sie können einen anderen wählen, auch mit Unterordnern (`musique/sauvegardes`); er wird angelegt, wenn er fehlt. Ein bereits eingerichteter Speicherort behält seinen Ordner.

Geben Sie jeder Installation einen eigenen Ordner: Zwei Installationen im selben Ordner löschen gegenseitig ihre Sicherungen. Enthält der gewählte Ordner schon Sicherungen oder dient er einer anderen Installation, bittet die Anwendung Sie, vor dem Speichern ein Kästchen anzuhaken. Haken Sie es nach einer Neuinstallation an, wenn der Ordner wirklich Ihrer ist.

Damit sie erkennbar ist, legt jede Installation in ihrem Online-Ordner eine kleine Datei `lmp-instance-….txt` ab. Behalten Sie sie. Ein vor dieser Version eingerichteter Speicherort erhält sie, wenn Sie ihn erneut speichern.

Während einer Sicherung kann ein bereits eingerichteter Speicherort weder geändert noch entfernt werden: Warten Sie, bis sie beendet ist.

## kDrive (Infomaniak)

Möglicherweise ist ein kostenpflichtiges kDrive-Angebot nötig (nicht bestätigt).

1. Erstellen Sie in Ihrem Infomaniak-Konto ein App-Passwort (Sicherheitsbereich des Kontos).
2. Öffnen Sie kDrive im Browser und notieren Sie die Nummer nach `/drive/` in der Adresszeile.
3. Fügen Sie unter Einstellungen › Sicherungen „kDrive (Infomaniak)“ hinzu: Nummer, Ordner, E-Mail, App-Passwort.

## pCloud

Möglicherweise ist ein kostenpflichtiges pCloud-Angebot nötig (nicht bestätigt).

1. Fügen Sie unter Einstellungen › Sicherungen „pCloud“ hinzu.
2. Wählen Sie die Region Ihres Kontos (Europa oder USA), dann den Ordner, Ihre E-Mail und Ihr pCloud-Passwort.

## S3-kompatibler Speicher

Für OVHcloud, Scaleway und andere S3-kompatible Anbieter.

1. Legen Sie beim Anbieter einen privaten Speicherbereich („bucket“) nur für die Sicherungen an. Aktivieren Sie weder die Versionierung noch die Dateisperre: Die alten Sicherungen würden nicht wirklich gelöscht.
2. Erstellen Sie einen Zugriffsschlüssel mit geheimem Schlüssel, mit dem Recht, in diesem Bereich aufzulisten, zu lesen, zu schreiben und zu löschen. Notieren Sie den geheimen Schlüssel: Er wird oft nur einmal angezeigt.
3. Notieren Sie die Adresse des Dienstes („endpoint“) ohne den Namen des Bereichs und die Region. Zum Beispiel `https://s3.gra.io.cloud.ovh.net` und `gra`, oder `https://s3.fr-par.scw.cloud` und `fr-par`.
4. Fügen Sie unter Einstellungen › Sicherungen „S3-kompatibler Speicher“ hinzu und füllen Sie die Felder aus.

Schlägt der Test fehl, sagt die Meldung, was zu korrigieren ist. Der geheime Schlüssel wird verschlüsselt gespeichert und nie wieder angezeigt.

## Dropbox

Jede Einrichtung erstellt ihre eigene Dropbox-App: Das ist kostenlos, und sie hat nur Zugriff auf einen eigenen Ordner, nicht auf den Rest Ihrer Dropbox. Die Seiten von Dropbox sind auf Englisch, und ihre Beschriftungen können sich ändern.

### Die Dropbox-App erstellen

1. Melden Sie sich bei dem Dropbox-Konto an, das die Sicherungen erhalten soll, öffnen Sie dann [dropbox.com/developers/apps](https://www.dropbox.com/developers/apps) und klicken Sie auf „Create app“.
2. Wählen Sie „Scoped access“, dann „App folder“ (nicht „Full Dropbox“).
3. Geben Sie der App einen Namen. Er muss bei Dropbox einmalig sein; so heißt auch der Ordner, der unter „Apps“ angelegt wird. Bestätigen Sie mit „Create app“.
4. Haken Sie im Reiter „Permissions“ `files.metadata.read`, `files.content.read` und `files.content.write` an und klicken Sie auf „Submit“. Tun Sie das, bevor Sie die App verbinden: Bei einer später angehakten Berechtigung müssen Sie sich erneut verbinden.
5. Prüfen Sie im Reiter „Settings“, dass „Allow public clients (Implicit Grant & PKCE)“ auf „Allow“ steht.
6. Kopieren Sie im selben Reiter „App key“. Verwenden Sie nicht „App secret“. Lassen Sie „Redirect URIs“ leer und die App im Modus „Development“.

### Verbinden

1. Fügen Sie unter Einstellungen › Sicherungen „Dropbox“ hinzu: Fügen Sie den App-Schlüssel ein, wählen Sie den Ordner, geben Sie Ihr Anmeldepasswort der Anwendung ein, dann „Weiter“.
2. Klicken Sie auf „Dropbox öffnen (neuer Tab)“, melden Sie sich beim selben Konto an und erlauben Sie den Zugriff der App.
3. Kopieren Sie den von Dropbox angezeigten Code, kehren Sie zur Einstellungsseite zurück, fügen Sie ihn ein und klicken Sie auf „Code bestätigen“.

Die Sicherungen landen in `Apps/Name Ihrer App/lmp-backup`. Prüfen Sie den freien Platz Ihres Dropbox-Kontos.

Gelöschte Dateien bleiben je nach Angebot noch eine Zeit lang unter den gelöschten Dateien von Dropbox.

Wird der Zugriff später verweigert, ändern Sie den Speicherort und haken Sie „Erneut mit Dropbox verbinden“ an. Wird der Speicherort entfernt, wird auch der Zugriff entzogen; die Dropbox-App und die Sicherungen bleiben, und Sie müssen sie selbst auf dropbox.com löschen, wenn Sie sie nicht mehr möchten.

## Google Drive

Jede Einrichtung erstellt ihre eigene Google-App: Das ist kostenlos, und sie sieht nur die Dateien, die sie selbst angelegt hat, nicht den Rest Ihres Google Drive. Rechnen Sie einmalig mit etwa fünfzehn Minuten. Die unten genannten Beschriftungen sind die der englischen Konsole; sie können sich ändern.

Google verlangt, dass die Adresse Ihrer Installation (`URL_PUBLIQUE`) https mit einem echten Domainnamen ist: Eine IP-Adresse oder ein interner Name wird abgelehnt.

### Die Google-App erstellen

1. Wählen Sie unter Einstellungen › Sicherungen „Google Drive“ und lassen Sie die Seite offen: Sie zeigt die Rückkehradresse, die in Schritt 6 zu kopieren ist. Sie sieht so aus: `https://musique.exemple.org/settings/backups/google/return/`.
2. Öffnen Sie [console.cloud.google.com](https://console.cloud.google.com/) und erstellen Sie ein Projekt („New project“) nur für diese Installation.
3. Öffnen Sie „APIs & Services“ › „Library“, suchen Sie „Google Drive API“ und klicken Sie auf „Enable“.
4. Öffnen Sie „Google Auth Platform“ (oder „OAuth consent screen“) und klicken Sie auf „Get started“: ein App-Name, Ihre E-Mail, dann „External“. Bei einem Google-Workspace-Konto Ihrer Einrichtung eignet sich auch „Internal“. Bietet Google „Personal“ an, ist diese Wahl endgültig und funktioniert nur mit dem Google-Konto, das das Projekt erstellt. In diesen beiden Fällen ist Schritt 5 unnötig.
5. Klicken Sie unter „Audience“ auf „Publish app“, um zu „In production“ zu wechseln. Im Modus „Testing“ läuft die Verbindung nach 7 Tagen ab, und die Sicherungen hören auf.
6. Klicken Sie unter „Clients“ auf „Create client“, Typ „Web application“. Fügen Sie unter „Authorized redirect URIs“ die Rückkehradresse hinzu, genau so kopiert. Bestätigen Sie.
7. Kopieren Sie die Client-ID („Client ID“) und das Client-Geheimnis („Client secret“). Google zeigt das Geheimnis unter Umständen nur einmal an.

Die Anwendung verlangt nur die Berechtigung `drive.file`, die Google als nicht sensibel einstuft.

### Verbinden

1. Fügen Sie auf der offen gelassenen Seite Client-ID und Client-Geheimnis ein, wählen Sie den Ordner, geben Sie Ihr Anmeldepasswort der Anwendung ein, dann „Weiter“.
2. Klicken Sie auf „Mit Google verbinden“, wählen Sie das Konto, das die Sicherungen erhalten soll, und akzeptieren Sie den Zugriff. Google kann warnen, dass die App nicht überprüft ist: Es ist Ihre eigene, Sie können fortfahren.
3. Sie kehren automatisch in die Anwendung zurück, die den Test durchführt und speichert.

| Meldung von Google | Was tun |
| --- | --- |
| `redirect_uri_mismatch` | die in Schritt 6 hinterlegte Rückkehradresse weicht ab: Kopieren Sie sie erneut und warten Sie dann einige Minuten |
| `access_denied` | die App ist im Modus „Testing“ geblieben: Wiederholen Sie Schritt 5 |
| `org_internal` | die App ist „Internal“ und dieses Konto gehört nicht zu Ihrer Einrichtung: Wechseln Sie das Konto oder wählen Sie „External“ |

Prüfen Sie den freien Platz des Google-Kontos: Er wird mit Gmail und Google Fotos geteilt.

Wird der Zugriff später verweigert, ändern Sie den Speicherort und haken Sie „Erneut mit Google verbinden“ an. Google entzieht den Zugriff auch, wenn er sechs Monate lang nicht genutzt wurde: Wählen Sie eine kürzere Häufigkeit.

Wird der Speicherort entfernt, wird dem gesamten Google-Projekt der Zugriff auf dieses Konto entzogen. Eine andere Installation, die dasselbe Projekt und dasselbe Konto verwendet, wäre also getrennt: Erstellen Sie je Installation ein Projekt. Die Sicherungen bleiben in Google Drive; löschen Sie sie selbst, wenn Sie sie nicht mehr möchten.

Behalten Sie das Google-Projekt: Eine andere Google-App sähe die bereits erstellten Sicherungen nicht. Sie könnten sie dennoch jederzeit von drive.google.com herunterladen und als Datei wiederherstellen.

## Geheimsatz wechseln

Unter Einstellungen › Sicherungen zeigt „Geheimsatz neu erzeugen“ einen neuen Satz an, der wie der erste zu notieren ist. Er ersetzt den alten für alle Speicherorte.

Nach einem Wechsel werden die alten Sicherungen jedes Speicherorts gelöscht, sobald er eine neue erhalten hat.

## Ordner des Servers

Standardmäßig liegen die Sicherungen im Docker-Volume `sauvegardes`. Um einen nur dafür bestimmten Ordner des Servers zu wählen, ergänzen Sie in `.env` (der [Generator](docker-compose.md) bietet das auch an):

```
DOSSIER_HOTE_SAUVEGARDES=/srv/lmp-sauvegardes
```

Erlauben Sie dann der Anwendung, darin zu schreiben (sonst schlägt der Test fehl), und starten Sie neu:

```
docker compose run --rm --no-deps -u root app chown app /sauvegardes
docker compose up -d
```

Bei einer bestehenden Instanz bleiben die bereits erstellten Sicherungen im Volume: Kopieren Sie sie vorher mit `docker compose cp app:/sauvegardes ./copie`.

Dieser Ordner schützt nicht vor einem Ausfall des Servers. Kopieren Sie seinen Inhalt anderswohin oder fügen Sie einen Speicherort auf einem anderen Server hinzu.

## Wann sie laufen

Die Anwendung prüft stündlich nach der eingestellten Häufigkeit, ob eine Sicherung fällig ist, auch ohne Besuche. Auf dem Server ist nichts zu planen.

Nach einem Fehlschlag wird der Speicherort nach 6 Stunden erneut versucht; die Administratoren werden höchstens einmal täglich informiert, in der Anwendung und, wenn E-Mails eingerichtet sind, per E-Mail.

Für eine sofortige Sicherung: „Jetzt sichern“ oder `docker compose exec -T app python manage.py backup`.

## Wiederherstellen

```{warning}
Stellen Sie nur Ihre eigenen Sicherungen wieder her: Ihr Inhalt ersetzt die gesamte Datenbank, einschließlich der Administratorkonten.
```

Die Wiederherstellung ersetzt die gesamte Datenbank und alle Dateien. Sie verlangt, `RESTAURER` einzutippen, dann den Geheimsatz: Führen Sie sie in einem Terminal aus, ohne die Option `-T`. Halten Sie genügend freien Platz auf dem Server bereit: Die Sicherung wird dort entpackt, während die alten Dateien noch aufbewahrt werden.

1. Halten Sie die Anwendung an und lassen Sie die Datenbank laufen: `docker compose stop app`
2. Listen Sie die Sicherungen auf: `docker compose run --rm app python manage.py restore`. Jede Zeile gibt an, wo sie sich befindet, zum Beispiel `lmp-AAAAMMJJ-HHMMSS.sauvegarde  (local, webdav)`.
3. Stellen Sie wieder her: `docker compose run --rm app python manage.py restore lmp-AAAAMMJJ-HHMMSS.sauvegarde`. Um zu wählen, woher, ergänzen Sie `--destination local`, `nextcloud`, `webdav`, `kdrive`, `pcloud`, `s3`, `dropbox` oder `google`.
4. Starten Sie neu: `docker compose up -d`
5. [Nehmen Sie das Senden](#senden-wieder-aufnehmen) der Sicherungen wieder auf.

Wird die Wiederherstellung unterbrochen, lassen Sie `app` angehalten und führen Sie den angezeigten Befehl erneut aus. Die früheren Dateien werden in einem Ordner `.restauration-anciens-…` aufbewahrt. Die von einem Speicherort geholte Sicherung wird, weiterhin verschlüsselt, in `.restauration-archive` aufbewahrt. Beide werden nach dem Erfolg gelöscht. Bis dahin wird keine Sicherung erstellt.

### Senden wieder aufnehmen

Nach einer Wiederherstellung, auch einer unterbrochenen, ist das Senden ausgesetzt: Es wird keine Sicherung erstellt oder gelöscht, und der Geheimsatz kann nicht geändert werden. Das Auflisten der Sicherungen und das Wiederherstellen bleiben möglich. Ein Hinweisbalken erinnert die Administratoren daran.

Speicherorte und Geheimsatz haben wieder den Stand des Datums der Sicherung. Prüfen Sie auf der echten Instanz die Speicherorte unter Einstellungen › Sicherungen, klicken Sie dann auf „Senden wieder aufnehmen“ und geben Sie Ihr Anmeldepasswort ein. Bei einer Testkopie [entfernen Sie sie](#auf-einer-testkopie).

## Vom Browser aus, auf einer neuen Instanz

Solange kein Konto existiert, bietet der [Installationsassistent](docker-compose.md) „Eine Sicherung wiederherstellen“ an. Er verlangt den Installationscode, die Datei `lmp-….sauvegarde` und den Geheimsatz.

- Übernehmen Sie zuerst den `CLE_SECRETE` aus der alten `.env`. Ohne ihn gehen die Passwörter der Dienste und die Zwei-Faktor-Authentifizierung per App verloren.
- Die Datei ist auf 2 GB begrenzt. Der Server muss mindestens das Vierfache ihrer Größe frei haben. Darüber hinaus verwenden Sie den [Befehl](#auf-einem-neuen-server).
- Der Ordner der hochgeladenen Dateien muss leer sein.

Melden Sie sich danach mit einem Konto aus der Sicherung an und [nehmen Sie das Senden wieder auf](#senden-wieder-aufnehmen).

## Auf einem neuen Server

1. Installieren Sie Docker und holen Sie `compose.yaml`.
2. Kopieren Sie die alte `.env`. Falls das nicht geht, erzeugen Sie eine mit dem Generator; dann müssen Sie Nextcloud, Dropbox und Google Drive (mit dessen Client-Geheimnis) neu verbinden oder das Passwort bzw. den geheimen Schlüssel der anderen Online-Speicher neu eingeben, [das Senden wieder aufnehmen](#senden-wieder-aufnehmen), in den Einstellungen einen neuen Geheimsatz erzeugen und die zweiten Faktoren neu einrichten.
3. Legen Sie die Sicherung (aus Nextcloud oder Ihrer Kopie) in einen für alle lesbaren Ordner, zum Beispiel `./recup` (`chmod -R a+rX recup`).
4. Führen Sie aus:

```
docker compose pull
docker compose up -d base
docker compose run --rm -v "$PWD/recup:/recup:ro" app python manage.py restore /recup/lmp-AAAAMMJJ-HHMMSS.sauvegarde
docker compose up -d
```

Dann [nehmen Sie das Senden wieder auf](#senden-wieder-aufnehmen).

## Auf einer Testkopie

Eine wiederhergestellte Kopie übernimmt die Speicherorte der echten Instanz. Da das [Senden ausgesetzt ist](#senden-wieder-aufnehmen), kann sie dort weder Sicherungen schreiben noch löschen. Klicken Sie nicht auf „Senden wieder aufnehmen“: Öffnen Sie Einstellungen › Sicherungen und entfernen Sie jeden Speicherort.

Das Entfernen oder erneute Verbinden von Nextcloud, Dropbox oder Google Drive widerruft den Zugriff der echten Instanz nicht, auch nicht nach „Senden wieder aufnehmen“. Auf der wiederhergestellten echten Instanz wird der alte Zugriff also ebenfalls nicht widerrufen: Die Anwendung sagt, wie Sie ihn selbst entfernen.

```{warning}
Wird die Änderung eines Speicherorts gespeichert, werden dort kleine Dateien geschrieben, auch wenn das Senden ausgesetzt ist. Entfernen Sie auf einer Kopie den Speicherort, anstatt ihn zu ändern.
```

Geben Sie der Kopie auch einen eigenen Sicherungsordner (`DOSSIER_HOTE_SAUVEGARDES`), wenn sie auf demselben Server läuft.

## Nach einer Wiederherstellung

Das automatische Löschen der Daten wird erneut ausgeführt. Wiederholen Sie die manuellen Anonymisierungen und Löschungen, die nach dem Datum der Sicherung erfolgt sind. Alle Benutzer müssen sich neu anmelden.
