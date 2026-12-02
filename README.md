# Proyecto Ventas Tech - Diseño de Base de Datos

**Alumna:** Sabrina Gudiño
**Materia:** Bases de Datos - Módulo 2 Unidad 1
**Fecha:** 02/12/2026
**Motor utilizado:** PostgreSQL

## 1. Caso de Negocio
Sistema de gestión de ventas. Necesitamos guardar quiénes son los clientes y qué productos tenemos a la venta.

## 2. Arquitectura del Esquema
- **clientes:** id_cliente (PK), nombre, perfil_bio, fecha_registro
- **productos:** id_producto (PK), descripcion, precio, esta_activo

## 3. Instrucciones de Ejecución - Paso a paso

**Entorno:** PostgreSQL

1. Abrir PostgreSQL
2. Abrir el archivo `modulo2_unidad1_diseno.sql`
3. Apretar Ejecutar / Run todo el script de punta a punta.
4. El script ya incluye `DROP TABLE IF EXISTS`, por lo que se puede ejecutar muchas veces sin error.
5. Al final ejecutar las consultas de validación que están en el punto 4 y 5 del script.

## 4. Evidencias Verificables - Rúbrica

| Criterio que pide la consigna | Dónde se cumple | Evidencia esperada al ejecutar |
| :--- | :--- | :--- |
| Tabla `clientes` creada | `CREATE TABLE clientes` en el .sql | Al ejecutar `SELECT * FROM clientes;` devuelve 1 fila: Ana Perez |
| Tabla `productos` creada | `CREATE TABLE productos` en el .sql | Al ejecutar `SELECT * FROM productos;` devuelve 1 fila: Galletitas |
| Precio con DECIMAL, no FLOAT | `precio DECIMAL(10, 2)` | El precio se guarda exacto como 1500.50, sin redondeo |
| Columnas sin espacios ni caracteres especiales | Nombres como `id_cliente`, `fecha_registro` | El script corre sin error de sintaxis |
| Script se ejecuta sin errores | Incluye `DROP TABLE IF EXISTS` | Se puede correr 2 veces seguidas y no da error |

## 5. Resultado esperado
Al correr el final del script, debe aparecer:
- En `clientes`: 1 cliente
- En `productos`: 1 producto con precio 1500.50 y esta_activo = true