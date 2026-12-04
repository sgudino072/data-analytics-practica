# BodegaTech — Inventario en SQL | DDL y DML

**Autora:** Sabri Gudiño
**Materia:** Data Analytics
**Fecha:** 04/12/2026
**Archivo principal:** inventario_bodegatech.sql
**Motor:** SQL Server (SSMS)

## 1. Objetivo
Migrar el inventario de BodegaTech, que estaba en un Excel desorganizado, a una base de datos SQL bien estructurada. Cargar los productos y reflejar las operaciones del día.

## 2. ¿Qué hace este script?
1. **DDL - Crea la estructura:** Elimina la tabla si ya existe y crea la tabla `inventario` con su clave primaria.
2. **DML - Carga los datos:** Inserta los 10 productos iniciales.
3. **DML - Actualiza el stock:** Resta las ventas del día.
4. **DML - Marca descontinuado:** Marca la Webcam como inactiva.
5. **Validación:** Muestra la tabla completa para verificar.

## 3. ¿Cómo se ejecuta?
1. Abrir `inventario_bodegatech.sql` en SSMS.
2. Ejecutar todo el script (F5).
3. Verificar que no dé errores y que el último SELECT muestre 10 filas.

## 4. Resultados esperados
- **Laptop Pro 15 (id 1):** stock final = 12
- **Mouse Inalámbrico (id 2):** stock final = 68
- **Auriculares BT Pro (id 6):** stock final = 30
- **Webcam HD 1080p (id 8):** activo = 0 (descontinuada)

## 5. Decisiones importantes
- **Precio con DECIMAL(10,2), nunca FLOAT:** Para que la plata no tenga errores de redondeo.
- **UPDATE siempre con WHERE id_producto = X:** Sin WHERE se cambiaría el stock de todos.
- **DROP TABLE IF EXISTS al inicio:** Permite volver a ejecutar sin error.