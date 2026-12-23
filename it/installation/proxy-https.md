# Proxy HTTPS

L'applicazione risponde in HTTP. Per esporla su Internet, mettete davanti a essa un reverse proxy che gestisca l'HTTPS.

## Proxy fornito (Caddy)

In `.env`:

```
URL_PUBLIQUE=https://lmp.exemple.org
COMPOSE_PROFILES=https
DOMAINE=lmp.exemple.org
```

`DOMAINE` deve essere il dominio di `URL_PUBLIQUE`, altrimenti l'applicazione risponde con un errore 400.

Eseguite `docker compose up -d`. Il certificato è ottenuto e rinnovato automaticamente; le porte 80 e 443 devono essere aperte su Internet. Durante un riavvio dell'applicazione, il proxy mostra una pagina «Indisponible» che si ricarica da sola.

Il [generatore](https://setup.liturgicalmusicplanner.org/) aggiunge `HSTS=31536000`. I browser che hanno ricevuto questa intestazione useranno solo l'HTTPS per un anno, senza possibilità di tornare indietro.

## HSTS con il vostro proxy

HSTS è disattivato per impostazione predefinita. Quando l'HTTPS è stabile, attivatelo [in `.env`](configuration.md) o sul vostro proxy.

## Il vostro proxy

Lasciate `COMPOSE_PROFILES` vuoto e indicate l'indirizzo in https in `URL_PUBLIQUE`. Il proxy deve:

- trasmettere l'intestazione `Host` con il dominio di `URL_PUBLIQUE`, altrimenti l'applicazione risponde con un errore 400;
- sostituire l'intestazione `X-Forwarded-Proto` (senza riprendere quella del visitatore);
- aggiungere l'indirizzo del visitatore a `X-Forwarded-For`;
- accettare invii di grandi dimensioni (un PDF può pesare 500 MB per impostazione predefinita, al massimo 1 000 MB, e se ne possono caricare diversi insieme).

Esempio nginx, da adattare e inserire nel blocco `server` in https:

```nginx
location / {
    proxy_pass http://127.0.0.1:8000;
    proxy_set_header Host $host;
    proxy_set_header X-Forwarded-Proto $scheme;
    proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
    client_max_body_size 1100m;
}
```

Se il proxy è su un'altra macchina, modificate `ECOUTE` perché possa raggiungere l'applicazione e limitate questa porta al proxy con un firewall. Se la porta è aperta senza un proxy davanti, impostate `PROXYS_DE_CONFIANCE=0`.

## Numero di proxy

L'accesso, la password dimenticata e le pagine pubbliche limitano il numero di tentativi per indirizzo IP. `PROXYS_DE_CONFIANCE` indica di quanti proxy fidarsi per determinare questo indirizzo, per esempio 2 se un CDN o un secondo proxy precede il primo.

- Valore troppo basso: tutti i visitatori condividono lo stesso limite.
- Valore troppo alto, o porta dell'applicazione aperta a Internet accanto al proxy: un visitatore può falsificare il proprio indirizzo.
