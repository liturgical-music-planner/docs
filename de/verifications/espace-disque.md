# Weniger als 1 GB frei

Schweregrad: Warnung.

## Was das bedeutet

Die Festplatte mit den hochgeladenen Dateien ist fast voll.

## Wie man es behebt

Schaffen Sie Platz oder vergrößern Sie die Festplatte. `df -h` zeigt die Belegung; `docker image prune` entfernt ungenutzte Docker-Images ohne Tag. Löschen Sie keine Docker-Volumes: Sie enthalten Ihre Daten.
