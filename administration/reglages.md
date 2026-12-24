# Réglages de l'instance

La page **Réglages** est divisée en rubriques, chacune soumise à un droit : on peut confier « Identité » à quelqu'un sans lui ouvrir le reste. « Général », « E-mails » et « Données personnelles » partagent le même droit. Les administrateurs ont en plus « Vue d'ensemble », « Serveur d'e-mails » et « Sauvegardes ».

| Rubrique | Contenu |
|---|---|
| Identité | Nom, nom du service, logo, icône d'onglet, haut du menu, haut de la page de connexion (distinct si besoin), couleurs. |
| Général | Fuseau horaire, ordre des personnes (nom ou prénom), début de semaine des nouveaux comptes, langue de l'application, langues des offices, zone AELF et comparaison du calendrier, recherche de nouvelles versions, « Écrire à », double authentification obligatoire, copie de débogage, actions qui demandent confirmation, niveau du journal et durée de conservation de chaque niveau. |
| Planning | Mode d'affectation, plusieurs postes par personne, règles de charge, délais d'urgence et rappels, durée des liens des extérieurs (90 jours par défaut). |
| Répertoire | Conservation de la dernière partition d'un chant déjà chanté, taille maximale d'un PDF (500 Mo par défaut, 1 000 au plus), format de la feuille de chants (A4 paysage plié en livret par défaut, A4 ou A5 portrait), paroles imprimées sur la feuille de chants (activé par défaut), import des références des lectures, avertissement de l'équipe quand un programme repasse en brouillon, contenu de la page de garde. |
| Orgues | Réservation directe ou à valider (réglée à part pour les utilisateurs et les extérieurs), chevauchements, temps pris avant et après un office (20 et 0 minutes par défaut), délai des rappels d'entretien (30 jours). |
| E-mails | Mise en page, pied de page, textes et envois des e-mails. |
| Données personnelles | Pages légales, accord, durées de conservation. |

## Identité

Le logo est une image PNG, JPEG ou WebP de 1 Mo au plus, visible dès la page de connexion. Il est stocké avec les fichiers envoyés et non dans la base ; les [sauvegardes](../installation/sauvegardes.md) le contiennent.

L'icône d'onglet, affichée par le navigateur à côté du titre de la page, peut être remplacée par une image PNG, JPEG ou WebP de 1 Mo au plus, de préférence carrée. Les fichiers SVG et .ico sont refusés. « Revenir à l'icône par défaut » la retire. L'icône de l'application sur l'écran d'accueil du téléphone ne change pas.

Le champ « Nom / service » s'affiche au-dessus du nom de l'organisation (« Service // Organisation ») dans le menu, les e-mails et les PDF. Il est vide par défaut.

## Général

Le fuseau horaire s'applique aux heures affichées et envoyées par e-mail. Après un changement, les offices déjà saisis s'affichent décalés.

Chacun peut changer son début de semaine (lundi ou dimanche) dans son profil.

Quitter une page dont une modification n'est pas enregistrée demande confirmation, dans toute l'application. La fermeture de l'onglet et le retour en arrière affichent la question du navigateur. « Annuler » dans un formulaire abandonne sans confirmation.

Une action dont la confirmation est décochée s'exécute au clic. Certaines suppressions demandent toujours confirmation : vider une équipe, supprimer plusieurs dates d'une série, les offices d'un type, une partition, un recueil ou une ligne de son sommaire.

### Langue de l'application

L'application existe en français, italien, espagnol, anglais, allemand et néerlandais. L'administrateur choisit la « Langue de l'application » dans l'assistant d'installation, à l'étape « Organisation », puis dans Réglages › Général. Chacun peut en choisir une autre dans [Mon profil](../utilisation/menu.md).

Les pages ouvertes sans connexion, dont les liens privés, suivent la langue du navigateur. Si l'application ne la connaît pas, elles utilisent la langue réglée par l'administrateur. Les notifications et les e-mails partent dans la langue du destinataire.

À l'installation, les moments, les fonctions, les types d'office, les modèles de droits et le calendrier sont créés dans la langue choisie. Changer de langue ensuite ne les renomme pas. Une instance déjà installée garde ses noms.

Les textes d'AELF restent en français. Les traductions sont automatiques, corrections bienvenues.

### Langues des offices

La case « offices en plusieurs langues » permet de choisir les langues de chaque office et de chaque type d'office. Décochée (cas d'une nouvelle installation), les langues ne sont ni demandées ni affichées, et chaque nouvel office reçoit la « Langue des offices » choisie en dessous. Les langues déjà notées sont gardées. Quand vous cochez la case, les types d'office sans langue reçoivent cette langue. Le répertoire n'est pas concerné. Après une mise à jour, la case est cochée.

