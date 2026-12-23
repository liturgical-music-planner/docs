# Sicherungen auf dem Server selbst

Schweregrad: Information.

## Was das bedeutet

Die Sicherungen bleiben in einem Ordner des Servers: Sie schützen nicht vor dessen Ausfall.

## Wie man es behebt

Fügen Sie unter Einstellungen › Sicherungen einen Speicherort auf einem anderen Server hinzu, oder kopieren Sie den Ordner regelmäßig anderswohin: `docker compose cp app:/sauvegardes ./copie`. In diesem zweiten Fall bleibt die Meldung bestehen.
