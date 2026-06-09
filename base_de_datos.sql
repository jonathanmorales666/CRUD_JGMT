-- Crear base de datos
CREATE DATABASE tienda;
USE tienda;

-- Tabla productos
CREATE TABLE productos (
    ID_Producto INT AUTO_INCREMENT PRIMARY KEY,
    Nombre_Producto VARCHAR(100) NOT NULL,
    Descripcion_Producto TEXT,
    Cantidad INT NOT NULL DEFAULT 0
);

-- Tabla roles
CREATE TABLE roles (
    ID_Rol INT AUTO_INCREMENT PRIMARY KEY,
    Nombre_Rol VARCHAR(50) NOT NULL UNIQUE
);

-- Insertar roles
INSERT INTO roles (Nombre_Rol) VALUES ('ADMIN'), ('USUARIO');

-- Tabla usuarios
CREATE TABLE usuarios (
    ID_Usuario INT AUTO_INCREMENT PRIMARY KEY,
    Nombre VARCHAR(100) NOT NULL UNIQUE,
    Contrasena VARCHAR(255) NOT NULL,
    ID_Rol INT NOT NULL,
    FOREIGN KEY (ID_Rol) REFERENCES roles(ID_Rol)
);

-- Usuario admin por defecto
INSERT INTO usuarios (Nombre, Contrasena, ID_Rol)
VALUES ('admin', '1234', 1);