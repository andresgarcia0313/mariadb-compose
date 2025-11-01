-- Script de prueba de conexión a MariaDB
-- Ejecutar con: mysql -h 127.0.0.1 -P 3306 -u myuser -p < test_connection.sql

-- Mostrar información de la versión
SELECT VERSION() AS 'Versión de MariaDB';

-- Mostrar usuario actual
SELECT USER() AS 'Usuario Conectado', DATABASE() AS 'Base de Datos Actual';

-- Mostrar bases de datos disponibles
SHOW DATABASES;

-- Usar la base de datos del proyecto
USE mydb;

-- Crear una tabla de prueba
CREATE TABLE IF NOT EXISTS test_table (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    descripcion TEXT,
    fecha_creacion TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Insertar datos de prueba
INSERT INTO test_table (nombre, descripcion) VALUES
    ('Prueba 1', 'Primera prueba de conexión'),
    ('Prueba 2', 'Segunda prueba de conexión'),
    ('Prueba 3', 'Tercera prueba de conexión');

-- Consultar datos insertados
SELECT * FROM test_table;

-- Mostrar estructura de la tabla
DESCRIBE test_table;

-- Mostrar tablas en la base de datos
SHOW TABLES;

-- Mostrar información del servidor
SHOW STATUS LIKE 'Uptime';
SHOW VARIABLES LIKE 'max_connections';

-- Mensaje de éxito
SELECT '¡Conexión exitosa! La base de datos está funcionando correctamente.' AS 'Resultado';