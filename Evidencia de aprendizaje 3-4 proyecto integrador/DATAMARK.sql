
-- EVIDENCIA 3 - PROCESO ETL DATA MART

CREATE DATABASE IF NOT EXISTS jardineria_datamart;

USE jardineria_datamart;

-- DIMENSION TIEMPO
CREATE TABLE IF NOT EXISTS Dim_Tiempo (
    Id_Tiempo INT PRIMARY KEY,
    Fecha DATE,
    Dia TINYINT,
    Mes TINYINT,
    Nombre_Mes VARCHAR(15),
    Trimestre TINYINT,
    Semestre TINYINT,
    Anio SMALLINT,
    Dia_Semana VARCHAR(15)
);

-- DIMENSION PRODUCTO
CREATE TABLE IF NOT EXISTS Dim_Producto (
    Id_Producto INT PRIMARY KEY,
    Codigo_Producto VARCHAR(15),
    Nombre VARCHAR(70),
    Id_Categoria INT,
    Desc_Categoria VARCHAR(50),
    Dimensiones VARCHAR(25),
    Proveedor VARCHAR(50),
    Cantidad_En_Stock SMALLINT,
    Precio_Venta DECIMAL(15,2),
    Precio_Proveedor DECIMAL(15,2)
);

-- DIMENSION CLIENTE
CREATE TABLE IF NOT EXISTS Dim_Cliente (
    Id_Cliente INT PRIMARY KEY,
    Nombre_Cliente VARCHAR(50),
    Nombre_Contacto VARCHAR(30),
    Apellido_Contacto VARCHAR(30),
    Ciudad VARCHAR(50),
    Region VARCHAR(50),
    Pais VARCHAR(50),
    Codigo_Postal VARCHAR(10),
    Limite_Credito DECIMAL(15,2)
);

-- DIMENSION EMPLEADO
CREATE TABLE IF NOT EXISTS Dim_Empleado (
    Id_Empleado INT PRIMARY KEY,
    Nombre VARCHAR(50),
    Apellido1 VARCHAR(50),
    Apellido2 VARCHAR(50),
    Puesto VARCHAR(50),
    Email VARCHAR(100),
    Ciudad_Oficina VARCHAR(30),
    Pais_Oficina VARCHAR(50)
);

-- DIMENSION ESTADO DEL PEDIDO
CREATE TABLE IF NOT EXISTS Dim_Estado_Pedido (
    Id_Estado INT AUTO_INCREMENT PRIMARY KEY,
    Estado VARCHAR(15) UNIQUE
);

-- TABLA DE HECHOS
CREATE TABLE IF NOT EXISTS Fact_Ventas (
    Id_Venta INT AUTO_INCREMENT PRIMARY KEY,
    Id_Tiempo INT NOT NULL,
    Id_Producto INT NOT NULL,
    Id_Cliente INT NOT NULL,
    Id_Empleado INT NULL,
    Id_Estado INT NOT NULL,
    Id_Pedido INT NOT NULL,
    Numero_Linea SMALLINT,
    Cantidad INT,
    Precio_Unidad DECIMAL(15,2),
    Monto_Venta DECIMAL(15,2),
    Costo_Total DECIMAL(15,2),

    FOREIGN KEY (Id_Tiempo)
        REFERENCES Dim_Tiempo(Id_Tiempo),

    FOREIGN KEY (Id_Producto)
        REFERENCES Dim_Producto(Id_Producto),

    FOREIGN KEY (Id_Cliente)
        REFERENCES Dim_Cliente(Id_Cliente),

    FOREIGN KEY (Id_Empleado)
        REFERENCES Dim_Empleado(Id_Empleado),

    FOREIGN KEY (Id_Estado)
        REFERENCES Dim_Estado_Pedido(Id_Estado)
);

-- FIN DE CREACION DEL DATA MART
