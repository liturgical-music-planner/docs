# Politique de sécurité du contenu non bloquante

Gravité : avertissement.

## Ce que cela signifie

`CSP=signaler` est présent dans `.env`. Les contenus interdits par la politique de sécurité (`Content-Security-Policy`) sont signalés dans la console du navigateur, mais pas bloqués. Par défaut, ils sont bloqués.

## Comment corriger

Retirez `CSP=signaler` de `.env`. Appliquez avec `docker compose up -d`. Si un écran ne fonctionne plus une fois la politique bloquante, signalez-le comme anomalie.
