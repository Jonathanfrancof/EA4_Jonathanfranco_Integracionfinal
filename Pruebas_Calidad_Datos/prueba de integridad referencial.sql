
-- PRUEBA 3: INTEGRIDAD REFERENCIAL

SELECT
    COUNT(*) AS Registros_Sin_Dimension

FROM Fact_Ventas f

LEFT JOIN Dim_Tiempo t
    ON f.Id_Tiempo = t.Id_Tiempo

LEFT JOIN Dim_Producto p
    ON f.Id_Producto = p.Id_Producto

LEFT JOIN Dim_Cliente c
    ON f.Id_Cliente = c.Id_Cliente

LEFT JOIN Dim_Empleado e
    ON f.Id_Empleado = e.Id_Empleado

LEFT JOIN Dim_Estado_Pedido ep
    ON f.Id_Estado = ep.Id_Estado

WHERE
    t.Id_Tiempo IS NULL
    OR p.Id_Producto IS NULL
    OR c.Id_Cliente IS NULL
    OR e.Id_Empleado IS NULL
    OR ep.Id_Estado IS NULL;
