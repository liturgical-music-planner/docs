# Dossier des sauvegardes non inscriptible

Gravité : erreur.

## Ce que cela signifie

L'application ne peut pas écrire dans `/sauvegardes` : l'emplacement « Dossier du serveur » ne fonctionne pas.

## Comment corriger

Vérifiez que le volume est bien monté et appartient à l'utilisateur `app` du conteneur : `docker compose exec -u root app chown -R app /sauvegardes`.
