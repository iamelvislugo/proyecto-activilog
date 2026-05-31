/*******************************************************************************
   BLOQUE 3: PROCEDIMIENTOS ALMACENADOS (STORED PROCEDURES)
*******************************************************************************/
USE ACTIVILOG_QA
GO

/*==============================================================================
  1. PROCEDIMIENTO PARA LA TABLA: INSTRUCTORES
  Operaciones: 1 = Insertar (Con auto-generación de Clave), 2 = Modificar, 3 = Borrar
==============================================================================*/
CREATE PROC sp_I_U_D_Instructores
	@ClaveInstructor Nvarchar(10),
	@Nombres Varchar(30),
	@ApellidoPaterno Varchar(15),
	@ApellidoMaterno Varchar(15),
	@NumeroTel Varchar(10),
	@Email Varchar(50),
	@Usuario Varchar(15),
	@Contraseña Nvarchar(10),
	@accion VARCHAR(50) OUTPUT 
AS
BEGIN
    -- ACCIÓN 1: INSERTAR REGISTRO
    IF (@accion = '1') 
    BEGIN
		DECLARE @GenerarClave NVARCHAR(10), @codmax NVARCHAR(10) 
        SET @codmax = (SELECT MAX(ClaveInstructor) FROM Instructores) 
        SET @codmax = ISNULL(@codmax, 'INSTR00000')
		SET @GenerarClave = 'INSTR' + RIGHT('00000' + CAST(RIGHT(@codmax, 5) + 1 AS VARCHAR(5)), 5)

		INSERT INTO Instructores (ClaveInstructor, Nombres, ApellidoPaterno, ApellidoMaterno, NumeroTel, Email, Usuario, Contraseña) 
        VALUES (@GenerarClave, @Nombres, @ApellidoPaterno, @ApellidoMaterno, @NumeroTel, @Email, @Usuario, @Contraseña)
        
		SET @accion = 'Se genero el codigo: ' + @GenerarClave
    END
    
    -- ACCIÓN 2: MODIFICAR REGISTRO
    ELSE IF (@accion = '2') 
    BEGIN
        UPDATE Instructores 
        SET Nombres = @Nombres, ApellidoPaterno = @ApellidoPaterno, ApellidoMaterno = @ApellidoMaterno, 
            NumeroTel = @NumeroTel, Email = @Email, Usuario = @Usuario, Contraseña = @Contraseña 
		WHERE ClaveInstructor = @ClaveInstructor
        
		SET @accion = 'Se modifico el codigo: ' + @ClaveInstructor
	END
	
    -- ACCIÓN 3: ELIMINAR REGISTRO
    ELSE IF (@accion = '3') 
    BEGIN
        DELETE FROM Instructores WHERE ClaveInstructor = @ClaveInstructor
        SET @accion = 'Se borro el codigo: ' + @ClaveInstructor
    END 
END
GO


/*==============================================================================
  2. PROCEDIMIENTO PARA LA TABLA: ALUMNOS
  (Optimizado: Ya no inserta campos repetidos de horarios ni nombres de actividad)
==============================================================================*/
CREATE PROC sp_I_U_D_Alumnos
	@Matricula Nvarchar(10),
	@Nombres Varchar(30),
	@ApellidoPaterno Varchar(15),
	@ApellidoMaterno Varchar(15),
	@Sexo Varchar(6),
	@Carrera Varchar(30),
	@Semestre INT,
	@NumeroTel Varchar(10),
	@Email Varchar(50),
	@Usuario Varchar(15),
	@Contraseña Nvarchar(10),
	@accion VARCHAR(50) OUTPUT 
