# HTTPS proxy

The application serves HTTP. To expose it on the internet, put in front of it a reverse proxy that provides HTTPS.

## Supplied proxy (Caddy)

In `.env`:

```
URL_PUBLIQUE=https://lmp.exemple.org
COMPOSE_PROFILES=https
DOMAINE=lmp.exemple.org
```

`DOMAINE` must be the domain of `URL_PUBLIQUE`, otherwise the application replies with a 400 error.

Run `docker compose up -d`. The certificate is obtained and renewed automatically; ports 80 and 443 must be open on the internet. While the application restarts, the proxy shows an "Unavailable" page which reloads by itself.

The [generator](https://setup.liturgicalmusicplanner.org/) adds `HSTS=31536000`. Browsers that have received this header will use only HTTPS for a year, with no way back.

## HSTS with your own proxy

HSTS is off by default. Once HTTPS is stable, turn it on [in `.env`](configuration.md) or on your proxy.

## Your own proxy

Leave `COMPOSE_PROFILES` empty and give the https address in `URL_PUBLIQUE`. The proxy must:

- pass on the `Host` header with the domain of `URL_PUBLIQUE`, otherwise the application replies with a 400 error;
- replace the `X-Forwarded-Proto` header (do not reuse the visitor's);
- add the visitor's address to `X-Forwarded-For`;
- accept large uploads (a PDF can weigh 500 MB by default, 1,000 MB at most, and several can be uploaded at once).

nginx example, to be adapted and placed in the https `server` block:

```nginx
location / {
    proxy_pass http://127.0.0.1:8000;
    proxy_set_header Host $host;
    proxy_set_header X-Forwarded-Proto $scheme;
    proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
    client_max_body_size 1100m;
}
```

If the proxy is on another machine, change `ECOUTE` so that it can reach the application, and restrict that port to the proxy with a firewall. If the port is open with no proxy in front, set `PROXYS_DE_CONFIANCE=0`.

## Number of proxies

Sign-in, forgotten password and the public pages limit the number of attempts per IP address. `PROXYS_DE_CONFIANCE` says how many proxies to trust in working out that address, for example 2 if a CDN or a second proxy sits in front of the first.

- Value too small: all visitors share the same limit.
- Value too large, or the application's port open to the internet alongside the proxy: a visitor can fake their address.