### AELF et nouvelles versions

La **zone du calendrier AELF** (France par défaut) sert aux [lectures](../utilisation/programmes.md#lectures-daelf) et au [calendrier liturgique](../utilisation/calendrier-liturgique.md#comparer-avec-aelf). La comparaison quotidienne du calendrier avec AELF est cochée par défaut.

L'application cherche une fois par jour, dans la liste publique des versions sur GitHub, si une nouvelle version est publiée, sans envoyer de données de l'instance. Décochez « chercher chaque jour si une nouvelle version est publiée » pour l'arrêter.

## Planning

### Mode d'affectation

| Mode | Déroulement |
|---|---|
| D'office | La personne affectée est considérée comme présente. |
| À confirmer | Elle répond depuis l'accueil ou la page de l'office. |
| Volontariat | Elle se propose et un responsable choisit. |

En volontariat, un responsable peut aussi affecter quelqu'un qui ne s'est pas proposé ; cette personne doit alors confirmer. Sur chaque proposition (page de l'office, ou carte « Propositions en attente » de l'accueil), **Accepter** affecte la personne, confirmée, et la prévient. **Refuser** retire la proposition sans la prévenir. Après un changement de mode, les propositions déjà faites restent et peuvent être acceptées, refusées ou retirées, mais aucune ne peut être ajoutée hors du volontariat.

Changer de mode ne modifie pas les affectations existantes. Après le passage à « D'office », les réponses attendues le restent et les nouvelles affectations sont confirmées immédiatement.

### Urgences et rappels

Trois délais, en jours avant l'office, définissent les urgences : postes à pourvoir (7), brouillons (14), réponses attendues (3). La valeur 0 désactive le signalement. L'accueil affiche les urgences en rouge. Si l'option est cochée, une notification est aussi envoyée, une seule fois par office, aux responsables pour les postes et les brouillons et à la personne pour sa réponse. Elle est générée à la première visite du jour, quel que soit le visiteur.

## E-mails

Le droit « Modifier les réglages généraux » est requis. Tous les e-mails (les six d'orgue et ceux de compte : lien d'accès, mot de passe oublié, code de vérification, avertissement de double authentification) utilisent la même mise en page HTML, avec une version texte. Si la mise en page échoue, l'e-mail part en texte seul et l'incident est noté dans les logs, sans lien, code ni adresse.

Les e-mails de compte n'ont pas de texte modifiable et partent toujours. Leur bouton ouvre le lien, qui est aussi écrit en clair dessous et dans la version texte.

### Mise en page

Les réglages communs sont la couleur d'accent (vide : celle de l'instance), le fond, la position et la taille du logo (ou pas de logo), la largeur, le style du bouton (plein ou contour, arrondi ou non) et une couleur par e-mail d'orgue (par défaut : accepté en vert, modifié en orange, refusé ou annulé en rouge). Cette couleur est celle du filet à côté du résumé, le filet du haut gardant l'accent. Le texte reste lisible sur la couleur et l'état est toujours écrit en toutes lettres. « Rétablir la mise en page d'origine » efface, après confirmation, ces réglages et le pied de page, mais pas les textes.

