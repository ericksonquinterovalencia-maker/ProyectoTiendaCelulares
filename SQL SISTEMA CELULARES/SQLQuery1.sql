-- 1. Crear la base de datos limpia
USE master;
GO
IF EXISTS (SELECT * FROM sys.databases WHERE name = 'tienda_celulares')
    DROP DATABASE tienda_celulares;
GO
CREATE DATABASE tienda_celulares;
GO
USE tienda_celulares;
GO

-- 2. Tabla de Usuarios (Para Login y Registro)
CREATE TABLE Usuarios (
    id_usuario INT PRIMARY KEY IDENTITY(1,1),
    nombre_completo VARCHAR(100),
    usuario VARCHAR(50) NOT NULL UNIQUE,
    password VARCHAR(50) NOT NULL,
    rol VARCHAR(20) CHECK (rol IN ('Administrador', 'Vendedor'))
);
GO

-- 3. Tabla de Productos (Celulares)
CREATE TABLE Productos (
    id_producto INT PRIMARY KEY IDENTITY(1,1),
    marca VARCHAR(50),
    modelo VARCHAR(50),
    precio DECIMAL(10,2),
    stock INT
);
GO

-- 4. Insertar un Administrador por defecto para que puedas entrar
INSERT INTO Usuarios (nombre_completo, usuario, password, rol)
VALUES ('Admin Principal', 'admin', '123', 'Administrador');
GO

-- 5. Dar permisos a tu usuario de Windows (DESKTOP-7CP6GUB\User)
CREATE USER [AppUser] FOR LOGIN [DESKTOP-7CP6GUB\User];
GO
ALTER ROLE db_owner ADD MEMBER [AppUser];
GO