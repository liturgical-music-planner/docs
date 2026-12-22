# Clé secrète trop courte

Gravité : erreur.

## Ce que cela signifie

`CLE_SECRETE` compte moins de 50 caractères.

## Comment corriger

Définissez dans `.env` une longue valeur aléatoire, par exemple le résultat de `openssl rand -hex 32`. Appliquez avec `docker compose up -d`.

```{warning}
Changer la clé déconnecte tous les utilisateurs et rend illisibles les secrets enregistrés (double authentification, mot de passe du serveur d'e-mails, mot de passe de la destination et phrase secrète des sauvegardes), qui sont à ressaisir.
```

Pour un administrateur bloqué : `docker compose exec app python manage.py creer_responsable son@email --retirer-double-auth`.
