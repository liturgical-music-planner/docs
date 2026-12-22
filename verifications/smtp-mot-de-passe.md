# Mot de passe du serveur d'e-mails illisible

Gravité : erreur.

## Ce que cela signifie

Le mot de passe enregistré ne peut plus être déchiffré, car la clé secrète (`CLE_SECRETE`) a changé depuis son enregistrement. Les e-mails risquent de ne plus partir.

## Comment corriger

Ressaisissez le mot de passe dans Réglages › Serveur d'e-mails et enregistrez. Vous pouvez aussi remettre l'ancienne valeur de `CLE_SECRETE` dans `.env`, puis lancer `docker compose up -d`.
