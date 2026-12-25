# Programme des chants d'un office

Sur la page d'un office, **Composer** ouvre le programme sans quitter la page. Il faut le droit « Composer les programmes », ou tenir à cet office un poste dont la fonction porte « compose le programme de ses offices » (par défaut le chef de chœur, réglable dans Fonctions).

## Composer

- La recherche d'une ligne propose les seuls chants du moment, avec en tête ceux qu'un recueil prévoit pour la célébration du jour, puis ceux du temps liturgique. La saisie de quelques lettres filtre ces chants ; « Tout afficher » ouvre tout le répertoire.
- Les chants proposés s'affichent sous la forme « Sigle numéro · titre » quand ils ont une référence.
- Avec le droit « Gérer le répertoire », un lien « Créer … » termine la liste après une saisie. Il ouvre la fiche du nouveau chant dans un nouvel onglet ; le programme en cours reste ouvert.
- Le moment « Personnalisé » est nommé à la main et cherche dans tout le répertoire.
- La poignée ou les flèches changent l'ordre, « + » ajoute un chant au même moment, la croix retire la ligne. Une ligne peut ne contenir qu'un texte (« Silence »).
- « Copier un autre programme » remplace les lignes affichées. Rien n'est enregistré avant le bouton.

La recherche porte aussi sur les paroles.

Pour préparer plusieurs offices à la suite, voir [Préparer les programmes](preparer-programmes.md).

## Une même partition pour deux moments

Quand une même page sert à deux chants, par exemple le psaume et l'acclamation, le second peut reprendre la partition du premier. Dans la liste **Partition** de la ligne, choisissez « Même partition que « … » ».

Ce choix est proposé quand le moment a le réglage **reprend la partition de** (dans **Structure des offices**, sur le moment). Le programme le présélectionne et vous pouvez le changer à chaque ligne. Le PDF n'imprime la page qu'une fois. Il fait de même quand deux chants occupent les mêmes pages d'un recueil.

Une nouvelle installation relie déjà l'acclamation au psaume. Après une mise à jour, faites ce réglage vous-même.

## Programme fait hors de l'application (PDF)

Si le programme est préparé dans un autre logiciel, les personnes qui composent les programmes peuvent l'envoyer en un seul PDF avec le bouton **Envoyer un PDF** de l'office.

- Le PDF masque le programme saisi dans l'application. **Retirer le PDF** efface le fichier et fait revenir le programme saisi.
- Il est visible dès l'envoi, sans étape de publication.
- Les personnes connectées qui ont accès à l'office le voient, ainsi que les extérieurs affectés, avec leur lien, même sans droit sur les partitions. Personne d'autre ne le voit.
- **Voir le programme (PDF)**, **Télécharger**, **Remplacer le PDF** et **Retirer le PDF** se trouvent sur l'office.

## Publication

Un brouillon n'est visible que des personnes qui composent. Une fois le programme publié, chaque enregistrement qui le modifie prévient les personnes affectées. « Repasser en brouillon » le masque à l'équipe jusqu'à la prochaine publication ; elle en est prévenue, sauf si cette option est décochée dans Réglages, Répertoire. Si quelqu'un d'autre a modifié le programme entre-temps, l'application le signale avant d'écraser son travail.

## En-tête du PDF

L'en-tête de la page de garde et de la feuille de chants se modifie dans Réglages › Répertoire, champ de l'en-tête des programmes. Une ligne du champ donne une ligne du PDF. Champ vide : l'en-tête d'origine.

| Variable | Remplacée par |
|---|---|
| `{logo}` | le logo |
| `{equipe}` | le nom du service et de l'organisation |
| `{titre}` | l'office |
| `{celebration}` | la célébration du jour |
| `{date}` | la date et l'heure |
| `{lieu}` | le lieu |
| `{langues}` | les langues de l'office |
| `{livret}` | les noms des recueils d'où viennent les chants |

Une ligne dont une variable est vide disparaît. Les éléments décochés dans « Page de garde des programmes » sont retirés de l'en-tête.

L'en-tête d'origine est compact : le logo, le nom du service et de l'organisation, puis la date, le lieu et les langues sur une ligne.

## Exporter un programme

Un programme ne s'exporte (PDF, feuille de chants, période) que si l'office est publié et que le programme est publié avec au moins un chant, ou remplacé par un PDF envoyé. Un brouillon ou un programme vide ne s'exporte pas, quel que soit le compte.

Quand seul manque la publication de l'office, sa page le rappelle aux personnes qui composent les programmes ou publient le planning.

## Programmes d'une période

