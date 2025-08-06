# Proyecto Final Base de Datos

## Base de datos para la gestion de una tienda online

###
#### Introducción
El proyecto es diseñar una base de datos para la gestion de una tienda en linea que se dedica a la venta de articulos electronicos. Para esto se utilizara un Sistema de Gestión de Base de Datos(**Data Base Management System,DBMS**) la cual nos permite crear y generar las esctructura nesearia para el almacenaniento y manipulación de los datos.

**Herramientas a utilizar:** MySQL


#### Objetivo

El objetivo es desarrollar una base de datos que nos permita la gestión y manipulacion de los datos de la tienda como la infomación de los clientes, productos, pedidos, reseñas y categorias.



### Diagrama ER
![alt text](image.png)
La normalización busca eliminar redundancia y dependencias inecesarias en los datos.

Para el manejo de la información delo cliente no todo se deberia almacenar una tabla por que se podrian generar errores futuros.

Para la gestion de los productos seria el mismo caso porque un producto puede tener diferentes modelos y esto causaria complictos y aumentaria la redundancia .
 

Ejemplo  en tabla producto **Iphone** **Smartphone**  pero puede ver diferente modelos como **14 Pro MAX** con un precio **$20000** y **16 Pro** con un costo **$27000** esto nos ahoraria tiempo.

Con este diseño se busca una mejor estructura y organización de los datos de los productos.
#### Scripts

##### Creacion de la base de datos y sus tablas

Primero crearemos la base de datos
~~~sql
CREATE DATABASE tienda_online;
~~~
Despues ddeberemos entrar a la base de datos para empezar a crear las tablas necesarias para la base de datos.
~~~sql
USE tienda_online;
~~~

Primero crearemos las tablas que no dependan de otras por que esto causa errores al momento de ejecutar el script.
~~~sql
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
    ciudad VARCHAR(50) NOT NULl,
    estado VARCHAR(50) NOT NULL
)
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
~~~

Ahora siguen las que tienen tiene una llave foranea que dependa de las tablas anteriores, en este caso **cliente** tiene referencias de las tablas **nombre_cliente, domicilio** y **contacto**, y la tabla **articulo** tiene referencia de **categoria** y **producto**

~~~sql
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
    descripcion VARCHAR(200) NOT NULL,
    precio DECIMAL(10,2) NOT NULL,
    stock INT NOT NULL,
    FOREIGN KEY (id_producto) REFERENCES producto(id),
    FOREIGN KEY (id_categoria) REFERENCES categoria(id)
);
~~~

Ahora continuamos con pedidos y reseñas que estos dependen de cliente y articulo.

~~~sql
CREATE TABLE pedido(
    id INT AUTO_INCREMENT PRIMARY KEY,
    id_cliente INT NOT NULL,
    fecha DATE NOT NULL,
    FOREIGN KEY (id_cliente) REFERENCES cliente(id)
);
CREATE TABLE reseñas(
    id INT AUTO_INCREMENT PRIMARY KEY,
    id_articulo INT NOT NULL,
    id_cliente INT NOT NULL,
    calificacion INT NOT NULL CHECK (calificacion BETWEEN 1 AND 5),
    comentario VARCHAR(200)
);
~~~

Y por ultimo es la tabla detalles del pedido.

~~~sql
CREATE TABLE detalles_pedido(
    id INT AUTO_INCREMENT PRIMARY KEY,
    id_pedido INT NOT NULL,
    id_articulo INT NOT NULL,
    estado ENUM('pendiente','enviado', 'entregado'),
    cantidad INT NOT NULL,
    precio DECIMAL(10,2) NOT NULL
);
~~~

Esta seria la estructura que tendria la base de datos y su correcta ejecución.

~~~bash
mysql> SOURCE BD-Principal.sql
Query OK, 1 row affected (0.03 sec)

Database changed
Query OK, 0 rows affected (0.14 sec)

Query OK, 0 rows affected (0.10 sec)

Query OK, 0 rows affected (0.13 sec)

Query OK, 0 rows affected (0.14 sec)

Query OK, 0 rows affected (0.12 sec)

Query OK, 0 rows affected (0.13 sec)

Query OK, 0 rows affected (0.08 sec)

