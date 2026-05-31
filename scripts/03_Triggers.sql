/*******************************************************************************
   BLOQUE 4: DISPARADORES AUTOMATIZADOS (TRIGGERS DE CALIDAD)
*******************************************************************************/
USE ACTIVILOG_QA
GO

CREATE TRIGGER Tgr_EvaluacionAlumno
ON EvaluacionDesempeño
FOR INSERT, UPDATE
AS
BEGIN
    -- Evitamos interferencias con los conteos de filas de SQL Server
    SET NOCOUNT ON;

    -- Actualizamos DesempeñoAlumno directamente usando una subconsulta agrupada
    -- Esto procesa cada ID de forma independiente al mismo tiempo, sin importar el volumen
    UPDATE DA
    SET 
        DA.ValorNumericoF = T.Promedio,
        DA.NivelDesempeño = CASE 
            WHEN T.Promedio >= 0.00 AND T.Promedio <= 0.99 THEN 'INSUFICIENTE'
            WHEN T.Promedio >= 1.00 AND T.Promedio <= 1.99 THEN 'SUFICIENTE'
            WHEN T.Promedio >= 2.00 AND T.Promedio <= 2.99 THEN 'BUENO'
            WHEN T.Promedio >= 3.00 AND T.Promedio <= 3.99 THEN 'NOTABLE'
            WHEN T.Promedio = 4.00 THEN 'EXCELENTE'
        END
    FROM DesempeñoAlumno DA
    INNER JOIN (
        -- Esta subconsulta calcula el promedio para cada IdNivelDesempeño que fue afectado
        SELECT IdNivelDesempeño, AVG(ValorNumerico) AS Promedio
        FROM EvaluacionDesempeño
        WHERE IdNivelDesempeño IN (SELECT IdNivelDesempeño FROM inserted)
        GROUP BY IdNivelDesempeño
    ) T ON DA.IdNivelDesempeño = T.IdNivelDesempeño;
END
GO


-- Esto actualiza el valor numérico a sí mismo, obligando al trigger a detonarse para todos los alumnos
UPDATE EvaluacionDesempeño
SET ValorNumerico = ValorNumerico;
GO