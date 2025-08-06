
CREATE DATABASE tienda_online
CHARACTER SET utf8mb4 
COLLATE utf8mb4_0900_ai_ci;

USE tienda_online;

CREATE TABLE nombre_cliente(
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(30) NOT NULL,
    apellido_paterno VARCHAR(30) NOT NULL,
    apellido_materno VARCHAR(30)
);
CREATE TABLE domicilio(
    id INT AUTO_INCREMENT PRIMARY KEY,
    numero_exterior INT NOT NULL,
    codigo_postal VARCHAR(8),
    calle VARCHAR(50) NOT NULL,
    colonia VARCHAR(50) NOT NULL,
    ciudad VARCHAR(50) NOT NULL,
    estado VARCHAR(50) NOT NULL
);
CREATE TABLE contacto(
    id INT AUTO_INCREMENT PRIMARY KEY,
    telefono VARCHAR(15) NOT NULL,
    correo VARCHAR(40) NOT NULL
);
CREATE TABLE categoria(
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(20)
);
CREATE TABLE producto(
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(30) NOT NULL
);

CREATE TABLE cliente(
    id INT AUTO_INCREMENT PRIMARY KEY,
    id_nombre_cliente INT NOT NULL,
    id_domicilio INT NOT NULL,
    id_contacto INT NOT NULL,
    FOREIGN KEY (id_nombre_cliente) REFERENCES nombre_cliente(id),
    FOREIGN KEY (id_domicilio) REFERENCES domicilio(id),
    FOREIGN KEY (id_contacto) REFERENCES contacto(id)
);

CREATE TABLE articulo(
    id INT AUTO_INCREMENT PRIMARY KEY,
    id_producto INT NOT NULL,
    id_categoria INT NOT NULL,
    modelo VARCHAR(50) NOT NULL,
    descripcion VARCHAR(200),
    precio DECIMAL(10,2) NOT NULL,
    stock INT UNSIGNED NOT NULL,
    FOREIGN KEY (id_producto) REFERENCES producto(id),
    FOREIGN KEY (id_categoria) REFERENCES categoria(id)
);
CREATE TABLE pedido(
    id INT AUTO_INCREMENT PRIMARY KEY,
    id_cliente INT NOT NULL,
    fecha DATE NOT NULL,
    FOREIGN KEY (id_cliente) REFERENCES cliente(id)
);

CREATE TABLE resenas(
    id INT AUTO_INCREMENT PRIMARY KEY,
    id_articulo INT NOT NULL,
    id_cliente INT NOT NULL,
    calificacion INT NOT NULL CHECK (calificacion BETWEEN 1 AND 5),
    comentario VARCHAR(200),
    FOREIGN KEY (id_articulo) REFERENCES articulo(id),
    FOREIGN KEY (id_cliente) REFERENCES cliente(id)
);


CREATE TABLE detalles_pedido(
    id INT AUTO_INCREMENT PRIMARY KEY,
    id_pedido INT NOT NULL,
    id_articulo INT NOT NULL,
    estado ENUM ('pendiente','enviado', 'entregado'),
    cantidad INT UNSIGNED NOT NULL,
    precio DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (id_pedido) REFERENCES pedido(id),
    FOREIGN KEY (id_articulo) REFERENCES articulo(id)
);
CREATE INDEX idx_fecha_pedido ON pedido(fecha);
CREATE INDEX idx_calificacion ON resenas(calificacion);
CREATE INDEX idx_pedido ON detalles_pedido(id_pedido);
CREATE INDEX idx_articulo ON detalles_pedido(id_articulo);
CREATE INDEX idx_estado ON detalles_pedido(estado);
CREATE INDEX idx_fecha ON pedido(fecha);
CREATE INDEX idx_nombre ON nombre_cliente(nombre);
CREATE INDEX idx_fk_nombre ON cliente(id_nombre_cliente);
CREATE INDEX idx_producto ON articulo(id_producto);
CREATE INDEX idx_categoria ON articulo(id_categoria);
CREATE INDEX idx_modelo ON articulo(modelo);
CREATE INDEX idx_precio ON articulo(precio);