Query OK, 0 rows affected (0.08 sec)

Query OK, 0 rows affected (0.14 sec)

Query OK, 0 rows affected (0.14 sec)

Query OK, 0 rows affected (0.16 sec)
Records: 0  Duplicates: 0  Warnings: 0

Query OK, 0 rows affected (0.08 sec)
Records: 0  Duplicates: 0  Warnings: 0

Query OK, 0 rows affected (0.10 sec)
Records: 0  Duplicates: 0  Warnings: 0

Query OK, 0 rows affected (0.10 sec)
Records: 0  Duplicates: 0  Warnings: 0

Query OK, 0 rows affected (0.08 sec)
Records: 0  Duplicates: 0  Warnings: 0

Query OK, 0 rows affected, 1 warning (0.09 sec)
Records: 0  Duplicates: 0  Warnings: 1

Query OK, 0 rows affected (0.09 sec)
Records: 0  Duplicates: 0  Warnings: 0

Query OK, 0 rows affected (0.14 sec)
Records: 0  Duplicates: 0  Warnings: 0

Query OK, 0 rows affected (0.12 sec)
Records: 0  Duplicates: 0  Warnings: 0

Query OK, 0 rows affected (0.14 sec)
Records: 0  Duplicates: 0  Warnings: 0

Query OK, 0 rows affected (0.11 sec)
Records: 0  Duplicates: 0  Warnings: 0

Query OK, 0 rows affected (0.09 sec)
Records: 0  Duplicates: 0  Warnings: 0

mysql>
~~~

Insertación de datos de pruebas de la base datos subiendo el archivo **Datos.sql**

~~~bash
mysql> SOURCE Datos.sql

Database changed
Query OK, 20 rows affected (0.03 sec)
Records: 20  Duplicates: 0  Warnings: 0

Query OK, 20 rows affected (0.01 sec)
Records: 20  Duplicates: 0  Warnings: 0

Query OK, 20 rows affected (0.01 sec)
Records: 20  Duplicates: 0  Warnings: 0

Query OK, 20 rows affected (0.03 sec)
Records: 20  Duplicates: 0  Warnings: 0

Query OK, 7 rows affected (0.01 sec)
Records: 7  Duplicates: 0  Warnings: 0

Query OK, 7 rows affected (0.02 sec)
Records: 7  Duplicates: 0  Warnings: 0

Query OK, 31 rows affected (0.01 sec)
Records: 31  Duplicates: 0  Warnings: 0

Query OK, 10 rows affected (0.01 sec)
Records: 10  Duplicates: 0  Warnings: 0

Query OK, 10 rows affected (0.01 sec)
Records: 10  Duplicates: 0  Warnings: 0

mysql>
~~~


#### Consultas 
##### Lista de productos disponibles ordenados por categoria y precio
~~~sql
SELECT c.nombre AS categoria, p.nombre AS producto, a.modelo, a.precio, a.stock
FROM articulo a
JOIN producto p ON a.id_producto = p.id JOIN categoria c ON a.id_categoria = c.id
WHERE a.stock > 0
ORDER BY c.nombre, a.precio DESC;

GROUP BY a.categoria AC

~~~

Ejemplo de uso

