# Configuration

L'installation se configure dans le fichier `.env`, à côté de `compose.yaml`. Appliquez les modifications avec `docker compose up -d`. Seules les variables que `compose.yaml` transmet à l'application ont un effet.

## Indispensables

| Variable | Défaut | Rôle |
| --- | --- | --- |
| `CLE_SECRETE` | aucun (obligatoire) | secret de l'application, 50 caractères au moins |
| `BASE_MDP` | aucun (obligatoire) | mot de passe de la base, 16 caractères au moins |
| `URL_PUBLIQUE` | `http://localhost:8000` | adresse du site, utilisée dans les e-mails et les QR codes ; seul ce nom d'hôte (et `localhost`) est accepté |
| `FUSEAU` | `Europe/Paris` | fuseau horaire |

Conservez `CLE_SECRETE` avec les sauvegardes. Elle chiffre les secrets de double authentification, ainsi que le mot de passe de la destination et la phrase secrète des sauvegardes enregistrés dans les réglages. Si elle est perdue ou changée, tous les utilisateurs sont déconnectés et ces secrets sont à ressaisir.

## Réseau et HTTPS

| Variable | Défaut | Rôle |
| --- | --- | --- |
| `ECOUTE` | `127.0.0.1:8000` | adresse et port d'écoute de l'application sur le serveur |
| `COMPOSE_PROFILES` | vide | `https` : démarre le proxy HTTPS fourni |
| `DOMAINE` | `localhost` | nom de domaine du proxy fourni |
| `PROXYS_DE_CONFIANCE` | 1 si `URL_PUBLIQUE` est en https, sinon 0 | nombre de proxys devant l'application |
| `HSTS` | éteint | durée en secondes pendant laquelle le navigateur n'accepte que le HTTPS |
| `REDIRIGER_HTTPS` | éteint | `1` : l'application redirige HTTP vers HTTPS (inutile avec le proxy fourni) |
| `CSP` | bloquante | `signaler` : la politique de contenu ne fait que signaler dans la console du navigateur. À réserver au cas où un écran ne fonctionne plus, et à signaler comme anomalie. `appliquer` est sans effet |

`HSTS` et `REDIRIGER_HTTPS` n'agissent que si `URL_PUBLIQUE` commence par `https://`. Commencez par `HSTS=3600`, car les navigateurs qui ont reçu l'en-tête le conservent pendant la durée annoncée. Avec le HTTPS automatique, le générateur écrit `HSTS=31536000` (un an).

Laissez `ECOUTE` sur `127.0.0.1`. Avec une autre adresse, le port de l'application est joignable de l'extérieur et un visiteur peut falsifier son adresse IP. Limitez alors ce port à votre proxy avec un pare-feu ou, sans proxy, définissez `PROXYS_DE_CONFIANCE=0`.

## E-mails

| Variable | Défaut | Rôle |
| --- | --- | --- |
| `SMTP_HOTE` | vide (pas d'e-mails) | serveur d'envoi |
| `SMTP_PORT` | `587` | port ; `465` utilise SSL. Sinon, TLS est activé quand un utilisateur est indiqué |
| `SMTP_UTILISATEUR` | vide | identifiant |
| `SMTP_MDP` | vide | mot de passe |
| `SMTP_EXPEDITEUR` | l'utilisateur SMTP, sinon `webmaster@localhost` | adresse d'expéditeur |

Le générateur écrit les valeurs entre guillemets et échappe `\`, `"` et `$` par une barre oblique inverse. En saisie manuelle, entourez d'apostrophes toute valeur contenant `$` ou `#`.

Les autres réglages (organisation, double authentification, conservation des données, sauvegardes) se font dans l'application, menu Réglages.
