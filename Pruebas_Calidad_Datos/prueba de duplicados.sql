
-- PRUEBA 2: REGISTROS DUPLICADOS

SELECT
    Id_Pedido,
    Numero_Linea,
    COUNT(*) AS Repeticiones

FROM Fact_Ventas

GROUP BY Id_Pedido, Numero_Linea

HAVING COUNT(*) > 1;
