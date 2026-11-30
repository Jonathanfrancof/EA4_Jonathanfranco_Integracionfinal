USE jardineria_datamart;

-- 1. Ventas sin fecha
SELECT COUNT(*) AS Ventas_Sin_Fecha
FROM Fact_Ventas f
LEFT JOIN Dim_Tiempo t
    ON f.Id_Tiempo = t.Id_Tiempo
WHERE t.Id_Tiempo IS NULL;

-- 2. Ventas sin producto
SELECT COUNT(*) AS Ventas_Sin_Producto
FROM Fact_Ventas f
LEFT JOIN Dim_Producto p
    ON f.Id_Producto = p.Id_Producto
WHERE p.Id_Producto IS NULL;

-- 3. Ventas sin cliente
SELECT COUNT(*) AS Ventas_Sin_Cliente
FROM Fact_Ventas f
LEFT JOIN Dim_Cliente c
    ON f.Id_Cliente = c.Id_Cliente
WHERE c.Id_Cliente IS NULL;

-- 4. Ventas sin empleado
SELECT COUNT(*) AS Ventas_Sin_Empleado
FROM Fact_Ventas f
LEFT JOIN Dim_Empleado e
    ON f.Id_Empleado = e.Id_Empleado
WHERE f.Id_Empleado IS NOT NULL
AND e.Id_Empleado IS NULL;

-- 5. Resumen financiero
SELECT
    COUNT(*) AS Total_Ventas,
    SUM(Cantidad) AS Unidades_Vendidas,
    SUM(Monto_Venta) AS Ingresos_Totales,
    SUM(Costo_Total) AS Costos_Totales,
    SUM(Monto_Venta - Costo_Total) AS Margen_Bruto
FROM Fact_Ventas;