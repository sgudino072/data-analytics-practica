# Practica - DDL y DML en SQL: Administrando el inventario de BodegaTech

**Alumna:** Sabrina Gudino
**Materia:** Bases de Datos - Data Analytics
**Fecha:** 02/12/2026
**Motor utilizado:** SQL Server (SSMS)

## 1. Proposito
Crear la estructura, cargar el inventario inicial y mantenerlo actualizado cuando el negocio cambia. Recorrer el ciclo completo: definir la arquitectura con DDL y reflejar operaciones reales de stock con DML.

## 2. Contexto
BodegaTech es una empresa distribuidora de productos tecnologicos. El sistema anterior era una planilla de Excel desorganizada. La tarea es migrar el inventario a una base de datos SQL correctamente estructurada.

## 3. Tabla creada: inventario
- id_producto: INT - Identificador unico (PK)
- nombre_producto: VARCHAR(100)
- categoria: VARCHAR(50)
- precio_unitario: DECIMAL(10,2) - Precio en USD. Se usa DECIMAL y no FLOAT para no perder centavos
- stock_actual: INT
- stock_minimo: INT
- fecha_ingreso: DATE
- activo: TINYINT(1) - 1 = disponible, 0 = descontinuado

## 4. Secciones del script ddl_dml_bodega.sql
### DDL
- DROP TABLE IF EXISTS inventario
- CREATE TABLE inventario con PK en id_producto

### DML
- INSERT INTO con los 10 productos iniciales
- UPDATE ventas del dia:
    - Laptop Pro 15 (id 1): -3 unidades -> stock final 12
    - Mouse Inalambrico (id 2): -12 unidades -> stock final 68
    - Auriculares BT Pro (id 6): -5 unidades -> stock final 30
- UPDATE Webcam HD 1080p (id 8): activo = 0 por descontinuada
- SELECT * FROM inventario para validar

## 5. Como ejecutar
1. Abrir SQL Server Management Studio (SSMS)
2. Abrir el archivo ddl_dml_bodega.sql
3. Ejecutar (F5) y verificar que se muestran los 10 productos
