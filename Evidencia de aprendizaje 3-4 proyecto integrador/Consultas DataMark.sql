USE jardineria_datamart;

-- 1. Ventas por año
SELECT
    t.Anio,
    COUNT(*) AS Numero_Ventas,
    SUM(f.Monto_Venta) AS Ingresos
FROM Fact_Ventas f
INNER JOIN Dim_Tiempo t
    ON f.Id_Tiempo = t.Id_Tiempo
GROUP BY t.Anio
ORDER BY t.Anio;

-- 2. Ventas por país del cliente
SELECT
    c.Pais,
    COUNT(*) AS Numero_Ventas,
    SUM(f.Monto_Venta) AS Ingresos
FROM Fact_Ventas f
INNER JOIN Dim_Cliente c
    ON f.Id_Cliente = c.Id_Cliente
GROUP BY c.Pais
ORDER BY Ingresos DESC;

-- 3. Productos con mayores ingresos
SELECT
    p.Nombre,
    SUM(f.Cantidad) AS Unidades_Vendidas,
    SUM(f.Monto_Venta) AS Ingresos
FROM Fact_Ventas f
INNER JOIN Dim_Producto p
    ON f.Id_Producto = p.Id_Producto
GROUP BY p.Id_Producto, p.Nombre
ORDER BY Ingresos DESC
LIMIT 10;

-- 4. Ventas por estado del pedido
SELECT
    e.Estado,
    COUNT(*) AS Numero_Ventas,
    SUM(f.Monto_Venta) AS Ingresos
FROM Fact_Ventas f
INNER JOIN Dim_Estado_Pedido e
    ON f.Id_Estado = e.Id_Estado
GROUP BY e.Estado
ORDER BY Ingresos DESC;