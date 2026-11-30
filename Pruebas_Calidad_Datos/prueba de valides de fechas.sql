
-- PRUEBA 5: VALIDEZ DE FECHAS

SELECT
    Id_Tiempo,
    Fecha,
    Dia,
    Mes,
    Anio

FROM Dim_Tiempo

WHERE
    Fecha IS NULL
    OR Dia <> DAY(Fecha)
    OR Mes <> MONTH(Fecha)
    OR Anio <> YEAR(Fecha);
