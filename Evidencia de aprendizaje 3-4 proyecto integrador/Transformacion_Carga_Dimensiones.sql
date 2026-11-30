

-- EVIDENCIA 3 - PROCESO ETL


USE jardineria_datamart;

-- 1. PREPARACION DEL DATA MART PARA UNA RECARGA COMPLETA


DELETE FROM Fact_Ventas;
DELETE FROM Dim_Tiempo;
DELETE FROM Dim_Producto;
DELETE FROM Dim_Cliente;
DELETE FROM Dim_Empleado;
DELETE FROM Dim_Estado_Pedido;


-- 2. CARGAR DIMENSION TIEMPO

INSERT INTO Dim_Tiempo (
    Id_Tiempo,
    Fecha,
    Dia,
    Mes,
    Nombre_Mes,
    Trimestre,
    Semestre,
    Anio,
    Dia_Semana
)
SELECT DISTINCT
    CAST(DATE_FORMAT(fecha_pedido, '%Y%m%d') AS UNSIGNED),
    fecha_pedido,
    DAY(fecha_pedido),
    MONTH(fecha_pedido),

    CASE MONTH(fecha_pedido)
        WHEN 1 THEN 'Enero'
        WHEN 2 THEN 'Febrero'
        WHEN 3 THEN 'Marzo'
        WHEN 4 THEN 'Abril'
        WHEN 5 THEN 'Mayo'
        WHEN 6 THEN 'Junio'
        WHEN 7 THEN 'Julio'
        WHEN 8 THEN 'Agosto'
        WHEN 9 THEN 'Septiembre'
        WHEN 10 THEN 'Octubre'
        WHEN 11 THEN 'Noviembre'
        WHEN 12 THEN 'Diciembre'
    END,

    QUARTER(fecha_pedido),

    CASE
        WHEN MONTH(fecha_pedido) <= 6 THEN 1
        ELSE 2
    END,

    YEAR(fecha_pedido),

    CASE DAYOFWEEK(fecha_pedido)
        WHEN 1 THEN 'Domingo'
        WHEN 2 THEN 'Lunes'
        WHEN 3 THEN 'Martes'
        WHEN 4 THEN 'Miercoles'
        WHEN 5 THEN 'Jueves'
        WHEN 6 THEN 'Viernes'
        WHEN 7 THEN 'Sabado'
    END

FROM jardineria_staging.pedido;


-- 3.  DIMENSION PRODUCTO


INSERT INTO Dim_Producto (
    Id_Producto,
    Codigo_Producto,
    Nombre,
    Id_Categoria,
    Desc_Categoria,
    Dimensiones,
    Proveedor,
    Cantidad_En_Stock,
    Precio_Venta,
    Precio_Proveedor
)
SELECT
    p.ID_producto,
    p.CodigoProducto,
    p.nombre,
    c.Id_Categoria,
    c.Desc_Categoria,
    p.dimensiones,
    p.proveedor,
    p.cantidad_en_stock,
    p.precio_venta,
    p.precio_proveedor

FROM jardineria_staging.producto p

INNER JOIN jardineria_staging.Categoria_producto c
    ON p.Categoria = c.Id_Categoria;


-- 4. DIMENSION CLIENTE


INSERT INTO Dim_Cliente (
    Id_Cliente,
    Nombre_Cliente,
    Nombre_Contacto,
    Apellido_Contacto,
    Ciudad,
    Region,
    Pais,
    Codigo_Postal,
    Limite_Credito
)
SELECT
    ID_cliente,
    nombre_cliente,
    nombre_contacto,
    apellido_contacto,
    ciudad,
    region,
    pais,
    codigo_postal,
    limite_credito

FROM jardineria_staging.cliente;


-- 5. DIMENSION EMPLEADO


INSERT INTO Dim_Empleado (
    Id_Empleado,
    Nombre,
    Apellido1,
    Apellido2,
    Puesto,
    Email,
    Ciudad_Oficina,
    Pais_Oficina
)
SELECT
    e.ID_empleado,
    e.nombre,
    e.apellido1,
    e.apellido2,
    e.puesto,
    e.email,
    o.ciudad,
    o.pais

FROM jardineria_staging.empleado e

LEFT JOIN jardineria_staging.oficina o
    ON e.ID_oficina = o.ID_oficina;

-- 6. CARGAR DIMENSION ESTADO DEL PEDIDO

INSERT INTO Dim_Estado_Pedido (Estado)
SELECT DISTINCT
    estado
FROM jardineria_staging.pedido
WHERE estado IS NOT NULL;



