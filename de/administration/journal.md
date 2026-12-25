# Protokoll

Die Seite **Protokoll** ist für Personen mit dem entsprechenden Recht zugänglich. Jede Zeile entspricht einer Aktion: Datum, Stufe, Benutzer, Modul, Aktion, Element, Einzelheit. Man kann nach Wörtern suchen, nach Stufe (die gewählte und die schwerwiegenderen) oder Modul filtern und nach Spalten sortieren.

| Stufe | Was festgehalten wird | Standardmäßige Aufbewahrung |
|---|---|---|
| Critical | Fehlgeschlagene Seite (technische Einzelheiten in `docker compose logs app`), nach zu vielen falschen Passwörtern gesperrte Anmeldung. | 180 Tage |
| Warning | Zusätzlich: Rechte, Zugangslinks, deaktivierte Konten, Löschungen und jede Änderung eines vergangenen Elements (mit dem alten Wert). | 90 Tage |
| Info | Zusätzlich: Veröffentlichungen, Absagen, Änderungen der Einstellungen, angelegte Konten. Standardstufe. | 30 Tage |
| Debug | Zusätzlich: jedes Anlegen, Ändern und Einteilen. Das Protokoll wächst schnell. | 15 Tage |

Die Stufe wird unter Einstellungen, „Protokoll und Fehlersuche“, gewählt. Sie gilt nur für neue Zeilen, und niedrigere Stufen werden nicht angezeigt. Passwörter, Telefonnummern, Gründe für Abwesenheiten und Kontaktdaten werden nie übernommen; nur ihre Änderung wird vermerkt.

Die Aufbewahrungsdauern werden an derselben Stelle in Tagen festgelegt, eine je Stufe (0: nie gelöscht), ohne gemeinsame Obergrenze. Die französische Datenschutzbehörde CNIL empfiehlt, ein Protokoll 6 Monate bis 1 Jahr aufzubewahren. Abgelaufene Zeilen werden einmal täglich beim ersten Besuch gelöscht. Das Protokoll liegt in der Datenbank und ist in den Sicherungen enthalten; eine Dateirotation ist nicht nötig.

*Automatische Übersetzung, Korrekturen sind willkommen.*
