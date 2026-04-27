-- 1. Primero borramos la tabla si ya existe para no tener conflictos
IF OBJECT_ID('celulares', 'U') IS NOT NULL 
    DROP TABLE celulares;
GO

-- 2. La creamos desde cero con todas las columnas necesarias
CREATE TABLE celulares (
    id INT PRIMARY KEY IDENTITY(1,1),
    marca VARCHAR(50),
    modelo VARCHAR(50),
    precio DECIMAL(10,2),
    stock INT,
    imagen_nombre VARCHAR(100) -- Aquí ya incluimos la columna de la foto
);
GO

-- 3. Insertamos todos los celulares de una vez
INSERT INTO celulares (marca, modelo, precio, stock, imagen_nombre) VALUES 
('Apple', 'iPhone 15 Pro Max', 1199.99, 5, 'iphone15promax.png'),
('Apple', 'iPhone 14', 699.00, 8, 'iphone14.png'),
('Samsung', 'Galaxy S24 Ultra', 1299.99, 4, 's24ultra.png'),
('Samsung', 'Galaxy A54', 350.00, 15, 'a54.png'),
('Xiaomi', 'Xiaomi 13 Ultra', 1100.00, 3, 'xiaomi13u.png'),
('Xiaomi', 'Redmi Note 13 Pro', 350.00, 20, 'redminote13.png'),
('Motorola', 'Edge 40 Pro', 799.00, 7, 'edge40.png'),
('Motorola', 'Moto G84', 280.00, 25, 'motog84.png');
GO

-- 4. Verificamos que todo esté ahí
SELECT * FROM celulares;
INSERT INTO celulares (marca, modelo, precio, stock, imagen_nombre) VALUES 
('Honor', 'Honor Magic6 Pro', 1100.00, 6, 'magic6pro.png'),
('Honor', 'Honor 90', 450.00, 12, 'honor90.png'),
('Honor', 'Honor X8b', 280.00, 15, 'honorx8b.png'),
('Apple', 'iPhone 13', 599.00, 10, 'iphone13.png'),
('Samsung', 'Galaxy S23 FE', 600.00, 8, 's23fe.png'),
('Samsung', 'Galaxy A14', 180.00, 25, 'a14.png'),
('Xiaomi', 'Redmi 12', 150.00, 30, 'redmi12.png'),
('Xiaomi', 'Poco X6 Pro', 380.00, 10, 'pocox6.png'),
('Motorola', 'Razr 40 Ultra', 900.00, 4, 'razr40.png'),
('Motorola', 'Moto G54', 200.00, 20, 'motog54.png');

-- Para ver cómo quedó toda tu lista final:
SELECT * FROM celulares;