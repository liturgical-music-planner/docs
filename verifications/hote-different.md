# Adresse différente de l'adresse publique

Gravité : avertissement.

## Ce que cela signifie

Vous consultez le site sous une autre adresse que `URL_PUBLIQUE`, par exemple avec un autre port. Les liens des e-mails et les QR codes mènent à cette dernière. Un autre domaine est refusé par une erreur 400.

## Comment corriger

Si `URL_PUBLIQUE` est fausse, corrigez-la dans `.env`. Appliquez avec `docker compose up -d`. Sinon, utilisez l'adresse publique. Derrière votre propre proxy, vérifiez qu'il transmet l'en-tête `Host`.
