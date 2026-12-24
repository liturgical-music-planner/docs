# Journal

La page **Journal** est accessible aux personnes qui en ont le droit. Chaque ligne correspond à une action : date, niveau, utilisateur, module, action, élément, détail. Elle permet la recherche par mot, le filtrage par niveau (celui choisi et les plus graves) ou par module, et le tri par colonne.

| Niveau | Ce qui est inscrit | Conservation par défaut |
|---|---|---|
| Critical | Page en échec (détail technique dans `docker compose logs app`), connexion bloquée après trop de mots de passe faux. | 180 jours |
| Warning | En plus : droits, liens d'accès, comptes désactivés, suppressions, et toute modification d'un élément passé (avec l'ancienne valeur). | 90 jours |
| Info | En plus : publications, annulations, changements de réglages, comptes créés. Niveau par défaut. | 30 jours |
| Debug | En plus : chaque création, modification et affectation. Le journal grossit vite. | 15 jours |

Le niveau se choisit dans Réglages › Journal et débogage. Il ne s'applique qu'aux nouvelles lignes, et les niveaux inférieurs ne sont pas affichés. Les mots de passe, téléphones, motifs d'absence et contacts ne sont jamais recopiés ; seul leur changement est noté.

Les durées de conservation se règlent au même endroit, en jours, une par niveau (0 : jamais effacé), sans plafond commun. La CNIL recommande de conserver un journal de 6 mois à 1 an. Les lignes expirées sont effacées une fois par jour, à la première visite. Le journal est stocké en base et compris dans les sauvegardes ; aucune rotation de fichiers n'est à prévoir.
