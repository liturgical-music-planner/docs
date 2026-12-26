# Préparer les offices

Créez d'abord les lieux, les types d'office et les fonctions, puis les offices, et publiez-les.

## 1. Lieux, types d'office et fonctions

Créez les **Lieux**, puis les types dans **Structure des offices**, onglet **Types d'office**. Un type fixe la durée, le lieu, les besoins par défaut et, si l'option [offices en plusieurs langues](../administration/reglages.md#langues-des-offices) est cochée, les langues. Son champ **Office AELF** (Messe, Office des lectures, Laudes, Tierce, Sexte, None, Vêpres, Complies ou Aucun) indique les textes proposés par le bouton [« Lectures »](programmes.md#lectures-daelf) de ses offices. Sa modification ne change pas les offices existants. À la création d'un type, « Nouveau groupe » crée un groupe puis revient au formulaire. Ce que vous aviez déjà saisi n'est pas conservé : créez le groupe avant de remplir le reste. Des offices équivalents (procession ou adoration eucharistique) peuvent partager un type, le champ **Titre** de l'office précisant lequel.

Pour réunir deux types utilisés, **Transférer** fait passer tous les offices de l'un à l'autre après confirmation, sans changer les équipes. Le type vidé peut ensuite être supprimé.

Les **groupes** réunissent plusieurs types dans un onglet du planning. Ajoutez un type à un groupe par le bouton « + » du groupe, qui permet aussi d'en créer un, ou en le glissant dedans à la souris.

### Postes selon le jour

Sur la fiche d'un type d'office, **Selon le jour**, sous chaque nombre de personnes, réserve ce nombre à certains jours : « Dimanches », « Dimanches et solennités », « Dimanches, solennités et fêtes » ou « En semaine (hors solennités et fêtes) ». Vous pouvez aussi exclure l'Avent ou le Carême, et donner le **nombre les autres jours**. Par exemple : un organiste le dimanche, aucun en semaine.

« Sauf pendant l'Avent » et « Sauf pendant le Carême » ne s'appliquent ni aux solennités ni aux fêtes. La Semaine sainte compte avec le Carême.

Les mêmes choix existent pour les [moments du programme type](repertoire.md#moments-temps-et-programmes-types).

La page **Fonctions** liste les compétences (organiste, chantre…). Leur ordre est celui de l'affichage et se modifie par la poignée ou les flèches du clavier. Sur un petit écran, les boutons Modifier, Transférer et Supprimer n'affichent que leur icône. Les deux premières restent visibles quand la place manque dans le planning du mois. Une instance neuve ne contient que le type « Messe » et les fonctions « Animateur » et « Organiste ».

## 2. Attribuer les fonctions

Cochez les fonctions de chaque personne dans Utilisateurs ou Extérieurs. Sans fonction, personne n'est proposé à l'affectation.

Une fonction peut en inclure d'autres. Si « chef de chœur » inclut « chantre », un chef est proposé aux postes de chantre, mais un chantre n'est pas proposé pour diriger sans que cette fonction soit cochée.

### Fonctions données par les modèles de droits

Le champ « Fonctions données » d'un modèle liste les fonctions qu'il apporte (par défaut, le modèle « Organiste » porte la fonction du même nom). Attribuer le modèle à un compte lui donne ces fonctions, nécessaires pour se proposer. Si un compte a le droit de se proposer sans avoir la fonction, la page de l'office l'indique.

Retirer le modèle ne retire que les fonctions qu'il avait données et qu'aucun autre modèle du compte ne porte. Une fonction cochée à la main reste, et décocher à la main une fonction donnée par un modèle l'en détache.

La modification d'un modèle attribué propose « l'appliquer à x utilisateurs ? ». La liste, repliée, a une case par personne ; celles dont les droits ont été personnalisés à la main sont signalées et décochées. « Enregistrer et appliquer aux x » reporte sur elles les seuls changements (droits et fonctions). « Enregistrer sans toucher aux utilisateurs » ne concerne que les futures attributions. Pour abandonner un modèle utilisé, **Transférer** fait passer les personnes, les postes et les types d'office à un autre, puis le supprime.

## 3. Créer les offices

**Nouvel office** crée un office seul ou répété, sur un an au maximum. Chaque date est un office indépendant.

Sous **Répétition**, choisissez :

- **Une fois** ;
- **Certains jours** : cochez les jours de la semaine, ou utilisez « Tous » ou « Semaine » (du lundi au samedi). « Tous les » espace les semaines ;
- **Chaque mois** : le même jour du mois, le même jour de la semaine (le 2e dimanche) ou le dernier.

La série s'arrête à la date « Jusqu'au » ou après le nombre d'offices indiqué. Si « Jusqu'au » est vide, la date retenue est un an après la première. L'application affiche le nombre d'offices qui seront créés et les moments du programme prévus seulement certains jours.

Une seule série suffit pour une messe quotidienne : le programme et les postes de chaque date suivent les réglages du type pour ce jour.

Dans une série de messes, aucun office n'est créé le Vendredi saint ni le Samedi saint, sauf si vous cochez le jour.

Les [habitudes](attribution.md#habitudes) donnent les postes vides des nouveaux offices.

Les valeurs du type choisi (durée, besoins en personnes, programme type) s'affichent en texte indicatif. Une valeur saisie s'applique à toute la série ; pour le programme type, cochez au moins un moment. L'heure n'est jamais proposée : saisissez-la. Dans le planning, le « + » d'une case ouvre la création avec la date et le type remplis.

Quand l'option « offices en plusieurs langues » est décochée, les langues ne sont ni demandées ni affichées. Quand elle est cochée, les **langues** se cochent dans la liste du bouton « + Langues », qui permet la recherche ; sans choix, celles du type s'appliquent. Leurs initiales suivent le nom de l'office, par exemple « Messe (FR, IT) ». Le planning ne les affiche que si elles diffèrent de celles du type.

## Lieux liés

Sur la fiche d'un lieu, **un événement ici occupe aussi** désigne les lieux pris en même temps, par exemple une chapelle ouverte sur la nef. Le lien joue dans un seul sens : pour l'inverse, cochez-le aussi sur l'autre lieu. Les liens ne s'enchaînent pas : si A occupe B et que B occupe C, A n'occupe pas C.

Quand un office est créé, déplacé ou rétabli alors qu'un autre occupe au même moment le même lieu ou un lieu lié, l'application avertit sans bloquer. Les [orgues](orgues.md#occupation) tiennent compte de ces liens.

## 4. Publier

**Publier** une période. L'aperçu liste les offices concernés, les postes à pourvoir et les personnes qui seront prévenues. Avant publication, les offices sont des brouillons, invisibles des chantres et organistes, et personne n'est prévenu.

Quand des programmes de la période sont terminés (chaque moment rempli) mais encore en brouillon, la case « Publier aussi … programmes terminés » apparaît. Elle est décochée. Elle ne compte que les programmes que vous pouvez composer, y compris ceux d'offices déjà publiés. Elle vaut pour toute la période, même si vous décochez des offices dans la liste.

## Modifier et supprimer

- La modification d'un office d'une série ne concerne que lui, sauf si « Reporter ces changements sur les suivants » est coché ; seuls les champs modifiés sont reportés.
- Changer la date ou l'heure demande une nouvelle confirmation aux personnes affectées, sauf en mode « d'office ».
- Retirer un poste retire la personne qui le tenait. Les postes vides sont retirés en premier.
- **Supprimer** s'applique, depuis un office, à cette date, aux suivantes ou à toute la série ; depuis le planning, à tous les offices d'un ou plusieurs types (bouton « Tous les types ») sur une période, avec la liste à vérifier. La suppression est définitive.
- Un type, une fonction, un lieu ou un extérieur utilisé ne peut pas être supprimé, mais peut être renommé.
- En cas de modification simultanée d'un office, le dernier enregistrement l'emporte.
