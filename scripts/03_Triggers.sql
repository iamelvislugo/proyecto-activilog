/*******************************************************************************
   BLOQUE 4: DISPARADORES 
*******************************************************************************/
USE ACTIVILOG_FV
GO

CREATE TRIGGER Tgr_EvaluacionAlumno
ON EvaluacionDesempeño
FOR INSERT, UPDATE
AS
BEGIN
    -- Para evitar interferencias con los conteos de filas
    SET NOCOUNT ON;

    -- Actualiza el DesempeñoAlumno directamente mediante una subconsulta agrupada procesando cada ID de forma independiente sin importar el volumen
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
        -- Calcula el promedio para cada IdNivelDesempeño afectado
        SELECT IdNivelDesempeño, AVG(ValorNumerico) AS Promedio
        FROM EvaluacionDesempeño
        WHERE IdNivelDesempeño IN (SELECT IdNivelDesempeño FROM inserted)
        GROUP BY IdNivelDesempeño
    ) T ON DA.IdNivelDesempeño = T.IdNivelDesempeño;
END
GO


-- Actualiza de desempeño (ValorNumerico) para todos los alumnos
UPDATE EvaluacionDesempeño
SET ValorNumerico = ValorNumerico;
GO