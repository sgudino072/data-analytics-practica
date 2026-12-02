-- ============================================================
-- MATERIA: Bases de Datos - Modulo 2 Unidad 1
-- ALUMNA: Sabrina Gudiño
-- FECHA: 02/12/2026
-- OBJETIVO: Diseño de estructura para sistema de gestión de ventas
-- MOTOR: PostgreSQL
-- ============================================================

-- 1. BORRADO DE TABLAS
DROP TABLE IF EXISTS productos;
DROP TABLE IF EXISTS clientes;

-- 2. CREACIÓN DE ESTRUCTURA DDL

-- TABLA CLIENTES
CREATE TABLE clientes (
    id_cliente INT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    perfil_bio TEXT,
    fecha_registro DATE NOT NULL
);

-- TABLA PRODUCTOS
CREATE TABLE productos (
    id_producto INT PRIMARY KEY,
    descripcion VARCHAR(255) NOT NULL,
    precio DECIMAL(10, 2) NOT NULL,
    esta_activo BOOLEAN NOT NULL
);

-- 3. CARGA INICIAL DML
INSERT INTO clientes (id_cliente, nombre, perfil_bio, fecha_registro) VALUES
(1, 'Ana Perez', 'Cliente frecuente', '2026-12-02');

INSERT INTO productos (id_producto, descripcion, precio, esta_activo) VALUES
(1, 'Galletitas de chocolate x 200g', 1500.50, TRUE);

-- 4. CONSULTAS DE VALIDACIÓN
SELECT * FROM clientes;
SELECT * FROM productos;

-- 5. EVIDENCIAS PARA LA RÚBRICA
SELECT COUNT(*) AS total_clientes FROM clientes;
SELECT COUNT(*) AS total_productos FROM productos;