~~~bash
+-------------+----------+------------------------------+----------+-------+
| categoria   | producto | modelo                       | precio   | stock |
+-------------+----------+------------------------------+----------+-------+
| Accesorios  | Apple    | Cable lightning a Tipo USB C |   549.00 |    10 |
| Accesorios  | Samsung  | Cable USB C                  |   296.50 |    10 |
| Audio       | Huawei   | Freebuds 5                   |  3368.00 |     7 |
| Audio       | Samsung  | True Wireless Galaxy Bud 2   |  2699.00 |    13 |
| Laptops     | Lenovo   | Gamer Legion 7               | 55999.00 |     5 |
| Laptops     | Lenovo   | Yoga Slim 7                  | 29749.00 |     4 |
| Laptops     | Huawei   | MateBook 14                  | 25499.00 |     4 |
| Laptops     | Apple    | MacBook Air 13               | 21999.00 |     4 |
| Laptops     | Lenovo   | Ideapad Slim 3 83EROO4NLM    | 11474.00 |     5 |
| Monitores   | LG       | Gamer Standart WQHD 45       | 20999.00 |     2 |
| Monitores   | LG       | Gamer Standart 4K 32         | 15999.00 |     3 |
| Smarwatches | Huawei   | Watch GT 4                   |  4949.00 |     5 |
| Tablets     | Apple    | Ipad Mini 8                  | 19499.00 |     3 |
| Tablets     | Honor    | Pad 9                        | 16721.00 |     4 |
| Tablets     | Apple    | Ipad A16                     | 15999.00 |     6 |
| Tablets     | Samsung  | Galaxy Tab S10 FE            | 13999.00 |     3 |
| Tablets     | Lenovo   | Idea Tab pro                 |  8499.00 |     3 |
| Tablets     | Honor    | Pad X8A                      |  5506.00 |     3 |
| Tablets     | Huawei   | Matepad Se 11                |  4249.00 |     3 |
| Tablets     | Lenovo   | Tab One                      |  2804.00 |     5 |
| Telefonia   | Huawei   | Mate Xt Ultimate Design      | 69999.00 |     3 |
| Telefonia   | Honor    | Magic V3                     | 45999.00 |     2 |
| Telefonia   | Huawei   | Mate X6                      | 32199.00 |     2 |
| Telefonia   | Apple    | Iphone 16                    | 27499.00 |     5 |
| Telefonia   | Samsung  | Galaxy Z flip 7              | 25499.00 |     5 |
| Telefonia   | Huawei   | Nova 13 Pro                  | 25499.00 |     4 |
| Telefonia   | Huawei   | Pura 70 Ultra                | 20999.00 |     4 |
| Telefonia   | Samsung  | Galaxy S24 Ultra             | 20989.00 |    10 |
| Telefonia   | Motorola | Moto Razr 60                 | 15199.00 |     2 |
| Telefonia   | Motorola | Edge 60 Fusion               |  7499.00 |     6 |
| Telefonia   | Lenovo   | Thinkphone                   |  7314.00 |     2 |
+-------------+----------+------------------------------+----------+-------+
~~~
#### Mostrar clientes con pedidos pediente

~~~bash
mysql> SELECT nc.nombre AS nombre_cliente, nc.apellido_paterno, nc.apellido_materno, dp.estado
    -> FROM detalles_pedido dp
    -> JOIN pedido p ON dp.id_pedido = p.id
    -> JOIN cliente c ON p.id_cliente = c.id
    -> JOIN nombre_cliente nc ON c.id_nombre_cliente = nc.id
    -> WHERE dp.estado = 'pendiente';
+----------------+------------------+------------------+-----------+
| nombre_cliente | apellido_paterno | apellido_materno | estado    |
+----------------+------------------+------------------+-----------+
| Mar├¡a         | L├│pez           | Hern├índez       | pendiente |
| Carlos         | Mart├¡nez        | S├ínchez         | pendiente |
| Ana            | Garc├¡a          | Torres           | pendiente |
| Luis           | Ram├¡rez         | D├¡az            | pendiente |
| Laura          | Fern├índez       | Morales          | pendiente |
| Pedro          | Guti├®rrez       | Reyes            | pendiente |
| Sof├¡a         | Jim├®nez         | V├ízquez         | pendiente |
| Diego          | Moreno           | Castillo         | pendiente |
| Isabel         | Rojas            | Paredes          | pendiente |
| Juan           | P├®rez           | G├│mez           | pendiente |
+----------------+------------------+------------------+-----------+
10 rows in set (0.00 sec)
~~~

##### Consulta de producto con mayor calificacion

~~~sql
WITH promedio AS(
SELECT a.modelo AS articulo,
    AVG(r.calificacion) AS calificacion
FROM resenas r
JOIN articulo a ON r.id_articulo = a.id
GROUP BY a.id
)
SELECT * FROM promedio WHERE calificion = (SELECT MAX(calificacion) FROM promedio);


~~~

Ejemplo de su uso
~~~bash
+-----------------+--------------+
| articulo        | calificacion |
+-----------------+--------------+
| Galaxy Z flip 7 |       5.0000 |
| Cable USB C     |       5.0000 |
| MacBook Air 13  |       5.0000 |
+-----------------+--------------+
~~~

