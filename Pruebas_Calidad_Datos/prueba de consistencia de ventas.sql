
-- PRUEBA 4: CONSISTENCIA DE VENTAS

SELECT
    Id_Pedido,
    Numero_Linea,
    Cantidad,
    Precio_Unidad,
    Monto_Venta,
    Costo_Total

FROM Fact_Ventas

WHERE
    Cantidad <= 0
    OR Precio_Unidad < 0
    OR Monto_Venta < 0
    OR Costo_Total < 0
    OR ABS(Monto_Venta - (Cantidad * Precio_Unidad)) > 0.01;
