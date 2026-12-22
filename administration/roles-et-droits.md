# Qui fait quoi

Un modèle de droits est un gabarit de droits et de fonctions. Chaque compte a ses propres droits : attribuer un modèle les copie sur le compte en gardant le lien d'origine, puis ils peuvent être complétés ou restreints personne par personne. Modifier un modèle ne change aucun compte sans demande explicite (voir plus bas).

## Nom et prénom

Ils sont obligatoires. L'assistant d'installation les demande au premier administrateur. Un compte créé par `create_admin` sans les options `--first-name` et `--last-name` a des champs vides et doit les compléter à la connexion avant d'accéder au reste. Il en va de même si le nom ou le prénom vaut encore « Nom » ou « Prénom ». Seuls la déconnexion, la double authentification et le logo restent accessibles.

## Administrateur

La case « Administrateur : tous les droits » de la page Droits donne tout le catalogue, quels que soient les droits propres du compte. Seul un administrateur peut en nommer un autre, ou voir et modifier les droits d'un administrateur. Le dernier administrateur actif ne peut être ni retiré ni désactivé. Les droits restent attribuables un par un aux autres comptes.

L'obligation de double authentification « administrateurs » ne vise que les comptes qui ont cette case, et seul un administrateur peut modifier le réglage « double authentification obligatoire pour ». Nommer un administrateur périme les liens d'accès déjà envoyés à ce compte.

## Attribuer des droits

Sur la page **Droits** d'une personne, les cases cochées sont ses droits. Choisir un modèle coche les droits qu'il donne ; rien n'est enregistré avant « Enregistrer ». « Ajouté » et « retiré » signalent un écart avec ses modèles, et une modification ultérieure d'un modèle ne change pas le compte. « Tout cocher » agit sur une catégorie ou sur l'ensemble.

| Modèle de départ | Ce qu'il permet |
|---|---|
| Administrateur technique | Comptes, journal, réglages de l'instance. |
| Maître de chapelle | Tout, sauf les réglages de l'instance. |
| Organiste, Chantre | Voir le planning publié, se proposer, voir les partitions. L'organiste peut aussi voir et réserver les orgues, et signaler un problème. |
| Gestion des orgues | Fiches des orgues, réservations, demandes, entretien, signalements. |

Sans aucun droit, une personne voit son accueil, ses notifications, ses absences et les offices publiés où elle est affectée.
