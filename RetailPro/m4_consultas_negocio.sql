USE Ventas_Tech_DB;

-- M4 - Consultas de Negocio - RetailPro

-- Consulta 1 - Resumen mensual
SELECT MONTH(fecha_venta) AS mes,
SUM(cantidad * precio_unitario) AS total_facturado,
COUNT(*) AS cantidad_pedidos,
AVG(cantidad * precio_unitario) AS ticket_promedio
FROM ventas
GROUP BY MONTH(fecha_venta)
ORDER BY mes;

-- Consulta 2 - Top 5 productos
SELECT TOP 5 id_producto,
SUM(cantidad) AS unidades_vendidas,
SUM(cantidad * precio_unitario) AS total_facturado
FROM ventas
GROUP BY id_producto
ORDER BY total_facturado DESC;

-- Consulta 3 - Clientes recurrentes
SELECT id_cliente,
COUNT(*) AS cantidad_pedidos,
SUM(cantidad * precio_unitario) AS total_gastado
FROM ventas
GROUP BY id_cliente
HAVING COUNT(*) > 1
ORDER BY total_gastado DESC;

-- Consulta 4 - Por encima / por debajo del promedio
WITH totales AS (
  SELECT id_producto, SUM(cantidad * precio_unitario) AS total_facturado
  FROM ventas GROUP BY id_producto
),
promedio AS (SELECT AVG(total_facturado) AS prom FROM totales)
SELECT t.id_producto, t.total_facturado,
CASE WHEN t.total_facturado > p.prom THEN 'Por encima' ELSE 'Por debajo' END AS comparacion
FROM totales t, promedio p
ORDER BY t.total_facturado DESC;

-- HALLAZGOS:
-- 1. En marzo se facturaron $6444 con 10 pedidos y ticket promedio $644.40
-- 2. El producto que mas factura es la Laptop ($3600). El Mouse es el que mas unidades vende (13) pero factura poco ($364)
-- 3. Todos los clientes son recurrentes (2 pedidos c/u). La que mas gasto es Maria Gomez ($2640)
-- 4. Solo 2 productos estan por encima del promedio ($1074): Laptop y Monitor.
-- Conclusion: Hacer combos para vender mas los productos flojos y no depender solo de la Laptop.