#### Procedimientos Almacenados
##### 1. Registrar un pedido, verificando el limite de 5 pedidos y stock suficiente

##### 2. Registrar una reseña, verificando que el cliente haya comprado el producto.
~~~sql
DELIMITER //

CREATE TRIGGER validar_resena 
BEFORE INSERT ON resenas 
FOR EACH ROW
BEGIN
    DECLARE cont INT;
    SELECT COUNT(*) 
    INTO cont
    FROM detalles_pedido dp
    JOIN pedido p ON dp.id_pedido = p.id
    WHERE dp.id_articulo = NEW.id_articulo AND p.id_cliente = NEW.id_cliente; 
    IF cont = 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'El cliente no ha comprado este producto.';
    END IF;
END;
//

DELIMITER ;
~~~
~~~bash
mysql> SOURCE validar_resena.sql
Query OK, 0 rows affected (0.03 sec)

mysql> INSERT INTO resenas(id_articulo, id_cliente, calificacion, comentario) VALUES
    -> (2, 2, 4, 'Buen rendimiento, aunque esperaba un poco más de batería.');
Query OK, 1 row affected (0.08 sec)

mysql> INSERT INTO resenas(id_articulo, id_cliente, calificacion, comentario) VALUES
    -> (19, 19, 4, 'Buen rendimiento, aunque esperaba un poco más de batería.');
ERROR 1644 (45000): El cliente no ha comprado este producto.
mysql>
~~~

##### 3. Actualizar el stock de un producto despues de un pedido
~~~sql
DELIMITER //

CREATE TRIGGER actualizar_stock
AFTER INSERT ON detalles_pedido
FOR EACH ROW
BEGIN
    
    UPDATE articulo 
    SET stock = stock - NEW.cantidad 
    WHERE id = NEW.id_articulo;
END;
//

DELIMITER ;
~~~
~~~bash

mysql> SELECT * FROM articulo WHERE id =1;
+----+-------------+--------------+-----------------+--------------------------------+----------+-------+
| id | id_producto | id_categoria | modelo          | descripcion                    | precio   | stock |
+----+-------------+--------------+-----------------+--------------------------------+----------+-------+
|  1 |           1 |            1 | Galaxy Z flip 7 | Dynamic Amoled 2X 6.9 pulgadas | 25499.00 |     5 |
+----+-------------+--------------+-----------------+--------------------------------+----------+-------+
1 row in set (0.00 sec)

mysql> SOURCE actualizar_stock.sql
Query OK, 0 rows affected (0.02 sec)

mysql> INSERT INTO pedido(id_cliente, fecha) VALUES
    -> (1, '2023-10-01');
Query OK, 1 row affected (0.01 sec)

mysql> INSERT INTO detalles_pedido(id_pedido, id_articulo, estado, cantidad, precio) VALUES
    -> (1, 1, 'pendiente', 1, 25499);
Query OK, 1 row affected (0.03 sec)

mysql> SELECT * FROM articulo WHERE id =1;
+----+-------------+--------------+-----------------+--------------------------------+----------+-------+
| id | id_producto | id_categoria | modelo          | descripcion                    | precio   | stock |
+----+-------------+--------------+-----------------+--------------------------------+----------+-------+
|  1 |           1 |            1 | Galaxy Z flip 7 | Dynamic Amoled 2X 6.9 pulgadas | 25499.00 |     4 |
+----+-------------+--------------+-----------------+--------------------------------+----------+-------+
1 row in set (0.00 sec)

~~~

##### 4. Cambiar el estado de un pedido ( pendiente a enviado)
~~~sql

DELIMITER //
CREATE TRIGGER actualizar_estado
AFTER UPDATE ON detalles_pedido
FOR EACH ROW
BEGIN
    IF NEW.estado = 'pendiente' THEN
        UPDATE detalles_pedido
        SET estado = 'entregado'
        WHERE id = NEW.id;
    END IF;
