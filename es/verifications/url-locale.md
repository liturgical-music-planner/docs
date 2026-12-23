# La dirección pública sigue siendo local

Gravedad: advertencia.

## Qué significa

`URL_PUBLIQUE` designa `localhost`: los enlaces de los correos y los códigos QR no funcionan fuera del servidor. Es normal para una prueba en su ordenador.

## Cómo corregirlo

Ponga la dirección del sitio en `URL_PUBLIQUE` (`.env`). Aplíquelo con `docker compose up -d`.
