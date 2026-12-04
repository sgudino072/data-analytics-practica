-- BodegaTech - Script de Inventario
-- Autora: Sabri Gudino - Data Analytics

-- SECCION DDL
DROP TABLE IF EXISTS inventario;

CREATE TABLE inventario (
    -- INT para id_producto: es un numero entero, sin decimales. Ideal para IDs porque es rapido y no ocupa mucho.
    id_producto INT PRIMARY KEY,
    -- VARCHAR(100) para nombre_producto: es texto de largo variable. Puse 100 porque los nombres son cortos.
    nombre_producto VARCHAR(100) NOT NULL,
    -- VARCHAR(50) para categoria: tambien es texto, pero mas corto. Con 50 sobra para 'Computacion', 'Accesorios', etc.
    categoria VARCHAR(50) NOT NULL,
    -- DECIMAL(10,2) para precio_unitario: lo elegi porque es plata. DECIMAL guarda el valor exacto con 2 decimales, sin errores de redondeo como haria FLOAT.
    precio_unitario DECIMAL(10,2) NOT NULL,
    -- INT para stock_actual: es una cantidad entera, no puede haber 2.5 productos.
    stock_actual INT NOT NULL,
    -- INT para stock_minimo: igual, es una cantidad entera para saber cuando reponer.
    stock_minimo INT NOT NULL,
    -- DATE para fecha_ingreso: solo me interesa el dia que ingreso, no la hora. DATE guarda solo ano-mes-dia y ocupa menos que DATETIME.
    fecha_ingreso DATE NOT NULL,
    -- TINYINT para activo: solo necesito guardar 1 (activo) o 0 (inactivo). TINYINT es el tipo mas chiquito y ocupa solo 1 byte, no hace falta un INT entero para un si/no.
    activo TINYINT NOT NULL
);

-- SECCION DML
INSERT INTO inventario (id_producto, nombre_producto, categoria, precio_unitario, stock_actual, stock_minimo, fecha_ingreso, activo) VALUES
(1, 'Laptop Pro 15', 'Computacion', 1200.00, 15, 3, '2024-01-10', 1),
(2, 'Mouse Inalambrico', 'Accesorios', 28.00, 80, 10, '2024-01-10', 1),
(3, 'Monitor 4K 27"', 'Computacion', 450.00, 12, 2, '2024-01-15', 1),
(4, 'Teclado Mecanico', 'Accesorios', 95.00, 40, 5, '2024-01-15', 1),
(5, 'Laptop Basic 14', 'Computacion', 650.00, 20, 3, '2024-02-01', 1),
(6, 'Auriculares BT Pro', 'Audio', 120.00, 35, 5, '2024-02-01', 1),
(7, 'Hub USB-C 7 puertos', 'Accesorios', 45.00, 60, 10, '2024-02-10', 1),
(8, 'Webcam HD 1080p', 'Accesorios', 85.00, 25, 5, '2024-02-10', 1),
(9, 'SSD Externo 1TB', 'Almacenamiento', 130.00, 18, 3, '2024-03-01', 1),
(10, 'Parlante Bluetooth', 'Audio', 60.00, 45, 8, '2024-03-01', 1);

-- Ventas del dia: Laptop Pro 15, tenia 15, se vendieron 3, queda 12
UPDATE inventario SET stock_actual = stock_actual - 3 WHERE id_producto = 1;
-- Mouse Inalambrico, tenia 80, se vendieron 12, queda 68
UPDATE inventario SET stock_actual = stock_actual - 12 WHERE id_producto = 2;
-- Auriculares BT Pro, tenia 35, se vendieron 5, queda 30
UPDATE inventario SET stock_actual = stock_actual - 5 WHERE id_producto = 6;

-- Webcam descontinuada, la marcamos como inactiva (0)
UPDATE inventario SET activo = 0 WHERE id_producto = 8;

-- Validacion final
SELECT * FROM inventario;