END;
//
DELIMITER ;
~~~
~~~bash
mysql> SELECT *FROM detalles_pedido WHERE id=1;
+----+-----------+-------------+-----------+----------+----------+
| id | id_pedido | id_articulo | estado    | cantidad | precio   |
+----+-----------+-------------+-----------+----------+----------+
|  1 |         1 |           1 | pendiente |        1 | 25499.00 |
+----+-----------+-------------+-----------+----------+----------+
1 row in set (0.00 sec)

mysql> SOURCE actualizar_estado.sql
Query OK, 0 rows affected (0.02 sec)

mysql> CALL actualizar_estado(1, 'enviado');
Query OK, 1 row affected (0.02 sec)

mysql> SELECT *FROM detalles_pedido WHERE id=1;
+----+-----------+-------------+---------+----------+----------+
| id | id_pedido | id_articulo | estado  | cantidad | precio   |
+----+-----------+-------------+---------+----------+----------+
|  1 |         1 |           1 | enviado |        1 | 25499.00 |
+----+-----------+-------------+---------+----------+----------+
1 row in set (0.00 sec)

mysql>
~~~

##### 5. Eliminar la reseña de un producto en especifico, actualizando el promedio

##### 6. Agregar un nuevo producto, verificando que no exista un dupicado
~~~sql
DELIMITER //

CREATE TRIGGER validar_producto
BEFORE INSERT ON articulo
FOR EACH ROW
BEGIN
    DECLARE contador INT;
    SELECT COUNT(*)
    INTO contador
    FROM articulo
    WHERE modelo = NEW.modelo AND id_categoria = NEW.id_categoria;
    IF contador > 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Ya existe un producto con el mismo modelo en esta categoria.';
    END IF;
END;
//
DELIMITER ;
~~~
~~~bash
mysql> SELECT * FROM articulo WHERE id = 1;
+----+-------------+--------------+-----------------+--------------------------------+----------+-------+
| id | id_producto | id_categoria | modelo          | descripcion                    | precio   | stock |
+----+-------------+--------------+-----------------+--------------------------------+----------+-------+
|  1 |           1 |            1 | Galaxy Z flip 7 | Dynamic Amoled 2X 6.9 pulgadas | 25499.00 |     4 |
+----+-------------+--------------+-----------------+--------------------------------+----------+-------+

mysql> INSERT INTO articulo(id_producto, id_categoria, modelo, descripcion, precio,stock) VALUES (1,1,'Galaxy Z flip 7','6.9',23334,1);
ERROR 1644 (45000): Ya existe un producto con el mismo modelo en esta categoria.
~~~

##### 7. Actualizar la informacion de un cliente (direccion)
~~~sql
DELIMITER $$
CREATE PROCEDURE actualizar_domicilio(
    IN dom_id INT,IN n_e INT,IN c_p INT, IN cal VARCHAR(50), IN col VARCHAR(50),IN ciu VARCHAR(50),N est VARCHAR(50)
)
BEGIN
    UPDATE domicilio SET 
        numero_exterior = n_e,
        codigo_postal = c_p,
        calle = cal,
        colonia = col,
        ciudad = ciu,
        estado = est 
    WHERE id = dom_id;
END$$
DELIMITER ;
~~~
~~~bash
mysql> SELECT *FROM domicilio WHERE id=1;
+----+-----------------+---------------+-------------+----------------+-------------------+--------+
| id | numero_exterior | codigo_postal | calle       | colonia        | ciudad            | estado |
+----+-----------------+---------------+-------------+----------------+-------------------+--------+
|  1 |             123 | 12345         | Calle Falsa | Colonia Centro | Ciudad de M├®xico | CDMX   |
+----+-----------------+---------------+-------------+----------------+-------------------+--------+
1 row in set (0.00 sec)

mysql> SOURCE act_domicilio.sql;
Query OK, 0 rows affected (0.02 sec)
mysql> CALL actualizar_domicilio(1,255,'01800','Granjas','Rio Ondo','Naucalpan','Mexico');
Query OK, 1 row affected (0.03 sec)

mysql> SELECT *FROM domicilio WHERE id=1;
+----+-----------------+---------------+---------+----------+-----------+--------+
| id | numero_exterior | codigo_postal | calle   | colonia  | ciudad    | estado |
+----+-----------------+---------------+---------+----------+-----------+--------+
|  1 |             255 | 01800         | Granjas | Rio Ondo | Naucalpan | Mexico |
+----+-----------------+---------------+---------+----------+-----------+--------+
1 row in set (0.00 sec)

