# Avant d'installer

Liturgical Music Planner, ou LMP, est une application web libre de planification de la musique liturgique : offices, répertoire et partitions, orgues, annuaire. Elle s'installe sur un serveur. Cette page aide à décider si vous pouvez le faire.

## Essayer d'abord

La démo est à cette adresse : <https://demo.liturgicalmusicplanner.org>. Il n'y a rien à installer.

- La page de connexion affiche des comptes inventés.
- La démo se consulte. Rien ne peut y être modifié.
- Les données sont remises à zéro chaque nuit à 3 h, heure de Paris.

## Qui peut installer

En général, l'installation demande de taper des commandes sur un serveur. Si vous ne l'avez jamais fait, demandez de l'aide : un bénévole qui gère des serveurs, un informaticien ou le service informatique du diocèse.

La personne qui utilise l'application n'a pas besoin d'être celle qui l'installe.

La personne qui installe doit savoir :

- se connecter au serveur à distance et lancer des commandes ;
- régler le nom de domaine et les ports réseau ;
- placer sur le serveur les deux fichiers préparés par le [générateur](https://setup.liturgicalmusicplanner.org/).

Certains [hébergeurs](hebergeurs.md) permettent d'installer sans ligne de commande. Ces procédures n'ont pas été testées avec LMP.

## Ce qu'il faut

- Un serveur, c'est-à-dire un ordinateur allumé en permanence.
- Un nom de domaine, c'est-à-dire l'adresse du site, pour un accès depuis Internet.
- Un compte d'envoi d'e-mails. Il est facultatif mais recommandé.
- Un stockage en ligne pour les sauvegardes, hors du serveur. Il est facultatif.

Le détail technique est dans les [prérequis](prerequis.md).

### Mémoire et disque

L'application et sa base utilisent environ 200 Mo de mémoire au repos. La consommation en forte charge n'a pas été mesurée. Prévoyez 2 Go de mémoire.

Les images Docker, c'est-à-dire les fichiers du logiciel, prennent environ 1 Go de disque. Les partitions s'y ajoutent. Prévoyez 20 Go de disque.

## Le coût et le temps

Le logiciel est gratuit, sous licence AGPL-3.0. Les prix ci-dessous ont été relevés le 25 décembre 2026. Vérifiez-les avant de commander.

| Dépense | Prix indicatif |
| --- | --- |
| Petit serveur | environ 5 à 12 € par mois, selon le fournisseur, l'engagement et la TVA |
| Nom de domaine en `.fr` | environ 10 € par an |

Selon le fournisseur, l'envoi d'e-mails peut aussi être payant.

La durée d'une installation et le temps d'entretien par mois n'ont pas encore été mesurés.

## Après l'installation

Quelqu'un doit s'occuper de l'application dans la durée.

- Configurer les [sauvegardes](sauvegardes.md). Elles sont chiffrées par une phrase secrète. Sans cette phrase, elles sont illisibles.
- Garder hors du serveur la phrase secrète et le fichier de réglages `.env`.
- Faire les [mises à jour](mise-a-jour.md), après une sauvegarde.
- [Restaurer](sauvegardes.md#restaurer) en cas de panne.
- Réserver l'accès au serveur à des personnes de confiance. Cet accès donne tous les droits sur l'application.

## Les données personnelles

L'application enregistre des noms et des adresses. Le RGPD, le règlement européen sur les données personnelles, s'applique. Cette partie n'est pas un avis juridique.

Avant d'ouvrir l'application aux personnes :

1. Voyez avec le diocèse qui est responsable du traitement. Demandez s'il y a un délégué à la protection des données (DPO). Il est obligatoire surtout pour les organismes publics et les traitements à grande échelle.
2. Inscrivez le fichier au [registre des traitements](https://www.cnil.fr/fr/RGPD-le-registre-des-activites-de-traitement).
3. Informez les personnes. La CNIL donne des [exemples de mentions d'information](https://www.cnil.fr/fr/passer-laction/rgpd-exemples-de-mentions-dinformation).
4. Choisissez la base légale, c'est-à-dire la raison qui autorise à enregistrer ces données.
5. Traitez comme sensibles les données qui peuvent révéler la religion.
6. Vérifiez qu'un contrat de sous-traitance vous lie à l'hébergeur (article 28 du RGPD). Il figure souvent dans ses conditions.
7. Pour les mineurs, recueillez l'accord des parents et saisissez le minimum. Voir la [recommandation de la CNIL sur l'accord parental](https://www.cnil.fr/fr/recommandation-4-rechercher-le-consentement-dun-parent-pour-les-mineurs-de-moins-de-15-ans).

L'application permet de rédiger les pages « Mentions légales », « Données personnelles » et « Cookies » (voir [Information et accord](../administration/information-et-accord.md)). Elle permet aussi de régler les durées de conservation et d'anonymiser un compte. L'effacement automatique doit être activé dans les réglages.

## Si vous ne pouvez pas l'installer

Essayez la démo pour voir si l'application vous convient. Cherchez ensuite une personne ou un service qui accepte de l'héberger pour vous.
