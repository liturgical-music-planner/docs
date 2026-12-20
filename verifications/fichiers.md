# Dossier des fichiers non inscriptible

Gravité : erreur.

## Ce que cela signifie

L'application ne peut pas écrire dans `/fichiers` : aucun envoi de fichier ne marche.

## Comment corriger

Vérifiez que le volume est bien monté et appartient à l'utilisateur `app` du conteneur : `docker compose exec -u root app chown -R app /fichiers`.
