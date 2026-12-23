# Copias de seguridad en el propio servidor

Gravedad: información.

## Qué significa

Las copias permanecen en una carpeta del servidor: no protegen de una avería de este.

## Cómo corregirlo

Añada una ubicación en otro servidor en Ajustes › Copias de seguridad, o copie periódicamente la carpeta en otro sitio: `docker compose cp app:/sauvegardes ./copie`. En este segundo caso, el mensaje sigue mostrándose.
