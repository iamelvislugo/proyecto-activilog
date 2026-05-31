/*******************************************************************************
   BLOQUE 2: CONSULTAS RELACIONALES (QUERIES DE REPOSTERÍA Y QA)
*******************************************************************************/
USE ACTIVILOG_QA
GO

--------------------------------------------------------------------------------
-- 1. Lista de todas las actividades complementarias con sus respectivos instructores
--------------------------------------------------------------------------------
-- Explicación: Conectamos la actividad con su instructor usando la ClaveInstructor.
SELECT 
    AC.NombreActividad, 
    I.Nombres + ' ' + I.ApellidoPaterno + ' ' + I.ApellidoMaterno AS Instructor
FROM ActividadesComplementarias AC
INNER JOIN Instructores I ON AC.ClaveInstructor = I.ClaveInstructor;


--------------------------------------------------------------------------------
-- 2. Número total de grupos por cada actividad complementaria
--------------------------------------------------------------------------------
-- Explicación: Agrupamos por actividad y contamos cuántos registros de horarios (Grupos) tiene asociados.
SELECT 
    AC.NombreActividad, 
    COUNT(G.IdGrupo) AS TotalGrupos
FROM ActividadesComplementarias AC
INNER JOIN Grupos G ON AC.IdActividad = G.IdActividad
GROUP BY AC.NombreActividad;


--------------------------------------------------------------------------------
-- 3. Nombre del instructor y la cantidad de alumnos que tiene a cargo en cada grupo
--------------------------------------------------------------------------------
-- Explicación: Aquí hacemos el "caminito" completo de uniones: 
-- Instructores -> Actividades -> Grupos -> Inscripciones (DesempeñoAlumno).
SELECT 
    I.Nombres + ' ' + I.ApellidoPaterno + ' ' + I.ApellidoMaterno AS Instructor, 
    G.IdGrupo, 
    COUNT(DA.Matricula) AS TotalAlumnos
FROM Instructores I
INNER JOIN ActividadesComplementarias AC ON I.ClaveInstructor = AC.ClaveInstructor
INNER JOIN Grupos G ON AC.IdActividad = G.IdActividad
INNER JOIN DesempeñoAlumno DA ON G.IdGrupo = DA.IdGrupo
GROUP BY I.Nombres, I.ApellidoPaterno, I.ApellidoMaterno, G.IdGrupo;


--------------------------------------------------------------------------------
-- 4. Obtener la actividad complementaria con la mayor cantidad de estudiantes inscritos
--------------------------------------------------------------------------------
-- Explicación: TOP 1 junto con ORDER BY DESC nos devuelve únicamente la fila con el conteo más alto.
SELECT TOP 1 
    AC.NombreActividad, 
    COUNT(DA.Matricula) AS TotalEstudiantes
FROM ActividadesComplementarias AC
INNER JOIN Grupos G ON AC.IdActividad = G.IdActividad
INNER JOIN DesempeñoAlumno DA ON G.IdGrupo = DA.IdGrupo
GROUP BY AC.NombreActividad
ORDER BY TotalEstudiantes DESC;


--------------------------------------------------------------------------------
-- 5. Consulta Avanzada para el archivo de acreditación (CASEI)
--------------------------------------------------------------------------------
-- Explicación: Cruzamos Actividades, Grupos, Inscripciones y Alumnos. 
-- Usamos la condicional CASE para contar dinámicamente hombres y mujeres en una sola fila por carrera.
SELECT 
    AC.TipoTaller, 
    I.Nombres + ' ' + I.ApellidoPaterno + ' ' + I.ApellidoMaterno AS Instructor, 
    AC.NombreActividad,
    AL.Carrera, 
    SUM(CASE WHEN AL.Sexo = 'HOMBRE' THEN 1 ELSE 0 END) AS TotalHombres,
    SUM(CASE WHEN AL.Sexo = 'MUJER' THEN 1 ELSE 0 END) AS TotalMujeres,
    COUNT(DA.Matricula) AS TotalEstudiantes
FROM ActividadesComplementarias AC
INNER JOIN Instructores I ON AC.ClaveInstructor = I.ClaveInstructor
INNER JOIN Grupos G ON AC.IdActividad = G.IdActividad
INNER JOIN DesempeñoAlumno DA ON G.IdGrupo = DA.IdGrupo
INNER JOIN Alumnos AL ON DA.Matricula = AL.Matricula
GROUP BY AC.TipoTaller, I.Nombres, I.ApellidoPaterno, I.ApellidoMaterno, AC.NombreActividad, AL.Carrera;


--------------------------------------------------------------------------------
-- 6. CONSULTA PARA LA CONSTANCIA DE LIBERACIÓN (Reporte Final)
--------------------------------------------------------------------------------
-- Explicación: Extrae toda la información necesaria que irá impresa en el documento de liberación del alumno.
SELECT 
    A.Nombres, 
    A.ApellidoPaterno, 
    A.ApellidoMaterno, 
    A.Matricula, 
    A.Carrera,
    DA.NoAct, 
    DA.NivelDesempeño, 
    DA.ValorNumericoF,
    AC.NombreActividad,
    G.PeriodoEscolar, 
    G.Anio
FROM Alumnos A
INNER JOIN DesempeñoAlumno DA ON A.Matricula = DA.Matricula
INNER JOIN Grupos G ON DA.IdGrupo = G.IdGrupo
INNER JOIN ActividadesComplementarias AC ON G.IdActividad = AC.IdActividad;