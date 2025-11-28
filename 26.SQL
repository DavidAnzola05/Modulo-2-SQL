CREATE PROCEDURE nombre_proc
@parametro1 tipo,
@parametro2 tipo
AS
BEGIN
END;

CREATE PROCEDURE sp_registrar_cliente
@nombre VARCHAR(100),
@apellido VARCHAR(100),
@email VARCHAR(100),
@telefono VARCHAR(20),
@ciudad VARCHAR(50)
AS
BEGIN
IF EXISTS (SELECT 1 FROM CLIENTES WHERE EMAIL = @email)
BEGIN
RAISERROR('El email ya está registrado', 16, 1);
RETURN;
END

INSERT INTO CLIENTES
(NOMBRE, APELLIDO, EMAIL, TELEFONO, CIUDAD, FECHA_REGISTRO, ACTIVO)
VALUES
(@nombre, @apellido, @email, @telefono, @ciudad, CURRENT_DATE, TRUE);

SELECT SCOPE_IDENTITY() as NUEVO_ID_CLIENTE;
END;

EXEC sp_registrar_cliente
'Carlos', 'Rodríguez', 'carlos@email.com', '3009876543', 'Medellín';