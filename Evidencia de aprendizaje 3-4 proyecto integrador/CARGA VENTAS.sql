
-- CARGA DE LA TABLA DE HECHOS

USE jardineria_datamart;

INSERT INTO Fact_Ventas (
    Id_Tiempo,
    Id_Producto,
    Id_Cliente,
    Id_Empleado,
    Id_Estado,
    Id_Pedido,
    Numero_Linea,
    Cantidad,
    Precio_Unidad,
    Monto_Venta,
    Costo_Total
)

SELECT
    CAST(DATE_FORMAT(pe.fecha_pedido, '%Y%m%d') AS UNSIGNED),
    de.ID_producto,
    pe.ID_cliente,
    cl.ID_empleado_rep_ventas,
    es.Id_Estado,
    pe.ID_pedido,
    de.numero_linea,
    de.cantidad,
    de.precio_unidad,
    (de.cantidad * de.precio_unidad),
    (de.cantidad * COALESCE(pr.precio_proveedor, 0))

FROM jardineria_staging.detalle_pedido de

INNER JOIN jardineria_staging.pedido pe
    ON de.ID_pedido = pe.ID_pedido

INNER JOIN jardineria_staging.cliente cl
    ON pe.ID_cliente = cl.ID_cliente

INNER JOIN jardineria_staging.producto pr
    ON de.ID_producto = pr.ID_producto

INNER JOIN jardineria_datamart.Dim_Estado_Pedido es
    ON CONVERT(pe.estado USING utf8mb4)
       COLLATE utf8mb4_unicode_ci
       =
       CONVERT(es.Estado USING utf8mb4)
       COLLATE utf8mb4_unicode_ci;
