# Configuration

Le fichier `.env`, à côté de `compose.yaml`, contient les réglages nécessaires au démarrage. Appliquez les modifications avec `docker compose up -d`. Seules les variables que `compose.yaml` transmet à l'application ont un effet. Les autres réglages (organisation, fuseau horaire, serveur d'e-mails, double authentification, conservation des données, sauvegardes) se font dans l'application, menu Réglages.

## Indispensables

| Variable | Défaut | Rôle |
| --- | --- | --- |
| `CLE_SECRETE` | aucun (obligatoire) | secret de l'application, 50 caractères au moins |
| `BASE_MDP` | aucun (obligatoire) | mot de passe de la base, 16 caractères au moins |
| `URL_PUBLIQUE` | `http://localhost:8000` | adresse du site, utilisée dans les e-mails et les QR codes ; seul son domaine est accepté |

Gardez une copie de `CLE_SECRETE` en lieu sûr, séparément des sauvegardes : elles ne la contiennent pas, et elle est utile pour [restaurer sur un serveur neuf](sauvegardes.md#sur-un-serveur-neuf). Elle chiffre les secrets de double authentification, ainsi que le mot de passe du serveur d'e-mails, les accès aux emplacements de sauvegarde et la phrase secrète des sauvegardes enregistrés dans les réglages. Si elle est perdue ou changée, tous les utilisateurs sont déconnectés et ces secrets sont à ressaisir.

## Sauvegardes

| Variable | Défaut | Rôle |
| --- | --- | --- |
| `DOSSIER_HOTE_SAUVEGARDES` | vide (volume `sauvegardes`) | [dossier du serveur](sauvegardes.md#dossier-du-serveur) recevant les sauvegardes ; chemin commençant par `/` ou `./` |

## Premier lancement

| Variable | Défaut | Rôle |
| --- | --- | --- |
| `JETON_INSTALLATION` | vide | jeton demandé par l'[assistant d'installation](docker-compose.md). Vide : l'application en calcule un et l'affiche dans `docker compose logs app` |

## Domaine accepté

L'application ne répond qu'aux requêtes adressées au domaine de `URL_PUBLIQUE`. Tout autre nom, y compris `localhost` ou l'adresse IP du serveur, reçoit une erreur 400, sauf si `URL_PUBLIQUE` le désigne. Avec la valeur par défaut, ouvrez `http://localhost:8000` et non `http://127.0.0.1:8000`.

## Réseau et HTTPS

| Variable | Défaut | Rôle |
| --- | --- | --- |
| `ECOUTE` | `127.0.0.1:8000` | adresse et port d'écoute de l'application sur le serveur |
| `COMPOSE_PROFILES` | vide | `https` : démarre le proxy HTTPS fourni |
| `DOMAINE` | `localhost` | nom de domaine du proxy fourni, identique à celui de `URL_PUBLIQUE` |
| `PROXYS_DE_CONFIANCE` | 1 si `URL_PUBLIQUE` est en https, sinon 0 | nombre de proxys devant l'application |
| `HSTS` | éteint | durée en secondes pendant laquelle le navigateur n'accepte que le HTTPS |
| `REDIRIGER_HTTPS` | éteint | `1` : l'application redirige HTTP vers HTTPS (inutile avec le proxy fourni) |
| `CSP` | bloquante | `signaler` : la politique de contenu ne fait que signaler dans la console du navigateur. À réserver au cas où un écran ne fonctionne plus, et à signaler comme anomalie. `appliquer` est sans effet |

`HSTS` et `REDIRIGER_HTTPS` n'agissent que si `URL_PUBLIQUE` commence par `https://`. Commencez par `HSTS=3600`, car les navigateurs qui ont reçu l'en-tête le conservent pendant la durée annoncée. Avec le HTTPS automatique, le générateur écrit `HSTS=31536000` (un an).

Laissez `ECOUTE` sur `127.0.0.1`. Avec une autre adresse, le port de l'application est joignable de l'extérieur et un visiteur peut falsifier son adresse IP. Limitez alors ce port à votre proxy avec un pare-feu ou, sans proxy, définissez `PROXYS_DE_CONFIANCE=0`.

## Variables reprises de la 0.1

`SMTP_HOTE`, `SMTP_PORT`, `SMTP_UTILISATEUR`, `SMTP_MDP`, `SMTP_EXPEDITEUR` et `FUSEAU` sont copiées en base une seule fois, au premier démarrage, puis ignorées. Le générateur ne demande ni le serveur d'e-mails ni le fuseau horaire. Si votre `.env` contient déjà ces variables, elles sont reprises lors de la [mise à jour](mise-a-jour.md). Le serveur d'e-mails se règle dans Réglages › Serveur d'e-mails, le fuseau dans Réglages › Langue et calendrier. `compose.yaml` transmet encore ces variables pendant la 0.2.0.

## Saisie des valeurs

Le générateur écrit les valeurs entre guillemets et échappe `\`, `"` et `$` par une barre oblique inverse. En saisie manuelle, entourez d'apostrophes toute valeur contenant `$` ou `#`.
