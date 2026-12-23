# Dirección distinta de la dirección pública

Gravedad: advertencia.

## Qué significa

Está consultando el sitio con una dirección distinta de `URL_PUBLIQUE`, por ejemplo con otro puerto. Los enlaces de los correos y los códigos QR llevan a esta última. Otro dominio se rechaza con un error 400.

## Cómo corregirlo

Si `URL_PUBLIQUE` es errónea, corríjala en `.env`. Aplíquelo con `docker compose up -d`. Si no, use la dirección pública. Detrás de su propio proxy, compruebe que transmite el encabezado `Host`.
