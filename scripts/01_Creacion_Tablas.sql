/*******************************************************************************
   ACTIVILOG - MODELO NORMALIZADO EN TERCERA FORMA NORMAL (3NF) CON ENFOQUE QA
*******************************************************************************/

USE MASTER 
GO

IF EXISTS (SELECT name FROM sys.databases WHERE name = 'ACTIVILOG_V2')
BEGIN
    DROP DATABASE ACTIVILOG_V2;
END
GO

CREATE DATABASE ACTIVILOG_QA
GO

USE ACTIVILOG_QA
GO

-- =============================================================================
-- 1. CREACIÓN DE TABLAS (ESTRUCTURA BLINDADA)
-- =============================================================================

Create Table Instructores (
    ClaveInstructor Nvarchar(10) Not Null Primary Key,
    Nombres Varchar(30) Not Null,
    ApellidoPaterno Varchar(15) Not Null,
    ApellidoMaterno Varchar(15) Not Null,
    NumeroTel Varchar(10) Not Null,
    Email Varchar(50) Not Null,
    Usuario Varchar(15) Not Null,
    Contraseña Nvarchar(10) Not Null
)
Go

Create Table Alumnos (
    Matricula Nvarchar(10) Not Null Primary Key,
    Nombres Varchar(30) Not Null,
    ApellidoPaterno Varchar(15) Not Null,
    ApellidoMaterno Varchar(15) Not Null,
    Sexo Varchar(6) Not Null CONSTRAINT CHK_Alumno_Sexo CHECK (Sexo IN ('HOMBRE', 'MUJER')),
    Carrera Varchar(30) Not Null,
    Semestre Int Not Null CONSTRAINT CHK_Alumno_Semestre CHECK (Semestre BETWEEN 1 AND 12),
    NumeroTel Varchar(10) Not Null,
    Email Varchar(50) Not Null,
    Usuario Varchar(15) Not Null,
    Contraseña Nvarchar(10) Not Null
)
Go

Create Table ActividadesComplementarias (
    IdActividad Nvarchar(10) Not Null Primary Key,
    NombreActividad Varchar(40) Not Null,
    Objetivo Varchar(200) Not Null,
    TipoTaller Varchar(10) Not Null CONSTRAINT CHK_Actividad_Tipo CHECK (TipoTaller IN ('Deportivo', 'Cultural', 'Académico')),
    NoCreditos Int Not Null CONSTRAINT CHK_Actividad_Creditos CHECK (NoCreditos BETWEEN 1 AND 2),
    ClaveInstructor Nvarchar(10) Not Null,
    CONSTRAINT FK_AC_ClaveInstructor FOREIGN KEY (ClaveInstructor) REFERENCES Instructores (ClaveInstructor)
)
Go

Create Table Grupos (
    IdGrupo Nvarchar(10) Not Null Primary Key,
    Dia Varchar(10) Not Null,
    HoraInicio Varchar(5) Not Null,
    HoraFin Varchar(5) Not Null,
    PeriodoEscolar Varchar(16) Not Null,
    Anio Varchar(4) Not Null,
    IdActividad Nvarchar(10) Not Null,
    CONSTRAINT FK_G_IdActividad FOREIGN KEY (IdActividad) REFERENCES ActividadesComplementarias (IdActividad)
)
Go

Create Table DesempeñoAlumno (
    IdNivelDesempeño Varchar(11) Not Null Primary Key, 
    NoAct Int Not Null,
    NivelDesempeño Varchar(12) Null CONSTRAINT CHK_Desempeño_Nivel CHECK (NivelDesempeño IN ('INSUFICIENTE', 'SUFICIENTE', 'BUENO', 'NOTABLE', 'EXCELENTE')), 
    ValorNumericoF Decimal(3, 2) Null CONSTRAINT CHK_Desempeño_Valor CHECK (ValorNumericoF BETWEEN 0.00 AND 4.00),
    Matricula Nvarchar(10) Not Null,
    IdGrupo Nvarchar(10) Not Null,
    CONSTRAINT FK_DA_Matricula FOREIGN KEY (Matricula) REFERENCES Alumnos (Matricula),
    CONSTRAINT FK_DA_IdGrupo FOREIGN KEY (IdGrupo) REFERENCES Grupos (IdGrupo)
)
Go

Create Table CriteriosEvaluacion (
    IdCriterio Varchar(6) Not Null Primary Key,
    Descripcion Varchar(200) Not Null
)
Go

Create Table EvaluacionDesempeño (
    IdNivelDesempeño Varchar(11) Not Null, 
    IdCriterio Varchar(6) Not Null,
    ValorNumerico Decimal(3, 2) Not Null,
    CONSTRAINT FK_ED_IdNivelDesempeño FOREIGN KEY (IdNivelDesempeño) REFERENCES DesempeñoAlumno (IdNivelDesempeño),
    CONSTRAINT FK_ED_IdCriterio FOREIGN KEY (IdCriterio) REFERENCES CriteriosEvaluacion (IdCriterio)
)
Go