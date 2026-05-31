-- =============================================================================
-- 2. LOTE DE REGISTROS DE PRUEBA (ORDEN DE INTEGRIDAD REFERENCIAL)
-- =============================================================================

USE ACTIVILOG_QA
GO

/********************************** 1. INSTRUCTORES **********************************/
INSERT INTO Instructores
VALUES ('INSTRC001', 'José Alberto', 'Sanchez', 'Ortiz', '7721135241', 'jasanchez@itsoeh.edu.mx', 'José SO', 'JINSTRC001');

INSERT INTO Instructores
VALUES ('INSTRC002', 'Eddy', 'Galvez', 'Lopez', '7731856476', 'egalvez@itsoeh.edu.mx', 'Eddy GF', 'EINSTRC002');


/********************************** 2. ALUMNOS **********************************/
-- Tu nombre e información personal quedan limpios de redundancias de horarios
INSERT INTO Alumnos
VALUES ('210111010', 'ELVIS JESUS', 'MARTINEZ', 'LUGO', 'HOMBRE', 'TICS', 4, '7731207124','210111010@itsoeh.edu.mx', 'Elvis ML', 'E210111010');

INSERT INTO Alumnos
VALUES ('21011151', 'TERESA', 'BARRERA', 'ANGELES', 'MUJER', 'TICS', 4, '7721099608','21011151@itsoeh.edu.mx', 'Teresa BA', 'T21011151');

INSERT INTO Alumnos
VALUES ('21011626', 'LILIAN MAYRIN', 'BARRERA', 'SÁNCHEZ', 'MUJER', 'TICS', 4, '7731365011','21011626@itsoeh.edu.mx', 'Lilian BS', 'L21011626');

INSERT INTO Alumnos
VALUES ('21011199', 'CARLOS', 'GOMEZ', 'PEREZ', 'HOMBRE', 'TICS', 4, '7712345678','21011199@itsoeh.edu.mx', 'Carlos GP', 'C21011199');


/********************************** 3. ACTIVIDADES **********************************/
INSERT INTO ActividadesComplementarias
VALUES ('CROSST001', 'CROSS TRAINING', 'Fomentar la actividad fisica a los alumnos del Instituto', 'Deportivo', 1, 'INSTRC001');

INSERT INTO ActividadesComplementarias
VALUES ('CANTO002', 'CANTO', 'Fomentar el talento a los alumnos del Instituto', 'Cultural', 2, 'INSTRC002');


/********************************** 4. GRUPOS **********************************/
-- 3 Grupos para Cross Training
INSERT INTO Grupos VALUES ('CROSSG001', 'Martes', '09:00', '11:00', 'ENERO-MAYO', '2023', 'CROSST001');
INSERT INTO Grupos VALUES ('CROSSG002', 'Martes', '11:00', '13:00', 'ENERO-MAYO', '2023', 'CROSST001');
INSERT INTO Grupos VALUES ('CROSSG003', 'Jueves', '09:00', '11:00', 'ENERO-MAYO', '2023', 'CROSST001');

-- 3 Grupos para Canto
INSERT INTO Grupos VALUES ('CANTOG001', 'Martes', '09:00', '11:00', 'ENERO-MAYO', '2023', 'CANTO002');
INSERT INTO Grupos VALUES ('CANTOG002', 'Martes', '11:00', '13:00', 'ENERO-MAYO', '2023', 'CANTO002');
INSERT INTO Grupos VALUES ('CANTOG003', 'Jueves', '09:00', '11:00', 'ENERO-MAYO', '2023', 'CANTO002');


/********************************** 5. INSCRIPCIÓN (DESEMPEÑO) **********************************/
-- Asignamos a los alumnos a sus respectivos grupos
INSERT INTO DesempeñoAlumno VALUES ('EA210111010', 4, Null, Null, '210111010', 'CANTOG001');
INSERT INTO DesempeñoAlumno VALUES ('EA21011151',  4, Null, Null, '21011151',  'CROSSG001');
INSERT INTO DesempeñoAlumno VALUES ('EA21011626',  4, Null, Null, '21011626',  'CROSSG001');
INSERT INTO DesempeñoAlumno VALUES ('EA21011199',  4, Null, Null, '21011199',  'CANTOG002');


/********************************** 6. CRITERIOS DE EVALUACIÓN **********************************/
-- Los 5 criterios consolidados para la evaluación de desempeño
INSERT INTO CriteriosEvaluacion VALUES ('CE001', 'Cumple en tiempo y forma con las actividades encomendadas.');
INSERT INTO CriteriosEvaluacion VALUES ('CE002', 'Trabaja en equipo y se adapta a las nuevas situaciones.');
INSERT INTO CriteriosEvaluacion VALUES ('CE003', 'Muestra liderazgo en las actividades encomendadas.');
INSERT INTO CriteriosEvaluacion VALUES ('CE004', 'Organiza su tiempo y trabaja de manera proactiva.');
INSERT INTO CriteriosEvaluacion VALUES ('CE005', 'Interpreta la realidad y aporta soluciones innovadoras.');


/********************************** 7. EVALUACIÓN DESEMPEÑO **********************************/
-- Calificaciones detalladas por criterio (Del CE001 al CE005)

-- Elvis Jesus Martinez Lugo (EA210111010)
INSERT INTO EvaluacionDesempeño VALUES ('EA210111010', 'CE001', 4.0);
INSERT INTO EvaluacionDesempeño VALUES ('EA210111010', 'CE002', 2.0);
INSERT INTO EvaluacionDesempeño VALUES ('EA210111010', 'CE003', 4.0);
INSERT INTO EvaluacionDesempeño VALUES ('EA210111010', 'CE004', 3.0);
INSERT INTO EvaluacionDesempeño VALUES ('EA210111010', 'CE005', 4.0);

-- Teresa Barrera Angeles (EA21011151)
INSERT INTO EvaluacionDesempeño VALUES ('EA21011151', 'CE001', 3.0);
INSERT INTO EvaluacionDesempeño VALUES ('EA21011151', 'CE002', 3.0);
INSERT INTO EvaluacionDesempeño VALUES ('EA21011151', 'CE003', 4.0);
INSERT INTO EvaluacionDesempeño VALUES ('EA21011151', 'CE004', 3.0);
INSERT INTO EvaluacionDesempeño VALUES ('EA21011151', 'CE005', 4.0);

-- Lilian Mayrin Barrera Sánchez (EA21011626)
INSERT INTO EvaluacionDesempeño VALUES ('EA21011626', 'CE001', 4.0);
INSERT INTO EvaluacionDesempeño VALUES ('EA21011626', 'CE002', 4.0);
INSERT INTO EvaluacionDesempeño VALUES ('EA21011626', 'CE003', 4.0);
INSERT INTO EvaluacionDesempeño VALUES ('EA21011626', 'CE004', 4.0);
INSERT INTO EvaluacionDesempeño VALUES ('EA21011626', 'CE005', 4.0);

-- Carlos Gomez Perez (EA21011199)
INSERT INTO EvaluacionDesempeño VALUES ('EA21011199', 'CE001', 1.0);
INSERT INTO EvaluacionDesempeño VALUES ('EA21011199', 'CE002', 2.0);
INSERT INTO EvaluacionDesempeño VALUES ('EA21011199', 'CE003', 1.0);
INSERT INTO EvaluacionDesempeño VALUES ('EA21011199', 'CE004', 2.0);
INSERT INTO EvaluacionDesempeño VALUES ('EA21011199', 'CE005', 1.0);