Sur la page du planning, **Programmes (PDF)** réunit en un fichier les programmes d'une période, sans les partitions. Les dates proposées sont celles de la semaine ou du mois affiché.

Trois filtres réduisent le fichier :

- **Offices** : un groupe ou un type d'office ;
- **Dimanches et fêtes seulement** ;
- **Seulement ceux qui me concernent** : les offices où vous tenez un poste.

Sur l'accueil, **Mes programmes (PDF)** ouvre la même page avec ce dernier filtre coché.

Le fichier contient les offices que vous pouvez ouvrir un à un, sans les offices annulés. Les programmes envoyés en PDF y sont repris tels quels. Si des offices de la période ne peuvent pas être repris (office non publié, ou sans programme publié avec des chants), l'application les liste avant le téléchargement ; cliquez de nouveau sur **Télécharger** pour obtenir le fichier.

La période est de 366 jours au plus. Les PDF envoyés qu'elle contient ne doivent pas dépasser 200 Mo au total.

## Mes partitions (PDF)

Chaque personne attendue peut ouvrir et télécharger un fichier unique : une page de garde avec le sommaire, puis ses partitions dans l'ordre. Pour chaque chant est retenue sa partition personnelle, à défaut celle réservée à sa fonction à cet office, à défaut celle choisie dans le programme. Un chant sans partition reste au sommaire avec une mention. Les numéros du sommaire sont les pages du fichier, rappelées en haut à droite de chaque partition. Le sommaire conserve la référence du recueil (« sigle numéro ») quand elle existe.

Le bouton « Partitions (PDF) » produit la version simple, sans page blanche ajoutée. Trois autres boutons sont disponibles.

Optimisé pour impression en livret
: Même fichier, mais une partition de deux pages ou plus commence à gauche d'une double page, au besoin après une page blanche non numérotée. L'ordre du programme est conservé.

Programme seul
: La page de garde sans partitions, visible de qui voit le programme.

Feuille de chants
: Le programme en couverture, avec les titres, références et notes, puis les paroles des chants. Voir [Feuille de chants](#feuille-de-chants).

## Feuille de chants

La première page reprend le programme. Les pages suivantes donnent les paroles, dans l'ordre du programme. Un chant placé deux fois n'est imprimé qu'une fois. Un chant sans paroles figure seulement au programme.

Les paroles sont réservées aux personnes qui peuvent télécharger les partitions de l'office. Les autres obtiennent la feuille avec le programme seul.

Les paroles sont imprimées comme elles sont dans la fiche du chant, y compris les paroles [relevées dans un PDF](repertoire.md#paroles) et pas encore relues. Relisez-les avant d'imprimer.

Deux réglages sont dans Réglages › Répertoire :

- « Imprimer les paroles sur la feuille de chants », coché par défaut. Décoché, la feuille ne contient que le programme.
- Le format de la feuille de chants : A4 paysage plié en livret (par défaut), A4 portrait ou A5 portrait.

En livret, deux pages A5 sont placées sur chaque face d'une feuille A4 paysage. Imprimez recto verso. S'il y a plusieurs feuilles, gardez-les dans l'ordre et pliez-les ensemble.

## Lectures

Pour les types d'office dont le programme type le demande, les références des lectures s'affichent au-dessus du programme. Elles sont saisies à la main.

## Lectures d'AELF

Sur la page d'un office ou de son programme, le bouton **Lectures** affiche les textes de la messe ou de l'office du jour. Il apparaît quand le type d'office a un champ **Office AELF** rempli.

- L'application choisit la célébration d'après l'heure et la célébration de l'office. Les onglets permettent d'en changer. Si plusieurs jours ou plusieurs messes sont possibles, elle vous demande de choisir.
- Aux premières vêpres, l'en-tête indique « Premières vêpres : » suivi du nom du jour suivant.
- Les textes sont lus sur le site d'AELF au moment de la demande. Ils ne sont ni enregistrés ni repris dans les PDF, et portent la mention « Textes liturgiques © AELF, Paris ».
- Il faut être connecté avec un compte. Les liens privés des extérieurs ne les affichent pas.
- La zone (France par défaut) se règle dans Réglages › Langue et calendrier.
- AELF publie ses textes environ dix mois à l'avance.

## Extérieurs

Par son lien d'accès, un extérieur voit le programme publié de ses offices (replié, « Voir les chants » l'ouvre), ouvre ses partitions et voit les noms et fonctions du reste de l'équipe, sans coordonnées. Un programme en préparation affiche « Non publié ». S'il tient un poste qui compose, il peut aussi modifier le programme jusqu'à la fin de l'office. Ce pouvoir appartient à toute personne qui possède le lien, lequel reste révocable et expire.
