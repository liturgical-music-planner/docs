# Nouveautés

Les changements de chaque version sont sur la
[page des versions](https://github.com/liturgical-music-planner/lmp/releases).

## 0.2.0

- Assistant d'installation dans le navigateur.
- Serveur d'e-mails et fuseau horaire réglés dans l'application.
- Seul le domaine de `URL_PUBLIQUE` est accepté.
- Sauvegardes vers plusieurs emplacements, connexion à Nextcloud sans saisir de mot de passe, déclenchement sans visite, dossier du serveur au choix.
- Les coordonnées d'une demande d'orgue acceptée sont gardées tant que la même adresse e-mail réserve.
- L'avis « HSTS éteint » disparaît ; « effacement automatique non activé » devient un avertissement.
- Les langues des offices deviennent une option.
- Un moment peut reprendre la partition d'un autre, par exemple l'acclamation celle du psaume.
- Un programme fait hors de l'application peut être envoyé en PDF.
- Lectures d'AELF sur la page de l'office.
- Calendrier liturgique : import avec aperçu et comparaison avec AELF.
- Vérification des nouvelles versions, désactivable, avec les commandes de mise à jour.
- Effacement automatique étendu aux réservations saisies par la gestion, et bouton « Effacer ce demandeur ».
- Application en français, italien, espagnol, anglais, allemand et néerlandais (traductions automatiques, corrections bienvenues).

### 0.2.0-alpha.12

- Écran d'[attribution des rôles](utilisation/affecter.md#attribution-des-rôles), en grille ou par personne, avec alertes et envoi groupé des avis.
- Page [« Préparer les programmes »](utilisation/programmes.md#préparer-les-programmes) : trois vues, messe entière, notes de réunion, publication groupée.
- Nouvelles installations : l'application n'a plus de [droits d'administration sur la base](installation/docker-compose.md#comptes-de-la-base-de-données).
- Page [« Avant d'installer »](installation/avant-d-installer.md).
- Seuils [« Chanté récemment » et « Bien connu »](utilisation/programmes.md#choisir-les-chants) réglables dans Réglages › Répertoire (8 semaines et 5 fois par défaut).
- [Changement d'adresse e-mail](administration/double-authentification.md#changement-dadresse-e-mail) : un avis part à l'ancienne adresse, sauf quand un administrateur change celle d'une autre personne.
- [Lectures](utilisation/programmes.md#lectures-daelf) : aux premières vêpres, l'en-tête indique « Premières vêpres : » suivi du nom du jour suivant.
- Pages plus rapides.

### 0.2.0-alpha.11

- Champ [« Messe »](utilisation/repertoire.md#messe) sur les chants.
- [Paroles](utilisation/repertoire.md#paroles) en gras et italique ; relevé dans les partitions amélioré.
- [Feuille de chants](utilisation/programmes.md#feuille-de-chants) avec les paroles, réglage activé par défaut.
- Liste des chants groupée ; catégorie, tri et groupement des recueils.
- [Recueils personnalisés](utilisation/repertoire.md#recueils-personnalisés), en PDF simple ou à imprimer en livret.
- [En-tête des programmes](utilisation/programmes.md#en-tête-du-pdf) modifiable, et [programmes d'une période](utilisation/programmes.md#programmes-dune-période) en un PDF.
- [Réglages](administration/reglages.md) rangés en cartes, avec recherche.
- [Installation](installation/docker-compose.md) une question par écran, avec restauration d'une sauvegarde.
- [Assistant de configuration](administration/reglages.md#assistant-de-configuration).

### 0.2.0-alpha.10

- [Export du répertoire](utilisation/repertoire.md) avec filtres ; import avec aperçu, historique et suppression d'un import.
- Planning du mois : sélection de plusieurs offices pour [affecter ou supprimer](utilisation/affecter.md), et affectation sur toute une série.
- Serveur d'e-mails : certificat d'une autorité interne, et « Tester la connexion ».
- Expérimental, versions alpha et bêta seulement : [connecteur MCP pour assistants](administration/assistants.md), réservé aux administrateurs.

Avant de mettre à jour, lisez [Passer de la 0.1 à la 0.2.0](installation/mise-a-jour.md).
