
USE jardineria_datamart;

-- PRUEBA 1: COMPLETITUD DE FACT_VENTAS

SELECT
    COUNT(*) AS Total_Registros,

    SUM(CASE WHEN Id_Tiempo IS NULL THEN 1 ELSE 0 END) AS Tiempo_Nulo,

    SUM(CASE WHEN Id_Producto IS NULL THEN 1 ELSE 0 END) AS Producto_Nulo,

    SUM(CASE WHEN Id_Cliente IS NULL THEN 1 ELSE 0 END) AS Cliente_Nulo,

    SUM(CASE WHEN Id_Empleado IS NULL THEN 1 ELSE 0 END) AS Empleado_Nulo,

    SUM(CASE WHEN Id_Estado IS NULL THEN 1 ELSE 0 END) AS Estado_Nulo,

    SUM(CASE WHEN Cantidad IS NULL THEN 1 ELSE 0 END) AS Cantidad_Nula,

    SUM(CASE WHEN Monto_Venta IS NULL THEN 1 ELSE 0 END) AS Monto_Nulo

FROM Fact_Ventas;