Le pied de page (vide par défaut) comprend un texte court et jusqu'à cinq liens (libellé, adresse en https, http ou mailto, image facultative). Tout est affiché comme texte, jamais comme HTML.

La médiathèque d'images, accessible par un lien de cette page, accepte les PNG, JPEG et GIF de 2 Mo et 4 000 pixels au plus, vérifiés sur leur contenu (jamais de SVG) et réécrits en PNG de 600 pixels au plus. Une image utilisée par le pied de page ne peut pas être supprimée. Les images sont jointes à l'e-mail, jamais chargées depuis une adresse extérieure, et sont comme le logo comprises dans les sauvegardes.

### Aperçu et essai

« Aperçu », disponible pour chaque e-mail et pour un e-mail de compte, montre la saisie en cours sans l'enregistrer, dans un cadre isolé (aucun script, images en `data:`, en-tête de sécurité strict). « M'envoyer un essai » envoie cette saisie, avec des données d'exemple, à la seule adresse du compte connecté (5 essais par 10 minutes). Ce bouton est absent si l'instance n'envoie pas d'e-mails.

### Actions

Les e-mails d'un module se règlent dans un groupe replié par module (actuellement : Orgues).

- « Envoyer cet e-mail » : décoché, rien n'est envoyé ni aucun modèle associé, et la gestion est invitée à prévenir elle-même.
- « Demander une confirmation avant l'envoi » (acceptée, réduite, refusée) : après « Accepter » ou « Refuser », une page propose, sans afficher le courrier et même sans JavaScript, « Décider et envoyer l'e-mail », « Décider sans envoyer » (la gestion est invitée à prévenir elle-même) ou « Annuler » (rien n'est décidé).

Par défaut, tout est envoyé sans confirmation.

### HTML libre

Le droit « Écrire le HTML libre des e-mails », donné aux administrateurs seulement, est requis. Sans lui, le champ n'est ni affiché ni modifiable : la valeur postée est ignorée et « Rétablir la mise en page » conserve le HTML libre.

Le HTML remplace la mise en page visuelle et le pied de page de tous les e-mails. Le marqueur `{contenu}` reçoit le texte de l'e-mail avec ses encadrés et son bouton. Il doit apparaître une seule fois, dans un texte et non dans un attribut.

Le HTML est contrôlé à l'enregistrement (`verifier_html`, bibliothèque standard) :

- 20 000 caractères au plus ;
- balises autorisées : tableaux, div, span, p, br, hr, a, b, strong, i, em, u, small, center, h1 à h4, listes ;
- attributs autorisés : style, class, mise en page de tableau, `href` en https, http ou mailto ;
- refusés : script, iframe, object, embed, form, style, link, meta, base, img (aucune image), gestionnaires `on…`, `javascript:` et `data:`, `url(` dans un style, commentaires, balise mal formée.

Le contrôle est refait à chaque envoi. Si le HTML est invalide ou son rendu échoue, l'e-mail part avec la mise en page visuelle (échec noté dans les logs), puis en texte seul si celle-ci échoue aussi. L'aperçu isolé reflète le HTML libre, avec le même en-tête de sécurité. Chaque modification est inscrite au journal.

## Serveur d'e-mails

Réservée aux administrateurs. Sans serveur, aucun e-mail ne part.

| Champ | Contenu |
|---|---|
| Serveur | Nom du serveur SMTP. Vide : aucun envoi. |
| Port | 587 par défaut. 465 utilise SSL ; sur les autres ports, TLS est activé quand un identifiant ou un certificat d'autorité est indiqué. |
| Identifiant | Facultatif. |
| Mot de passe | Chiffré en base, jamais réaffiché. Vide : le mot de passe enregistré est gardé. Si le serveur ou le port change, il faut le ressaisir ou l'effacer. |
| Expéditeur | Une adresse, ou `Nom <adresse>`. Vide : l'identifiant, sinon `webmaster@localhost`. |
| Certificat d'autorité | Facultatif, au format PEM. Voir ci-dessous. |

Remplissez **Certificat d'autorité** seulement si une autorité interne a émis le certificat du serveur. Collez le certificat de cette autorité, de `-----BEGIN CERTIFICATE-----` à `-----END CERTIFICATE-----`, sans clé privée. Il s'ajoute aux autorités habituelles, pour les e-mails seulement. La connexion est alors toujours chiffrée, même sans identifiant.

« Tester la connexion » vérifie, avec la saisie en cours, la connexion, l'authentification et l'acceptation de l'expéditeur et de votre adresse par le serveur. Aucun message ne part. « Envoyer un essai » envoie un e-mail à l'adresse du compte connecté. Ces deux boutons n'enregistrent rien et partagent la limite d'essais de « Tester les envois ». Les trois actions demandent le mot de passe du compte.

## Copie de débogage

Ce réglage (Réglages › Général) demande le droit « Régler la copie de débogage des e-mails », donné aux administrateurs seulement. L'adresse indiquée reçoit en copie cachée les e-mails d'orgue, jamais ceux de compte (codes, liens d'accès, mot de passe oublié). Elle est vide par défaut. Un bandeau signale la copie dans les réglages ; chaque changement d'adresse et chaque copie sont inscrits au journal.

## Vue d'ensemble

Réservée aux administrateurs, c'est le premier onglet, ouvert par « Réglages ». Elle liste les avertissements de sécurité et de configuration, du plus grave au moins grave (erreur, avertissement, information) : débogage, clé secrète et mot de passe de la base, HTTPS, adresse publique et proxys, e-mails, double authentification et nombre d'administrateurs, sauvegardes et `pg_dump`, migrations, dossier et espace des fichiers, effacement automatique des données. Seuls les problèmes détectés sont affichés, et chacun a sa [page d'explication](../verifications/index.md).

La partie « Version de l'application » affiche la version installée. S'il en existe une plus récente, elle affiche ses nouveautés et les commandes à copier pour [mettre à jour](../installation/mise-a-jour.md). L'application ne se met jamais à jour seule. Les versions alpha et bêta ne sont proposées qu'à une instance qui en utilise déjà une.

« Tester les envois » envoie un e-mail d'essai à l'administrateur connecté et teste les emplacements de sauvegarde (5 essais par 10 minutes). Le simple affichage de la page ne contacte aucun service.

## Fonctionnalités expérimentales

Réservée aux administrateurs, dans les versions alpha et bêta seulement. Elle active le [connecteur pour assistants](assistants.md). Ne l'activez pas sur une instance en service réel.

## Sauvegardes

Réservée aux administrateurs. On y ajoute un ou plusieurs emplacements (dossier du serveur, Nextcloud, WebDAV), chacun testé avant enregistrement, puis la phrase secrète. La fréquence est commune, la conservation se règle par emplacement. Voir [Sauvegardes et restauration](../installation/sauvegardes.md).

La phrase n'est pas conservée. Sans elle, les sauvegardes sont illisibles : notez-la hors du serveur et conservez aussi `.env`. Chaque étape redemande le mot de passe du compte. Régénérer la phrase efface toutes les anciennes sauvegardes dès qu'une nouvelle a réussi.

La page affiche, par emplacement, la dernière réussite, le dernier échec et la liste des sauvegardes, ainsi que le bouton « Sauvegarder maintenant ». La sauvegarde s'exécute en arrière-plan : actualisez la page. Les administrateurs voient un bandeau tant que rien n'est configuré, après un échec, ou quand la dernière réussite est plus ancienne que la fréquence plus un jour. Un échec leur envoie aussi une notification et, si l'instance envoie des e-mails, un e-mail. La [restauration](../installation/sauvegardes.md) se fait en ligne de commande.
