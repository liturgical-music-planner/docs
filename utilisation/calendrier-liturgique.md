# Calendrier liturgique

Le planning et chaque office affichent le jour liturgique : nom, rang, couleur et mémoires au choix. La page d'un office ajoute l'année des lectures (A, B, C, ou paire / impaire en semaine du temps ordinaire).

La page **Calendrier liturgique** (droit donné au maître de chapelle) présente le calendrier par semaine, mois ou année. Cliquez sur une célébration (toute la case) pour la modifier, ou sur le « + » d'un jour pour ajouter une célébration fixe. Quand plusieurs couleurs sont possibles (mémoires facultatives), le signet du jour est partagé ; sur un office, seule la couleur de la célébration retenue s'affiche.

## Mise en route

Dans l'onglet « Célébrations à régler », cliquez sur « Importer ou vérifier le calendrier ». La page liste les célébrations du calendrier de base (romain général et propre de France) qui manquent. Laissez cochées celles que vous voulez, puis cliquez sur « Importer les célébrations cochées ». Sans import, seuls les dimanches, les temps et la Semaine sainte s'affichent.

L'[assistant de configuration](../administration/reglages.md#assistant-de-configuration) propose aussi cet import. Un bandeau le rappelle aux personnes qui gèrent le calendrier, tant qu'il est à importer ou à vérifier.

## Comparer avec AELF

Sur la même page, partie « Comparer avec AELF » :

1. Choisissez une période d'un an au plus et cliquez sur « Préparer l'aperçu ». La lecture continue en arrière-plan : comptez six minutes pour un an.
2. L'aperçu montre les jours différents. Cochez ceux à reprendre, puis « Appliquer les jours cochés ». Les autres restent tels quels et ne sont plus proposés, sauf nouvel aperçu. « Tout ignorer » n'en reprend aucun.

Rien ne change sans votre accord. Vos ajouts, modifications et suppressions l'emportent toujours. Ces jours sont listés sous « Gardés tels quels ». Si vous retirez votre changement, la version d'AELF attend votre accord. Les célébrations choisies sur les offices sont gardées. Seuls le nom, le rang et la couleur sont enregistrés, jamais un texte.

Le bouton « Revenir au calendrier calculé » retire tout ce qui a été repris d'AELF. Vos célébrations ne changent pas. Sans réponse d'AELF, ou au-delà de ce qu'il a publié (environ dix mois à l'avance), l'application calcule elle-même le calendrier.

L'application compare aussi chaque jour les dates qu'AELF vient de publier, après l'import du calendrier de base. Une différence est signalée par le bandeau et attend votre accord. Cette comparaison est activée par défaut et se désactive dans Réglages › Langue et calendrier. La zone (France par défaut) s'y règle aussi.

## Adapter

Les éléments importés sont modifiables et supprimables, et vous pouvez ajouter vos fêtes propres. Une date se définit de trois façons : le même jour chaque année, un dimanche à partir d'une date, ou un nombre de jours après Pâques.

| Usage | Réglage |
|---|---|
| Ascension le dimanche | Date « Selon Pâques », 42 jours au lieu de 39. |
| Fête-Dieu le jeudi | Date « Selon Pâques », 60 jours au lieu de 63. |
| Épiphanie le 6 janvier | Date « Le même jour chaque année ». Placer alors le Baptême du Seigneur au « premier dimanche à partir du 7 janvier ». |
| Dédicace de l'église, saint patron | Nouvelle célébration, rang « Solennité ». |

Un nouvel import propose aussi les célébrations que vous avez supprimées : décochez-les. Vos modifications et ajouts sont conservés. Les dimanches, les temps, la Semaine sainte, Pâques, la Pentecôte et Noël sont calculés et non modifiables.

## Choisir la célébration d'un office

Quand plusieurs célébrations sont possibles, la page de l'office en propose la liste ; sans choix, celle du jour s'applique. Chaque type d'office indique s'il propose ce choix, à activer par exemple pour les messes et non pour une procession.

| Jour | Choix proposés en plus |
|---|---|
| Veille de dimanche, de solennité ou de fête | La célébration du lendemain, anticipée la veille au soir. |
| 24 décembre | Messe de la veille au soir (« anticipée »), messe de la nuit. |
| 25 décembre | Messe de la nuit, de l'aurore. Sans choix : messe du jour. |
| Jeudi saint | Messe chrismale, messe en mémoire de la Cène. |
| Samedi saint, Pâques | Veillée pascale. |
| Jour avec mémoires facultatives | Chacune de ces mémoires. |
| Samedi du temps ordinaire, sans mémoire obligatoire ni fête | Mémoire de la Vierge Marie. |

Pour une série, cochez « Messe anticipée » à la création. L'option s'applique aux veilles de dimanche et de solennité, sauf si le jour même est plus important (le 15 août un samedi, par exemple). Les veilles de simples fêtes se choisissent office par office.

Si un office change de date et que la célébration choisie n'est plus possible, celle du jour la remplace.

## Concurrence de deux célébrations

- Une solennité empêchée est reportée au jour libre le plus proche (au lendemain si c'est un dimanche). La page du calendrier indique le report.
- Une fête ou une mémoire empêchée est omise cette année-là.
- Pendant le Carême et du 17 au 24 décembre, les mémoires deviennent facultatives.
- À rang égal, une fête ou une mémoire que vous avez ajoutée passe avant celle du calendrier de base. Une solennité ajoutée le même jour qu'une solennité du calendrier de base est reportée.

```{note}
Les calculs ont été comparés à ceux publiés par l'AELF de janvier 2022 à octobre 2027. Les noms et les rangs restent à faire relire par une personne compétente.
```
