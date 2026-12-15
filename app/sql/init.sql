CREATE DATABASE IF NOT EXISTS tienda
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;

USE tienda;

CREATE TABLE IF NOT EXISTS productos (
  id INT AUTO_INCREMENT PRIMARY KEY,
  nombre varchar(255) NOT NULL,
  descripcion TEXT,
  precio DECIMAL(10, 2) NOT NULL,
  stock INT NOT NULL,
  tipo_producto varchar(255) NOT NULL,
  CONSTRAINT fk_tipo_producto FOREIGN KEY (nombre) REFERENCES tipos_producto(id) ON UPDATE ON DELETE CASCADE
)

CREATE TABLE IF NOT EXISTS tipos_producto (
  id INT AUTO_INCREMENT PRIMARY KEY,
  nombre varchar(255) NOT NULL UNIQUE,
  descripcion TEXT,
) 

CREATE TABLE IF NOT EXISTS usuarios (
  id INT AUTO_INCREMENT PRIMARY KEY,
  nombre varchar(255) NOT NULL,
  email varchar(255) NOT NULL UNIQUE,
  password varchar(255) NOT NULL,
)

CREATE TABLE IF NOT EXISTS pedidos (
  id_ticket INT AUTO_INCREMENT PRIMARY KEY,
  id_usuario INT NOT NULL,
  id_producto INT NOT NULL,
  cantidad INT NOT NULL,
  fecha TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT fk_usuario FOREIGN KEY (id_usuario) REFERENCES usuarios(id) ON UPDATE ON DELETE CASCADE,
  CONSTRAINT fk_producto FOREIGN KEY (id_producto) REFERENCES productos(id) ON UPDATE ON DELETE CASCADE
)