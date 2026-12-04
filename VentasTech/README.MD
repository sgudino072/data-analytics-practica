# Ventas Tech - TechStore

Base de datos `Ventas_Tech_DB` para el análisis de ventas de la tienda TechStore.

## Archivos
- `ventas_tech_db.sql`: Script completo con creación de tablas, datos y validación.

## Estructura
- `categorias`: 4 registros - Computación, Accesorios, Audio, Almacenamiento
- `clientes`: 5 registros
- `productos`: 6 registros
- `ventas`: 10 registros

## Relaciones
- `productos.id_categoria` -> `categorias.id_categoria`
- `ventas.id_cliente` -> `clientes.id_cliente`
- `ventas.id_producto` -> `productos.id_producto`

## Cómo ejecutar
1. Crear la base `Ventas_Tech_DB` en SQL Server Management Studio (SSMS).
2. Ejecutar el archivo `ventas_tech_db.sql`.
3. Verificar con los SELECT finales que devuelvan 4, 5, 6 y 10 filas.

## Validación
```sql
SELECT * FROM categorias; -- esperado: 4 filas
SELECT * FROM clientes;   -- esperado: 5 filas
SELECT * FROM productos;  -- esperado: 6 filas
SELECT * FROM ventas;     -- esperado: 10 filas