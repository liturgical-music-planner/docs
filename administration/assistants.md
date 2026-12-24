# Assistants (connecteur MCP), expérimental

Le connecteur permet à un assistant à intelligence artificielle, par exemple Claude ou ChatGPT, de consulter l'application et, si vous l'autorisez, de la modifier. Il utilise le protocole MCP (*Model Context Protocol*), qui sert à brancher un assistant sur une application.

```{warning}
Fonctionnalité non stable et dangereuse. Elle peut changer, cesser de fonctionner, montrer des données à un service extérieur ou les abîmer. Ne l'activez pas sur une instance en service réel, et faites d'abord une [sauvegarde](../installation/sauvegardes.md).

- L'assistant lit tout ce que voit le compte qui l'autorise, noms compris. Ce qu'il lit part chez son éditeur, selon les conditions de celui-ci.
- Il peut se tromper, ou suivre une consigne cachée dans un texte.
- Avec l'écriture, il peut modifier ou supprimer beaucoup d'éléments en quelques secondes.
```

Elle est réservée aux administrateurs. Elle n'existe que dans les versions alpha et bêta : dans une version stable, l'onglet et le connecteur sont absents.

## Activer

1. Ouvrez Réglages › **Fonctionnalités expérimentales**.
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

Il agit au nom du compte qui l'a autorisé, avec ses droits.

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
- Changer de mot de passe retire tous les assistants du compte. Désactiver le compte ou lui retirer le statut d'administrateur aussi.
- Décocher « Activer le connecteur » retire les autorisations de tout le monde.
- Après une [restauration](../installation/sauvegardes.md), les assistants sont à autoriser de nouveau.

Les autorisations, les retraits et chaque écriture sont inscrits au [journal](journal.md).
