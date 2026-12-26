# Orgues

## Occupation

**Occupation** affiche une semaine, pour tous les orgues, ceux d'un lieu ou un seul ; choisissez dans le menu, et une date pour afficher sa semaine. Les autres pages se filtrent de même : demandes et conflits par orgue ou lieu et par période, signalements par orgue ou lieu, genre et état, fiches par lieu ou par recherche.

Tout office non annulé occupe tous les orgues de son lieu, même sans organiste et même en brouillon. Un événement dans un [lieu lié](offices.md#lieux-liés) qui occupe le lieu de l'orgue compte aussi. Les personnes qui ne peuvent pas voir l'office lisent « Occupé ». Un office sans lieu n'occupe rien. Le temps pris avant et après l'office est réglable.

Au-delà de six créneaux dans un jour, les cinq premiers sont affichés ; « Voir … de plus » déplie les autres et « Réduire » les replie. Les cases « offices », « réservations internes », « réservations publiques » et « entretiens » se cumulent pour filtrer par type ; aucune cochée affiche tout.

### Frise par orgue

Deux boutons à icône changent de vue : « Semaine en colonnes » et « Frise par orgue ». La frise a une ligne par orgue, groupée par lieu, et chaque lieu se replie. L'échelle est **Jour**, **Semaine** ou **Mois**. Les offices sont en trait plein, les réservations en pointillés, les entretiens en hachures. Un clic sur un créneau libre ouvre la réservation de cet orgue à cette date.

## Réserver

Choisissez l'orgue, le jour et les heures ; vous revenez ensuite à la page précédente. Selon le réglage, la réservation est immédiate ou la demande attend une réponse, sans retenir le créneau.

La gestion des orgues réserve sans validation, pour elle-même, un utilisateur, un extérieur ou un groupe dont elle saisit le nom. Un clic sur votre créneau l'ouvre pour le relire, le modifier avant son début ou l'annuler ; la gestion des orgues peut ouvrir tous les créneaux. Changer d'orgue ou d'heure repasse les contrôles d'une nouvelle réservation, et un nouvel accord est nécessaire si les demandes sont à valider.

Sans le droit « Voir qui a réservé un orgue » (ou « Gérer les orgues »), seuls « Réservé » et le genre d'utilisation sont affichés. Les notes et contacts ne sont visibles que de la gestion.

## Chevauchements

L'administrateur choisit entre trois règles.

Office prioritaire
: Un créneau pris ne peut pas être réservé. Un office créé ou déplacé ensuite est accepté ; la réservation passe « en conflit », la personne et la gestion des orgues sont prévenues, et « Demandes et conflits » réunit ces cas.

Toujours bloquer
: L'office est aussi refusé, avec la liste des réservations gênantes. Dans une série, un seul conflit fait refuser l'ensemble.

Seulement avertir
: Tout est permis, avec un message.

Quand le lieu de l'orgue en [occupe un autre](offices.md#lieux-liés) où un orgue est déjà réservé, la réservation est acceptée avec un avertissement. Les personnes non connectées ne le voient pas.

## Réservation par un extérieur

Cochez « Peut réserver un orgue » sur sa fiche (case visible de la gestion des orgues). La page de son lien personnel permet alors de réserver et d'annuler, directement ou après validation selon le réglage des orgues. Il n'est pas prévenu de la réponse par e-mail mais la voit sur sa page. Une demande refusée y reste marquée « Refusée », avec le motif éventuel, jusqu'à la fin du créneau demandé. Pour un créneau déjà pris, il ne voit que les heures (« depuis 09:40, jusqu'à 12:15 »).

Son lien affiche ses créneaux à venir avec les consignes de l'orgue. Il ne reçoit aucune notification : prévenez-le d'un conflit ou d'une annulation.

## Demandes

### Répondre

Dans « Demandes et conflits », cliquez sur « Accepter » ou « Refuser », avec un motif facultatif. Pour n'accorder qu'une partie du créneau, réduisez les heures avant d'accepter, dans les limites de la plage demandée. La personne est informée des heures accordées, des heures demandées et du motif.

