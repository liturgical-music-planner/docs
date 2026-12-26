# Vor der Installation

*Automatische Übersetzung, Korrekturen willkommen.*

Liturgical Music Planner, kurz LMP, ist eine freie Webanwendung zur Planung der liturgischen Musik: Gottesdienste, Repertoire und Noten, Orgeln, Verzeichnis. Sie wird auf einem Server installiert. Diese Seite hilft bei der Entscheidung, ob Sie das leisten können.

## Zuerst ausprobieren

Die Demo finden Sie unter dieser Adresse: <https://demo.liturgicalmusicplanner.org>. Es ist nichts zu installieren.

- Die Anmeldeseite zeigt erfundene Konten.
- Die Demo kann nur angesehen werden. Nichts lässt sich darin ändern.
- Die Daten werden jede Nacht um 3 Uhr Pariser Zeit zurückgesetzt.

## Wer installieren kann

In der Regel muss man für die Installation Befehle auf einem Server eingeben. Wenn Sie das noch nie getan haben, holen Sie sich Hilfe: eine ehrenamtliche Person, die Server betreut, eine IT-Fachkraft oder die EDV-Stelle des Bistums.

Wer die Anwendung benutzt, muss sie nicht selbst installiert haben.

Die installierende Person muss:

- sich aus der Ferne mit dem Server verbinden und Befehle ausführen können;
- den Domainnamen und die Netzwerkports einstellen können;
- die beiden vom [Generator](https://setup.liturgicalmusicplanner.org/) erstellten Dateien auf den Server legen können.

Manche [Hoster](hebergeurs.md) erlauben die Installation ohne Befehlszeile. Diese Verfahren wurden mit LMP nicht getestet.

## Was man braucht

- Einen Server, also einen dauernd eingeschalteten Computer.
- Einen Domainnamen, also die Adresse der Website, für den Zugriff aus dem Internet.
- Ein Konto zum Versenden von E-Mails. Es ist freiwillig, aber empfohlen.
- Einen Online-Speicher für die Sicherungen, außerhalb des Servers. Er ist freiwillig.

Die technischen Einzelheiten stehen in den [Voraussetzungen](prerequis.md).

### Arbeitsspeicher und Festplatte

Die Anwendung und ihre Datenbank belegen im Leerlauf etwa 200 MB Arbeitsspeicher. Der Verbrauch unter starker Last wurde nicht gemessen. Planen Sie 2 GB Arbeitsspeicher ein.

Die Docker-Images, also die Dateien der Software, belegen etwa 1 GB Speicherplatz. Die Noten kommen hinzu. Planen Sie 20 GB Speicherplatz ein.

## Kosten und Zeit

Die Software ist kostenlos, unter der Lizenz AGPL-3.0. Die folgenden Preise wurden am 25. Dezember 2026 erhoben. Prüfen Sie sie vor der Bestellung.

| Ausgabe | Richtpreis |
| --- | --- |
| Kleiner Server | etwa 5 bis 12 € im Monat, je nach Anbieter, Vertragsbindung und Mehrwertsteuer |
| Domainname auf `.fr` | etwa 10 € im Jahr |

Je nach Anbieter kann auch der E-Mail-Versand kostenpflichtig sein.

Die Dauer einer Installation und der monatliche Wartungsaufwand wurden noch nicht gemessen.

## Nach der Installation

Jemand muss sich dauerhaft um die Anwendung kümmern.

- Die [Sicherungen](sauvegardes.md) einrichten. Sie sind mit einem Geheimsatz verschlüsselt. Ohne diesen Satz sind sie unlesbar.
- Den Geheimsatz und die Einstellungsdatei `.env` außerhalb des Servers aufbewahren.
- Die [Aktualisierungen](mise-a-jour.md) nach einer Sicherung durchführen.
- Bei einem Ausfall [wiederherstellen](sauvegardes.md#wiederherstellen).
- Den Zugang zum Server vertrauenswürdigen Personen vorbehalten. Dieser Zugang gibt alle Rechte an der Anwendung.

## Die personenbezogenen Daten

Die Anwendung speichert Namen und Adressen. Die DSGVO, die europäische Datenschutz-Grundverordnung, gilt. Dieser Abschnitt ist keine Rechtsberatung. Die verlinkten Seiten der französischen Datenschutzbehörde CNIL sind auf Französisch; kirchliche Träger beachten gegebenenfalls ihr eigenes Datenschutzrecht.

Bevor Sie die Anwendung für Personen öffnen:

1. Klären Sie mit dem Bistum, wer für die Verarbeitung verantwortlich ist. Fragen Sie, ob es einen Datenschutzbeauftragten gibt. Er ist vor allem für öffentliche Stellen und umfangreiche Verarbeitungen vorgeschrieben.
2. Tragen Sie die Datei in das [Verzeichnis der Verarbeitungstätigkeiten](https://www.cnil.fr/fr/RGPD-le-registre-des-activites-de-traitement) ein.
3. Informieren Sie die Personen. Die CNIL gibt [Beispiele für Informationstexte](https://www.cnil.fr/fr/passer-laction/rgpd-exemples-de-mentions-dinformation).
4. Wählen Sie die Rechtsgrundlage, also den Grund, der das Speichern dieser Daten erlaubt.
5. Behandeln Sie Daten, die die Religion offenbaren können, als besonders schützenswert.
6. Prüfen Sie, ob mit dem Hoster ein Vertrag zur Auftragsverarbeitung besteht (Artikel 28 DSGVO). Er steht oft in seinen Bedingungen.
7. Holen Sie bei Minderjährigen die Einwilligung der Eltern ein und erfassen Sie so wenig wie möglich. Siehe die [Empfehlung der CNIL zur elterlichen Einwilligung](https://www.cnil.fr/fr/recommandation-4-rechercher-le-consentement-dun-parent-pour-les-mineurs-de-moins-de-15-ans).

In der Anwendung lassen sich die Seiten „Impressum“, „Personenbezogene Daten“ und „Cookies“ verfassen (siehe [Information und Einwilligung](../administration/information-et-accord.md)). Außerdem können Aufbewahrungsdauern eingestellt und Konten anonymisiert werden. Das automatische Löschen muss in den Einstellungen aktiviert werden.

## Wenn Sie nicht selbst installieren können

Probieren Sie die Demo aus, um zu sehen, ob die Anwendung zu Ihnen passt. Suchen Sie dann eine Person oder einen Dienst, der sie für Sie betreibt.
