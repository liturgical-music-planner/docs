# Affecter

La page d'un office ne propose que les personnes compétentes et disponibles. Composez l'équipe, puis cliquez sur « Enregistrer l'équipe » ; seules les personnes dont la situation change sont prévenues. « Vider l'équipe » retire tout le monde après confirmation.

| Situation | Effet |
|---|---|
| Absence validée | Affectation impossible. |
| Déjà confirmée à un autre office au même moment | Affectation impossible. |
| Absence demandée, pas encore validée | Affectation possible, avec une alerte. |
| Affectée ailleurs au même moment, sans avoir confirmé | Affectation possible, avec une alerte. Elle ne pourra confirmer qu'un des deux. |

Ces règles s'appliquent aussi au déplacement ou au rétablissement d'un office : retirez d'abord la personne concernée. Deux offices consécutifs qui ne se chevauchent pas ne sont pas en conflit ; aucun temps de trajet n'est compté.

Une personne choisie à un poste disparaît des autres listes du même office. Un réglage permet de lui attribuer plusieurs postes, mais jamais deux fois le même.

## Attribution des rôles

Sur le planning, **Attribuer les rôles** ouvre les offices de la semaine ou du mois affiché. Il faut le droit d'affecter. Les champs de date changent la période, d'un an au plus. Les offices annulés ne sont pas affichés.

Chaque choix est enregistré aussitôt. Personne n'est prévenu avant le bouton **Prévenir**.

Deux vues sont proposées. L'application retient la dernière choisie.

Grille
: Une ligne par office, une colonne par fonction. Cliquez sur un nom ou sur « À pourvoir » pour changer l'affectation. « x postes à pourvoir » met ces postes en évidence.

Par personne
: Choisissez un rôle, puis une personne, et cliquez sur « Afficher ». La liste montre les offices où ce rôle existe. Cochez ou décochez chaque office. Sous chaque ligne : la raison d'un empêchement, les alertes et les autres personnes prévues à ce rôle.

### Alertes et charge

Le cadre **Alertes** liste, pour les offices à venir, les absences, les affectations au même moment et les personnes qui ont plusieurs rôles au même office. **Charge sur la période** donne le nombre d'offices de chaque personne et les [règles de charge](#regles-de-charge) dépassées.

### Prévenir

**Prévenir (n)** envoie à chaque personne concernée une seule notification, et un e-mail si l'instance en envoie. Les noms sont indiqués après « Pas encore prévenus ». La liste comprend les changements en attente sur les offices que vous voyez, y compris ceux faits par d'autres personnes. Un changement annulé avant l'envoi n'est pas annoncé. Les offices en brouillon sont annoncés à leur publication.

## Plusieurs offices à la fois

Dans la vue **Mois** du planning, « Sélectionner » affiche des cases à cocher : par office, par jour, par colonne ou pour tous les offices affichés. « Avec toute leur série à venir » ajoute les offices à venir des mêmes séries. « Quitter la sélection » revient au planning. Le bouton demande le droit d'affecter ou de supprimer des offices, ou de composer des programmes. La sélection sert aussi à [préparer les programmes](programmes.md#preparer-les-programmes).

### Affecter

1. Cochez les offices, puis cliquez sur « Affecter à… ».
2. Choisissez la fonction et la personne. La liste indique sur combien d'offices chacun est disponible et son nombre de services sur la période.
3. Cliquez sur « Voir l'aperçu ». Il donne, office par office, ce qui empêche l'affectation et les alertes. Les offices passés ne sont pas cochés d'avance.
4. Cliquez sur « Affecter aux offices cochés ».

La personne prend un poste libre de cette fonction partout où c'est possible et reçoit un seul message. Les offices non traités sont listés avec la raison.

Sur la page d'un office en série, « Affecter quelqu'un sur toute la série » ouvre le même écran.

### Supprimer

1. Cochez les offices, puis cliquez sur « Supprimer ».
2. Vérifiez la liste et cochez la case de confirmation.
3. Cliquez sur « Supprimer les offices cochés ».

Les offices et leurs équipes sont supprimés définitivement. Un office passé ne peut pas être supprimé.

## Règles de charge

Elles portent sur le repos minimal entre deux jours de service, le nombre maximal de services par jour et par semaine et le nombre minimal de jours sans service par semaine. Elles se règlent dans Réglages, « Planning » (0 : aucune limite). Par défaut, seul le repos est défini, à 11 h. Si l'administrateur l'autorise (désactivé par défaut), la fiche d'un compte ou d'un extérieur peut avoir ses propres limites (vide : réglage général). Sur le planning, un bouton compte les dépassements et les met en évidence.

Une règle dépassée avertit sans bloquer : à côté du nom au moment d'affecter, par un « ! » sur le planning (détail au survol, visible des seules personnes qui affectent) et dans l'aperçu avant publication d'une période. Les brouillons et les présences à confirmer sont comptés, pas les offices annulés. Pour un extérieur, seuls les services enregistrés dans l'application sont comptés.

Si deux responsables modifient la même équipe en même temps, seuls les postes que chacun a changés sont enregistrés.
