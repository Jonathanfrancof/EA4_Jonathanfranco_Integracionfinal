
-- EVIDENCIA 3 - PROCESO ETL
-- : EXTRACCION Y CARGA EN STAGING

-- Crear la base de datos si no existe
CREATE DATABASE IF NOT EXISTS jardineria_staging;

-- Seleccionar la base de datos
USE jardineria_staging;


-- 1.STAGING


CREATE TABLE IF NOT EXISTS oficina
LIKE jardineria.oficina;

CREATE TABLE IF NOT EXISTS empleado
LIKE jardineria.empleado;

CREATE TABLE IF NOT EXISTS Categoria_producto
LIKE jardineria.Categoria_producto;

CREATE TABLE IF NOT EXISTS cliente
LIKE jardineria.cliente;

CREATE TABLE IF NOT EXISTS pedido
LIKE jardineria.pedido;

CREATE TABLE IF NOT EXISTS producto
LIKE jardineria.producto;

CREATE TABLE IF NOT EXISTS detalle_pedido
LIKE jardineria.detalle_pedido;

CREATE TABLE IF NOT EXISTS pago
LIKE jardineria.pago;


-- 2. limpieza de duplicados 


SET FOREIGN_KEY_CHECKS = 0;

TRUNCATE TABLE detalle_pedido;
TRUNCATE TABLE pedido;
TRUNCATE TABLE pago;
TRUNCATE TABLE producto;
TRUNCATE TABLE cliente;
TRUNCATE TABLE Categoria_producto;
TRUNCATE TABLE empleado;
TRUNCATE TABLE oficina;

SET FOREIGN_KEY_CHECKS = 1;


-- 3. extraccion y carga de datos 


INSERT INTO oficina
SELECT * FROM jardineria.oficina;

INSERT INTO empleado
SELECT * FROM jardineria.empleado;

INSERT INTO Categoria_producto
SELECT * FROM jardineria.Categoria_producto;

INSERT INTO cliente
SELECT * FROM jardineria.cliente;

INSERT INTO pedido
SELECT * FROM jardineria.pedido;

INSERT INTO producto
SELECT * FROM jardineria.producto;

INSERT INTO detalle_pedido
SELECT * FROM jardineria.detalle_pedido;

INSERT INTO pago
SELECT * FROM jardineria.pago;


-- 4. verificacion de datos


SELECT 'oficina' AS Tabla, COUNT(*) AS Registros
FROM jardineria_staging.oficina

UNION ALL

SELECT 'empleado', COUNT(*)
FROM jardineria_staging.empleado

UNION ALL

SELECT 'Categoria_producto', COUNT(*)
FROM jardineria_staging.Categoria_producto

UNION ALL

SELECT 'cliente', COUNT(*)
FROM jardineria_staging.cliente

UNION ALL

SELECT 'pedido', COUNT(*)
FROM jardineria_staging.pedido

UNION ALL

SELECT 'producto', COUNT(*)
FROM jardineria_staging.producto

UNION ALL

SELECT 'detalle_pedido', COUNT(*)
FROM jardineria_staging.detalle_pedido

UNION ALL

SELECT 'pago', COUNT(*)
FROM jardineria_staging.pago;


