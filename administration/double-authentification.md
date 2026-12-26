# Double authentification

Chaque utilisateur peut l'activer dans **Mon profil › Double authentification**.

## Moyens

Après le mot de passe, un code est demandé. Il est fourni par une application génératrice de codes (QR code ou clé) ou envoyé par e-mail, si l'instance envoie des e-mails. L'un, l'autre ou les deux peuvent être actifs, et un seul code suffit à la connexion. Si l'application est active, aucun e-mail n'est envoyé d'office ; le bouton « Recevoir un code par e-mail » en envoie un quand l'e-mail est aussi actif.

L'e-mail contient aussi un lien, à ouvrir dans le même navigateur. À la connexion, il préremplit le code. Lors de l'ajout de ce moyen, il mène à un écran qui ne valide rien avant un clic sur « Entrer dans l'application », avec la case « Ne plus me demander de code pendant 30 jours sur cet appareil ».

## Ajouter, retirer, remplacer

Chaque moyen s'ajoute et se retire séparément, et l'application peut être remplacée (nouveau téléphone). Ajouter, retirer, remplacer et régénérer les codes demandent le mot de passe actuel. Retirer le dernier moyen désactive la double authentification, sauf si elle est obligatoire.

Chaque moyen affiche « activé depuis le [date] », sauf ceux activés avant l'enregistrement des dates. L'application peut recevoir un nom facultatif (40 caractères), modifiable sur cette page et effacé au retrait ou au changement de téléphone.

À chaque activation, ajout, retrait, remplacement, régénération des codes ou retrait par un administrateur, la personne reçoit un e-mail d'avertissement sans code ni secret, si l'instance envoie des e-mails. L'activation, l'ajout ou le remplacement d'un moyen et « Oublier mes appareils » ferment ses autres sessions ; la session en cours reste ouverte.

## Codes de secours et appareils mémorisés

- Le kit de sécurité comprend dix codes de secours à usage unique, affichés une seule fois à l'activation ou à la régénération. Imprimez-les. Le bouton « Copier » copie un code par ligne, sans rien d'autre ; les codes ne sont pas numérotés.
- À la connexion, « Je n'ai pas accès à ce moyen » propose l'autre moyen actif, puis les codes de secours, qui ne sont mentionnés nulle part avant.
- La case « Se souvenir de cet appareil » dispense de code pendant 30 jours. « Oublier mes appareils » annule cette dispense et ferme les autres sessions, de même que tout changement de mot de passe ou ajout de moyen. Ce bouton retire aussi les [assistants connectés](assistants.md) au compte.

## Obligation

Elle se règle dans Réglages › Sécurité (personne, administrateurs, tous). Les personnes concernées voient un rappel pendant 14 jours à compter de leur première page vue, après quoi seule l'activation reste accessible. Les extérieurs ne sont pas concernés.

Un administrateur soumis à l'obligation doit avoir l'application et ne peut pas la retirer. L'e-mail seul ne suffit pas, mais peut s'y ajouter : un administrateur qui n'a que l'e-mail se connecte encore par code e-mail, puis, passé le délai, n'accède qu'à la page d'ajout de l'application. Pour les autres comptes, l'un ou l'autre moyen suffit. Sans obligation, un administrateur garde le choix.

## Changement d'adresse e-mail

Changer l'adresse d'un compte qui reçoit ses codes par e-mail demande aussi le droit « Attribuer des droits ». Pour changer la vôtre, retirez d'abord le moyen e-mail, après avoir ajouté l'application s'il n'y a que lui.

Après un changement d'adresse, un avis part à l'ancienne adresse, si l'instance envoie des e-mails. Il n'y en a pas quand un administrateur change l'adresse d'une autre personne.

## Blocage et récupération

- Après 10 codes faux, le compte est bloqué 5 minutes, quelle que soit la session. Le blocage est inscrit au journal.
- Après 30 codes refusés en 24 heures, le compte est bloqué 24 heures. La personne reçoit un e-mail au premier blocage. « Mot de passe oublié » (nouveau mot de passe) lève le blocage.
- Si la personne n'a plus accès à son compte, un administrateur (droit « Attribuer des droits ») clique sur « Retirer la double authentification » dans Utilisateurs, puis envoie un nouveau lien d'accès.
- Pour le dernier administrateur, exécutez sur le serveur la commande suivante, qui rend aussi le compte administrateur : `docker compose exec app python manage.py create_admin adresse --remove-two-factor`.
