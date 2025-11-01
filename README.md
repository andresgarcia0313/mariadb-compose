# MariaDB Docker Compose

Despliegue de MariaDB con persistencia de datos usando Docker Compose.

## Requisitos Previos

- Docker
- Docker Compose

## Configuración Inicial

1. Copiar el archivo de ejemplo de variables de entorno:
```bash
cp .env.example .env
```

2. Editar el archivo `.env` y personalizar las credenciales:
```bash
# Nombre del proyecto
COMPOSE_PROJECT_NAME=mariadb

# Credenciales de MariaDB
MYSQL_ROOT_PASSWORD=rootpassword
MYSQL_DATABASE=mydb
MYSQL_USER=myuser
MYSQL_PASSWORD=mypassword

# Puerto del host
MARIADB_PORT=3306
```

**IMPORTANTE: Cambiar estas credenciales antes de usar en producción**

## Inicio Rápido

```bash
# Iniciar el servicio
docker-compose up -d

# Detener el servicio
docker-compose down

# Ver logs
docker-compose logs -f mariadb
```

## Variables de Entorno

| Variable | Descripción | Valor por Defecto |
|----------|-------------|-------------------|
| `COMPOSE_PROJECT_NAME` | Nombre del proyecto y contenedor | `mariadb` |
| `MYSQL_ROOT_PASSWORD` | Contraseña del usuario root | `rootpassword` |
| `MYSQL_DATABASE` | Nombre de la base de datos | `mydb` |
| `MYSQL_USER` | Usuario de la base de datos | `myuser` |
| `MYSQL_PASSWORD` | Contraseña del usuario | `mypassword` |
| `MARIADB_PORT` | Puerto expuesto en el host | `3306` |

## Conexión a la Base de Datos

### Desde el host
```bash
# Conectar con el usuario creado
mysql -h 127.0.0.1 -P 3306 -u myuser -p
# Contraseña: mypassword (o la que hayas configurado en .env)

# Conectar como root
mysql -h 127.0.0.1 -P 3306 -u root -p
# Contraseña: rootpassword (o la que hayas configurado en .env)
```

### Desde el contenedor
```bash
# Acceder al contenedor
docker-compose exec mariadb bash

# Conectar a MariaDB desde dentro del contenedor
mysql -u root -p
```

## Backup y Restauración

```bash
# Crear backup
docker-compose exec mariadb mysqldump -u root -p${MYSQL_ROOT_PASSWORD} ${MYSQL_DATABASE} > backup_$(date +%Y%m%d_%H%M%S).sql

# Restaurar desde backup
docker-compose exec -T mariadb mysql -u root -p${MYSQL_ROOT_PASSWORD} ${MYSQL_DATABASE} < backup.sql
```

## Persistencia de Datos

El volumen `mariadb_data` persiste los datos en `/var/lib/mysql`. Los datos permanecen incluso después de detener o eliminar el contenedor.

```bash
# Ver información del volumen
docker volume inspect mariadb_mariadb_data

# Listar todos los volúmenes
docker volume ls

# Eliminar el volumen y todos los datos (PRECAUCIÓN)
docker-compose down -v
```

## Arquitectura

El proyecto utiliza:
- **Imagen**: `mariadb:latest`
- **Red**: `mariadb_network` (bridge)
- **Volumen**: `mariadb_data` (driver local)
- **Puerto**: Configurable mediante `MARIADB_PORT` (por defecto 3306)
- **Contenedor**: Nombre configurable mediante `COMPOSE_PROJECT_NAME`

## Resolución de Problemas

### El puerto 3306 ya está en uso
Si tienes otra instancia de MySQL/MariaDB ejecutándose, cambia el puerto en el archivo `.env`:
```bash
MARIADB_PORT=3307
```

### No se puede conectar desde el host
Verifica que el contenedor esté ejecutándose:
```bash
docker-compose ps
docker-compose logs mariadb
```

### Resetear la base de datos completamente
```bash
docker-compose down -v
docker-compose up -d
```

## Notas de Seguridad

- **NUNCA** uses las credenciales por defecto en producción
- Cambia todas las contraseñas en el archivo `.env`
- No subas el archivo `.env` al control de versiones (ya está en `.gitignore`)
- Considera usar Docker secrets para ambientes de producción