USE jardineria_datamart;

-- Verificar las dimensiones
SELECT 'Dim_Tiempo' AS Tabla, COUNT(*) AS Registros FROM Dim_Tiempo
UNION ALL
SELECT 'Dim_Producto', COUNT(*) FROM Dim_Producto
UNION ALL
SELECT 'Dim_Cliente', COUNT(*) FROM Dim_Cliente
UNION ALL
SELECT 'Dim_Empleado', COUNT(*) FROM Dim_Empleado
UNION ALL
SELECT 'Dim_Estado_Pedido', COUNT(*) FROM Dim_Estado_Pedido
UNION ALL
SELECT 'Fact_Ventas', COUNT(*) FROM Fact_Ventas;