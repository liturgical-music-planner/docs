# Un solo administrador

Gravedad: información.

## Qué significa

Solo hay una cuenta de administrador activa. Si pierde el acceso, habrá que intervenir en el servidor.

## Cómo corregirlo

Nombre un segundo administrador (en «Usuarios», página Permisos de la persona, casilla «Administrador: todos los permisos»), o en el servidor: `docker compose exec app python manage.py create_admin autre@email`.
