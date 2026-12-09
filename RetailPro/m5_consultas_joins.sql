/* Pre-entrega 5: Consultas con JOINs
   Base de datos del proyecto: Ventas_Tech_DB
   Ejecutar luego de crear/cargar el esquema de M3.
*/
USE Ventas_Tech_DB;
GO

-- 1) Detalle de ventas con información descriptiva de clientes, productos y categorías.
SELECT
    v.fecha_venta,
    c.id_cliente,
    c.nombre AS nombre_cliente,
    c.email,
    c.ciudad,
    p.nombre_producto,
    cat.nombre_categoria,
    v.cantidad,
    v.precio_unitario,
    CAST(v.cantidad * v.precio_unitario AS DECIMAL(12, 2)) AS total_venta
FROM ventas AS v
INNER JOIN clientes AS c
    ON c.id_cliente = v.id_cliente
INNER JOIN productos AS p
    ON p.id_producto = v.id_producto
INNER JOIN categorias AS cat
    ON cat.id_categoria = p.id_categoria
ORDER BY v.fecha_venta, c.nombre;
-- Hallazgo: las 10 ventas quedan vinculadas a cliente, producto y categoría; el importe total del conjunto es $6.444.

-- 2) Clientes registrados que todavía no tienen ventas.
SELECT
    c.nombre,
    c.email,
    c.fecha_registro
FROM clientes AS c
LEFT JOIN ventas AS v
    ON v.id_cliente = c.id_cliente
WHERE v.id_venta IS NULL
ORDER BY c.nombre;
-- Hallazgo: la consulta no devuelve clientes sin ventas. En esta muestra no hay casos pendientes para una campaña de conversión del CRM.

-- 3) Productos del catálogo que todavía no aparecen en ventas.
SELECT
    p.nombre_producto,
    cat.nombre_categoria,
    p.precio
FROM productos AS p
INNER JOIN categorias AS cat
    ON cat.id_categoria = p.id_categoria
LEFT JOIN ventas AS v
    ON v.id_producto = p.id_producto
WHERE v.id_venta IS NULL
ORDER BY p.nombre_producto;
-- Hallazgo: la consulta no devuelve productos sin ventas. En esta muestra todo el catálogo tuvo movimiento; no hay artículos sin venta para priorizar en una acción comercial.

-- 4) Consolidado de ventas por dos canales de análisis creados para el ejercicio.
-- La tabla ventas no contiene un campo de canal/origen; por eso las etiquetas separan períodos de fecha y no representan canales reales.
SELECT
    consolidado.canal,
    COUNT(*) AS cantidad_ventas,
    CAST(SUM(consolidado.total_venta) AS DECIMAL(12, 2)) AS total_ventas
FROM (
    SELECT
        v.fecha_venta,
        CAST(v.cantidad * v.precio_unitario AS DECIMAL(12, 2)) AS total_venta,
        CAST('Período 1 (días 1-10)' AS VARCHAR(40)) AS canal
    FROM ventas AS v
    WHERE v.fecha_venta >= '2024-03-01'
      AND v.fecha_venta <  '2024-03-11'

    UNION ALL

    SELECT
        v.fecha_venta,
        CAST(v.cantidad * v.precio_unitario AS DECIMAL(12, 2)) AS total_venta,
        CAST('Período 2 (días 11-fin de mes)' AS VARCHAR(40)) AS canal
    FROM ventas AS v
    WHERE v.fecha_venta >= '2024-03-11'
      AND v.fecha_venta <  '2024-04-01'
) AS consolidado
GROUP BY consolidado.canal
ORDER BY consolidado.canal;
-- Hallazgo: el período 1 suma $3.620 y el período 2 $2.824; el primero supera al segundo por $796. Las etiquetas son períodos de análisis, no canales registrados.
