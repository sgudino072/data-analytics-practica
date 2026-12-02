-- Diseño de base de datos para sistema de gestión de ventas
-- Autora: Sabrina Gudiño

-- TABLA CLIENTES
-- Elegimos INT para el id porque es un número entero único por cliente.
-- VARCHAR(100) para nombre porque es texto corto y limitado.
-- TEXT para perfil_bio porque es texto largo, sin límite fijo.
-- DATE para fecha_registro porque solo necesitamos la fecha, sin hora.
CREATE TABLE clientes (
    id_cliente INT,
    nombre VARCHAR(100),
    perfil_bio TEXT,
    fecha_registro DATE
);

-- TABLA PRODUCTOS
-- INT para el id porque es un número entero único por producto.
-- VARCHAR(255) para descripcion porque es texto con un máximo definido.
-- DECIMAL(10, 2) para precio porque es dinero y necesitamos exactitud.
-- NUNCA usamos FLOAT para dinero porque redondea mal.
-- BOOLEAN para esta_activo porque solo tiene 2 valores: TRUE (a la venta) o FALSE (no a la venta).
CREATE TABLE productos (
    id_producto INT,
    descripcion VARCHAR(255),
    precio DECIMAL(10, 2),
    esta_activo BOOLEAN
);
