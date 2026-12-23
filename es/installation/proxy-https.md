# Proxy HTTPS

La aplicación sirve HTTP. Para exponerla en Internet, ponga delante un proxy inverso que se encargue del HTTPS.

## Proxy incluido (Caddy)

En `.env`:

```
URL_PUBLIQUE=https://lmp.exemple.org
COMPOSE_PROFILES=https
DOMAINE=lmp.exemple.org
```

`DOMAINE` debe ser el dominio de `URL_PUBLIQUE`; de lo contrario, la aplicación responde con un error 400.

Ejecute `docker compose up -d`. El certificado se obtiene y se renueva automáticamente; los puertos 80 y 443 deben estar abiertos en Internet. Durante un reinicio de la aplicación, el proxy muestra una página «Indisponible» (no disponible) que se recarga sola.

El [generador](https://setup.liturgicalmusicplanner.org/) añade `HSTS=31536000`. Los navegadores que han recibido este encabezado solo usarán HTTPS durante un año, sin vuelta atrás posible.

## HSTS con su propio proxy

HSTS está desactivado de forma predeterminada. Cuando el HTTPS sea estable, actívelo [en `.env`](configuration.md) o en su proxy.

## Su propio proxy

Deje `COMPOSE_PROFILES` vacía e indique la dirección en https en `URL_PUBLIQUE`. El proxy debe:

- transmitir el encabezado `Host` con el dominio de `URL_PUBLIQUE`; de lo contrario, la aplicación responde con un error 400;
- sustituir el encabezado `X-Forwarded-Proto` (no reproducir el del visitante);
- añadir la dirección del visitante a `X-Forwarded-For`;
- aceptar envíos grandes (un PDF puede pesar 500 MB de forma predeterminada, 1 000 MB como máximo, y se pueden enviar varios a la vez).

Ejemplo para nginx, que debe adaptar y colocar en el bloque `server` en https:

```nginx
location / {
    proxy_pass http://127.0.0.1:8000;
    proxy_set_header Host $host;
    proxy_set_header X-Forwarded-Proto $scheme;
    proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
    client_max_body_size 1100m;
}
```

Si el proxy está en otra máquina, modifique `ECOUTE` para que pueda llegar a la aplicación y limite ese puerto al proxy con un cortafuegos. Si el puerto está abierto sin proxy delante, defina `PROXYS_DE_CONFIANCE=0`.

## Número de proxys

La conexión, la contraseña olvidada y las páginas públicas limitan el número de intentos por dirección IP. `PROXYS_DE_CONFIANCE` indica en cuántos proxys confiar para determinar esa dirección, por ejemplo 2 si un CDN o un segundo proxy precede al primero.

- Valor demasiado pequeño: todos los visitantes comparten el mismo límite.
- Valor demasiado grande, o puerto de la aplicación abierto a Internet junto al proxy: un visitante puede falsificar su dirección.