Si la demande comporte une adresse e-mail (formulaire public, ou réservation saisie par la gestion) et que l'instance envoie des e-mails, la réponse est envoyée avec le texte réglé dans Réglages › E-mails (acceptation avec les consignes de l'orgue, horaires réduits, refus), et la page le confirme. Sinon, ou en cas d'échec, une fenêtre rappelle le nom, l'e-mail et le téléphone pour que vous préveniez la personne. L'annulation ou le déplacement d'une réservation fonctionne de même ; le déplacement d'une demande encore en attente n'envoie pas d'e-mail et affiche seulement ce rappel.

Les consignes de l'orgue étant jointes aux e-mails, elles sont transmises à des personnes extérieures.

### Demandes traitées

Sous « Demandes et conflits », les blocs repliés « Traitées : formulaire public » et « Traitées : utilisateurs et extérieurs » listent les demandes acceptées, refusées, restées sans réponse ou qui n'ont pas eu lieu, avec e-mail, téléphone et motif, de la plus récente à la plus ancienne (50 au plus, affinez par dates). Les filtres orgue, « Du » et « Au » s'appliquent, et les blocs s'ouvrent si une date est filtrée. Le contact d'une demande refusée y reste disponible.

Une fois l'effacement activé, les données sont effacées après les délais réglés dans Réglages › Données personnelles. Pour les demandes acceptées, l'e-mail et le téléphone sont gardés tant que la personne revient. La note disparaît à 3 mois si elle ne revient pas. Le délai part de la dernière réservation acceptée avec la même adresse e-mail, y compris une réservation à venir. Les majuscules de l'adresse ne comptent pas. Ces règles valent pour le formulaire public et pour les réservations saisies par la gestion pour un nom tapé ; les deux se comptent ensemble pour une même adresse. Les réservations d'un compte, d'un extérieur enregistré ou d'un entretien ne sont pas concernées. Une demande sans e-mail est traitée seule. Le nom, gardé 12 mois, suit la même règle : tant que la personne revient avant la fin du délai, ses anciennes demandes gardent leur nom. L'e-mail étant effacé avant le nom, l'application garde une empreinte de l'adresse : un code calculé avec la clé secrète, qui relie les demandes sans redonner l'adresse. Elle n'est affichée nulle part et s'efface avec le nom. Si la clé secrète change, ou si l'e-mail était déjà effacé avant la version 0.2.0, l'ancienne demande est comptée seule. La précision, la note et la note après coup (« n'est pas venu », par exemple) s'effacent demande par demande, à 12 mois au plus tard, même si la personne revient. Les demandes refusées, sans réponse ou marquées « n'a pas eu lieu » ne prolongent aucun délai. L'e-mail du formulaire n'est pas vérifié : en cas de doute, vérifiez avec le groupe avant d'accepter. L'effacement du nom le retire aussi des signalements rattachés et des anciennes notifications.

### Effacer un demandeur

Pour un demandeur du formulaire public ou un nom saisi par la gestion, le bouton **Effacer ce demandeur** (droit « Gérer les orgues ») liste les réservations de la même adresse e-mail, toutes cochées. Décochez celles d'une autre personne : l'adresse n'a pas été vérifiée. Sur les réservations cochées, le nom, l'e-mail, le téléphone, la précision et les notes sont effacés définitivement. Les créneaux restent : pour libérer un créneau à venir ou prévenir la personne, faites-le avant. Sans adresse e-mail, seule la réservation ouverte est concernée.

### Formulaire public

Destiné aux groupes de passage, il s'active dans Réglages › Orgues (désactivé par défaut). Son adresse s'affiche alors dans « Demandes et conflits », à communiquer ou à publier sur votre site. Le groupe choisit l'orgue, les heures et l'utilisation, et laisse un nom, une adresse e-mail (obligatoire) et éventuellement un téléphone. Rien n'est réservé avant votre accord.

Les utilisations proposées se gèrent dans Réglages › Orgues, « Utilisations » (ajout, renommage, suppression, ordre par glisser). « Autre », toujours en dernier, exige une précision. La demande conserve le nom choisi, même si l'utilisation est supprimée.

Si l'instance envoie des e-mails, un accusé de réception part aussitôt, sans reprendre le texte saisi. Une adresse e-mail est limitée à trois demandes en attente. L'e-mail de contact de l'instance peut figurer sur le formulaire et sur l'affiche, selon les réglages.

## Signalements

### Affiche pour la tribune

Sur la fiche d'un orgue, la gestion active une page publique de signalement et imprime son affiche (PDF d'une page avec le logo, le nom de l'instance, et l'e-mail de contact si le réglage l'y met) et son QR code. La personne qui le scanne signale un problème sans compte et sans photo. Si l'orgue est réservé à ce moment, la page demande « Êtes-vous la réservation… ? » avec l'horaire et les initiales seulement ; la réponse n'est pas vérifiée. Les envois sont limités à trois par orgue et par heure. « Changer le code » invalide l'ancienne affiche. La gestion peut supprimer un signalement issu de cette page.

### Suivi

« Signaler » envoie un problème, un besoin ou une remarque à la gestion des orgues, et l'auteur est prévenu de chaque suite. Vous pouvez joindre cinq photos (réduites et sans leur lieu de prise de vue) et, si la composition de l'orgue est saisie, préciser les claviers, jeux et notes. Un sujet réglé s'archive et n'apparaît plus qu'avec le filtre « Archivés ». La section « Suivi » de la fiche de l'orgue conserve tout, classé par état ; chacun y voit ses signalements et la gestion les voit tous.

### Fusionner

Dans « Suivre », « Même problème que… » rattache un signalement à un signalement principal du même orgue, ou le détache. Rien n'est effacé ; les signalements rattachés se lisent sous le principal, partagent son état et leurs auteurs sont prévenus.

Sur la page publique, si le genre et les précisions choisies (claviers, jeux, notes) ressemblent à un signalement ouvert, la question « C'est le même problème ? » n'affiche que ce genre et ces précisions, jamais le texte, les notes ni l'auteur. En cas de confirmation le signalement est rattaché, sinon il est créé à part.

## Fiches des orgues

Pour un **nouvel orgue**, l'import depuis l'Inventaire national est proposé en premier (saisie manuelle repliée), avec un lien vers l'Inventaire qui s'ouvre dans un nouvel onglet ; si un lien est saisi, l'enregistrement demande « Voulez-vous importer les informations de l'Inventaire ? ». Un orgue qui a servi ne peut pas être supprimé ; **archivez-le** après avoir annulé ses réservations à venir.

### Inventaire des orgues

La fiche peut porter un lien vers [inventaire-des-orgues.fr](https://inventaire-des-orgues.fr/) : collez l'adresse de la page dans « Modifier ». Sur la fiche, ce lien s'ouvre dans un nouvel onglet. Le bouton « Importer » remplit la composition, les caractéristiques et l'historique, et note la source et la date. Corrigez ensuite avec « Modifier ». Un nouvel import remplace ces trois textes après confirmation ; les informations absentes de l'Inventaire sont conservées. Les photos ne sont pas reprises.

### Composition

La fiche la présente en colonnes, une par clavier. Composition, caractéristiques et historique sont repliés à l'ouverture ; cliquez sur leur titre pour les déplier. Saisissez un paragraphe par clavier, séparés par une ligne vide : le nom du clavier, puis un jeu par ligne, par exemple « Montre 8 ». Une remarque se place entre parenthèses en fin de ligne. Un dernier paragraphe « Accessoires : » les énumère, séparés par des virgules. Un texte sans liste de jeux s'affiche tel quel.

## Entretien

Sur la fiche d'un orgue, « Ajouter un entretien ». La date détermine s'il est passé ou prévu (« Prévu » s'affiche tant qu'elle n'est pas atteinte), et « jusqu'au » l'étend sur plusieurs jours. La gestion note ainsi les entretiens et leur prochaine échéance, rappelée à son approche.

Le facteur se choisit parmi des fiches (nom, coordonnées, modifiables par le bouton « Facteurs ») ou se crée par son seul nom dans l'entretien. L'objet propose les valeurs déjà saisies. « Bloquer un créneau » réserve l'orgue, sur un ou plusieurs créneaux, avec les mêmes contrôles qu'une réservation. Sans créneau, l'entretien figure dans l'occupation comme événement « Toute la journée » qui ne bloque rien.
