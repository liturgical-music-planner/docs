# Número de proxys incoherente

Gravedad: advertencia.

## Qué significa

`PROXYS_DE_CONFIANCE` no corresponde a los proxys que atraviesa la petición:

- hay un proxy pero el valor es 0: todos los visitantes comparten el mismo límite de intentos;
- hay más proxys que el valor configurado;
- se espera un proxy pero falta el encabezado `X-Forwarded-For`.

## Cómo corregirlo

Configure en `.env` el número real de proxys (1 con el proxy incluido, 2 con un CDN delante, 0 sin proxy), o haga que su proxy transmita `X-Forwarded-For`. Aplíquelo con `docker compose up -d`.