mysql>
~~~

##### Generar un reporte con los productos con menor stock (menos de 5 unidades)

~~~sql
CREATE VIEW reporte_stock AS
SELECT p.nombre AS producto, a.modelo, a.stock AS articulo
FROM articulo a
INNER JOIN producto p ON a.id_producto = p.id
WHERE a.stock < 5;
~~~

LLamamos en la terminal de sql

~~~bash
mysql> SELECT * FROM reporte_stock;
~~~

El resultado es :

~~~bash
+----------+-------------------------+----------+
| producto | modelo                  | articulo |
+----------+-------------------------+----------+
| Samsung  | Galaxy Z flip 7         |        2 |
| Samsung  | Galaxy Tab S10 FE       |        3 |
| Apple    | MacBook Air 13          |        4 |
| Apple    | Ipad Mini 8             |        3 |
| Huawei   | Pura 70 Ultra           |        4 |
| Huawei   | Nova 13 Pro             |        4 |
| Huawei   | Matepad Se 11           |        3 |
| Huawei   | MateBook 14             |        4 |
| Huawei   | Mate X6                 |        2 |
| Huawei   | Mate Xt Ultimate Design |        3 |
| LG       | Gamer Standart WQHD 45  |        2 |
| LG       | Gamer Standart 4K 32    |        3 |
| Motorola | Moto Razr 60            |        2 |
| Honor    | Pad X8A                 |        3 |
| Honor    | Pad 9                   |        4 |
| Honor    | Magic V3                |        2 |
| Lenovo   | Idea Tab pro            |        3 |
| Lenovo   | Yoga Slim 7             |        4 |
| Lenovo   | Thinkphone              |        2 |
+----------+-------------------------+----------+
~~~


##### Resultados de pruebas y anlaisis de rendimiento

#### Index

Los indices mejoran el rendimiento de las consultas al permitir busquedas mas rapidas

El EXPLAIN se utiliza para analizar el plan de ejecucion;
~~~sql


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
~~~
~~~bash
mysql> SELECT * FROM articulo WHERE precio >30000;
+----+-------------+--------------+-------------------------+---------------------------------------------------------------+----------+-------+
| id | id_producto | id_categoria | modelo                  | descripcion                                                   | precio   | stock |
+----+-------------+--------------+-------------------------+---------------------------------------------------------------+----------+-------+
| 16 |           3 |            1 | Mate X6                 | Panatalla pegable 6.4 pulgadas OLED                           | 32199.00 |     2 |
| 25 |           6 |            1 | Magic V3                | Pantalla AMOLED de 8 pulgadas con 12 GB de RAM                | 45999.00 |     2 |
| 28 |           7 |            2 | Gamer Legion 7          | Pantalla de 16 pulgadas Intel core i9 NVIDIA GeForce RTX 4090 | 55999.00 |     5 |
| 18 |           3 |            1 | Mate Xt Ultimate Design | Pantalla peglable de 6.4 pulgadas OLED con resolucion 1.5K    | 69999.00 |     3 |
+----+-------------+--------------+-------------------------+---------------------------------------------------------------+----------+-------+
4 rows in set (0.00 sec)

mysql> EXPLAIN SELECT * FROM articulo WHERE precio >30000;
+----+-------------+----------+------------+-------+---------------+------------+---------+------+------+----------+-----------------------+
| id | select_type | table    | partitions | type  | possible_keys | key        | key_len | ref  | rows | filtered | Extra                 |
+----+-------------+----------+------------+-------+---------------+------------+---------+------+------+----------+-----------------------+
|  1 | SIMPLE      | articulo | NULL       | range | idx_precio    | idx_precio | 5       | NULL |    4 |   100.00 | Using index condition |
+----+-------------+----------+------------+-------+---------------+------------+---------+------+------+----------+-----------------------+
~~~