AS
BEGIN
    -- ACCIÓN 1: INSERTAR ALUMNO
    IF (@accion = '1') 
    BEGIN
        INSERT INTO Alumnos (Matricula, Nombres, ApellidoPaterno, ApellidoMaterno, Sexo, Carrera, Semestre, NumeroTel, Email, Usuario, Contraseña) 
        VALUES (@Matricula, @Nombres, @ApellidoPaterno, @ApellidoMaterno, @Sexo, @Carrera, @Semestre, @NumeroTel, @Email, @Usuario, @Contraseña)
        
		SET @accion = 'Se ha registrado al alumno con matricula ' + @Matricula
    END
    
    -- ACCIÓN 2: MODIFICAR ALUMNO
    ELSE IF (@accion = '2') 
    BEGIN
        UPDATE Alumnos 
        SET Nombres = @Nombres, ApellidoPaterno = @ApellidoPaterno, ApellidoMaterno = @ApellidoMaterno, 
            Sexo = @Sexo, Carrera = @Carrera, Semestre = @Semestre, NumeroTel = @NumeroTel, Email = @Email, 
            Usuario = @Usuario, Contraseña = @Contraseña  
		WHERE Matricula = @Matricula
        
		SET @accion = 'Se modificó el registro del alumno: ' + @Matricula
	END
	
    -- ACCIÓN 3: ELIMINAR ALUMNO
    ELSE IF (@accion = '3') 
    BEGIN
        DELETE FROM Alumnos WHERE Matricula = @Matricula
        SET @accion = 'Se eliminó el registro: ' + @Matricula
    END 
END
GO


/*==============================================================================
  3. PROCEDIMIENTO PARA LA TABLA: ACTIVIDADES COMPLEMENTARIAS
==============================================================================*/
CREATE PROC sp_I_U_D_ActividadesComplementarias
	@IdActividad Nvarchar(10),
	@NombreActividad Varchar(40),
	@Objetivo Varchar(200),
	@TipoTaller Varchar(10),
	@NoCreditos INT,
	@ClaveInstructor VARCHAR(10),
	@accion VARCHAR(50) OUTPUT 
AS
BEGIN
    -- ACCIÓN 1: INSERTAR ACTIVIDAD (Con validación de duplicados y generación de ID)
    IF (@accion = '1') 
    BEGIN
        IF EXISTS (SELECT 1 FROM ActividadesComplementarias WHERE NombreActividad = @NombreActividad)
        BEGIN
            SET @accion = 'Error: Ya existe una actividad con ese nombre.'
            RETURN
        END

		DECLARE @UltimoNumeroActividad INT
		SET @UltimoNumeroActividad = (SELECT ISNULL(MAX(CAST(RIGHT(IdActividad, 3) AS INT)), 0) FROM ActividadesComplementarias)
		SET @IdActividad = LEFT(@NombreActividad, 7) + RIGHT('000' + CAST(@UltimoNumeroActividad + 1 AS NVARCHAR(3)), 3)

		INSERT INTO ActividadesComplementarias (IdActividad, NombreActividad, Objetivo, TipoTaller, NoCreditos, ClaveInstructor) 
		VALUES (@IdActividad, @NombreActividad, @Objetivo, @TipoTaller, @NoCreditos, @ClaveInstructor)

		SET @accion = 'Se ha registrado la actividad ' + @IdActividad	
    END
    
    -- ACCIÓN 2: MODIFICAR ACTIVIDAD
    ELSE IF (@accion = '2') 
    BEGIN
        UPDATE ActividadesComplementarias 
        SET NombreActividad = @NombreActividad, Objetivo = @Objetivo, TipoTaller = @TipoTaller, 
            NoCreditos = @NoCreditos, ClaveInstructor = @ClaveInstructor
		WHERE IdActividad = @IdActividad
		
		SET @accion = 'Se modificó el registro la actividad: ' + @IdActividad
	END
	
    -- ACCIÓN 3: ELIMINAR ACTIVIDAD
    ELSE IF (@accion = '3') 
    BEGIN
        DELETE FROM ActividadesComplementarias WHERE IdActividad = @IdActividad
        SET @accion = 'Se eliminó el registro: ' + @IdActividad
    END 
END
GO