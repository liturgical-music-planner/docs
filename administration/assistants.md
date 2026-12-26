# Assistants connectés (MCP)

Le connecteur permet à un assistant à intelligence artificielle, par exemple Claude ou ChatGPT, de consulter l'application et, si vous l'autorisez, de la modifier. Il utilise le protocole MCP (*Model Context Protocol*), qui sert à brancher un assistant sur une application.

```{warning}
Le connecteur transmet des données à un service extérieur et peut permettre de les modifier. Faites une [sauvegarde](../installation/sauvegardes.md) avant d'autoriser l'écriture.

- L'assistant lit tout ce que voit le compte qui l'autorise, noms compris. Ce qu'il lit part chez son éditeur, selon les conditions de celui-ci.
- Il peut se tromper, ou suivre une consigne cachée dans un texte.
- Avec l'écriture, il peut modifier ou supprimer beaucoup d'éléments en quelques secondes.
```

Le connecteur est disponible aussi dans les versions stables. Il est éteint par défaut et réservé aux administrateurs.

## Activer

1. Ouvrez Réglages › **Assistants connectés (MCP)**.
2. Cochez « Activer le connecteur pour assistants (MCP) ».
3. L'écriture se règle à part, avec « Autoriser l'écriture par les assistants ». Laissez-la décochée pour un assistant qui ne fait que lire.
4. Enregistrez. La page affiche l'**Adresse à donner à l'assistant** : c'est l'adresse de votre instance suivie de `/mcp`.

## Brancher Claude ou ChatGPT

1. Dans l'assistant, ajoutez un connecteur MCP et collez l'adresse. L'emplacement de ce réglage dépend de l'assistant et de votre abonnement : voyez sa documentation.
2. L'assistant ouvre votre application. Connectez-vous avec un compte administrateur.
3. La page **Autoriser un assistant** indique le nom de l'application qui demande l'accès et l'adresse de retour. Ce nom est donné par l'application elle-même, il n'est pas vérifié. N'acceptez que si vous venez de lancer cette demande.
4. Si l'assistant demande aussi à écrire, la case « Autoriser aussi l'écriture » apparaît. Elle est décochée. L'écriture n'est possible que si elle est aussi autorisée dans les réglages.
5. Cliquez sur « Autoriser ».

L'application utilise OAuth : vous ne copiez ni mot de passe ni jeton dans l'assistant.

Un assistant en ligne doit pouvoir joindre votre instance par Internet. L'accès est refusé tant que le compte doit encore activer la double authentification obligatoire ou accepter l'utilisation de ses données.

## Ce que l'assistant peut faire

Il agit au nom du compte qui l'a autorisé, avec ses droits. Pour créer une série d'offices, il doit donner une date de fin ou un nombre d'offices.

| Domaine | Lecture | Avec l'écriture |
|---|---|---|
| Répertoire | Chercher et voir les chants. | Créer, modifier, archiver, supprimer un chant. |
| Recueils | Voir les recueils et leur sommaire, lire les pages du PDF. | Créer, modifier, supprimer un recueil ; compléter et corriger son sommaire. |
| Planning | Voir les offices, les postes, les volontaires ; proposer des personnes ; montrer l'aperçu d'une affectation ou d'une suppression. | Créer, modifier, annuler, publier, supprimer des offices ; affecter ; répondre à un volontaire. |
| Programmes | Voir un programme, proposer des chants, lister les partitions proposées. | Composer et publier un programme ; répondre à une partition proposée. |
| Orgues | Voir les orgues, les réservations et les demandes. | Réserver, modifier, annuler ; répondre à une demande. |

Les personnes concernées sont prévenues comme lorsque vous agissez dans l'application. La publication d'offices ne se défait pas. Après une réponse à une demande d'orgue faite par un assistant, aucun e-mail ne part : prévenez vous-même le demandeur sans compte.

## Ce qu'il ne peut pas faire

- Envoyer un fichier PDF : partitions et recueils se déposent dans l'application.
- Gérer les comptes, les rôles ou les réglages.
- Exporter ou importer le répertoire.

## Saisir le sommaire d'un recueil

1. Dans l'application, créez le recueil ou ouvrez-le, puis « Modifier » pour y déposer son PDF.
2. Autorisez l'assistant avec l'écriture.
3. Demandez-lui de compléter le sommaire de ce recueil. Il lit les pages par groupes de 4 au plus et ajoute les lignes par lots de 30 au plus.
4. Relisez le sommaire. Le texte d'une page scannée est reconnu automatiquement et peut contenir des erreurs. Les pages du sommaire sont celles du PDF, pas les numéros imprimés.

## Retirer un accès

- **Mon profil › Assistants autorisés** : « Retirer l'accès ». Chaque administrateur y voit les siens.
- Changer de mot de passe ou cliquer sur « [Oublier mes appareils](double-authentification.md) » retire tous les assistants du compte. Désactiver le compte ou lui retirer le statut d'administrateur aussi.
- Décocher « Activer le connecteur » retire les autorisations de tout le monde.
- Après une [restauration](../installation/sauvegardes.md), les assistants sont à autoriser de nouveau.

Les autorisations, les retraits et chaque écriture sont inscrits au [journal](journal.md).