~~~bash
mysql> SELECT * FROM articulo WHERE modelo = 'Mate X6';
+----+-------------+--------------+---------+-------------------------------------+----------+-------+
| id | id_producto | id_categoria | modelo  | descripcion                         | precio   | stock |
+----+-------------+--------------+---------+-------------------------------------+----------+-------+
| 16 |           3 |            1 | Mate X6 | Panatalla pegable 6.4 pulgadas OLED | 32199.00 |     2 |
+----+-------------+--------------+---------+-------------------------------------+----------+-------+
1 row in set (0.00 sec)
~~~
~~~bash
mysql> SELECT * FROM resenas WHERE calificacion > 3;
+----+-------------+------------+--------------+-----------------------------------------------------------+
| id | id_articulo | id_cliente | calificacion | comentario                                                |
+----+-------------+------------+--------------+-----------------------------------------------------------+
|  1 |           2 |          2 |            4 | Buen rendimiento, aunque esperaba un poco más de batería. |
|  9 |           2 |          2 |            4 | Muy buen equipo                                           |
| 12 |           2 |          2 |            4 | Buen producto, llegó rápido                               |
|  8 |           1 |          1 |            5 | Excelente producto                                        |
| 11 |           1 |          1 |            5 | Excelente calidad y servicio                              |
| 14 |           4 |          4 |            5 | Muy satisfecho con la compra                              |
+----+-------------+------------+--------------+-----------------------------------------------------------+
6 rows in set (0.00 sec)

mysql> EXPLAIN SELECT * FROM resenas WHERE calificacion > 3;
+----+-------------+---------+------------+-------+------------------+------------------+---------+------+------+----------+-----------------------+
| id | select_type | table   | partitions | type  | possible_keys    | key              | key_len | ref  | rows | filtered | Extra                 |
+----+-------------+---------+------------+-------+------------------+------------------+---------+------+------+----------+-----------------------+
|  1 | SIMPLE      | resenas | NULL       | range | idx_calificacion | idx_calificacion | 4       | NULL |    6 |   100.00 | Using index condition |
+----+-------------+---------+------------+-------+------------------+------------------+---------+------+------+----------+-----------------------+
1 row in set, 1 warning (0.03 sec)

mysql> SELECT * FROM pedido WHERE fecha = '2023-10-01';
+----+------------+------------+
| id | id_cliente | fecha      |
+----+------------+------------+
|  1 |          1 | 2023-10-01 |
| 11 |          1 | 2023-10-01 |
+----+------------+------------+

mysql> EXPLAIN SELECT * FROM pedido WHERE fecha = '2023-10-01';
+----+-------------+--------+------------+------+----------------------------+------------------+---------+-------+------+----------+-------+
| id | select_type | table  | partitions | type | possible_keys              | key              | key_len | ref   | rows | filtered | Extra |
+----+-------------+--------+------------+------+----------------------------+------------------+---------+-------+------+----------+-------+
|  1 | SIMPLE      | pedido | NULL       | ref  | idx_fecha_pedido,idx_fecha | idx_fecha_pedido | 3       | const |    2 |   100.00 | NULL  |
+----+-------------+--------+------------+------+----------------------------+------------------+---------+-------+------+----------+-------+
~~~

Prueba de ejecucion de la insercion de una reseña de un cliente que no a comprado el producto

~~~bash
mysql> INSERT INTO resenas(id_articulo, id_cliente, calificacion, comentario) VALUES
    -> (19, 19, 4, 'Buen rendimiento, aunque esperaba un poco más de batería.');
ERROR 1644 (45000): El cliente no ha comprado este producto.

~~~

#### Concluciones y lecciones aprendidas

Concluciones el sistema esta adaptado a los requerimientos dados y a las propuetas dadas, pero se le agleron otros elementos para un mejor para un mejor manejo de datos, distribucion y relacion de ellos con el fin de buscar la normalizacion y la FN3 con el fin de rendimiento y escalabilidad.

La base de datos puede ser escalable con el tiempo ejemplo almacenamiento de datos bancarios para pagos, implementacion de departamentos aparte de equipos electronicos.


Lecciones aprendidas:

1. Saber comprender y analisar los problemas para tener la mejor solucion.

2. Saber diseñar nos ayuda a poder visualar  como distribuimos los datos de una manera que no genere redundancias y dependencias inecesarias que causen conflictos a futuro.


