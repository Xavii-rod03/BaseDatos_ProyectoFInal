-- Consluta que muetra los pedidos con el estado pendiente uniendo las tablas de nombre_cliente con nombre y apellido 
SELECT nc.nombre AS nombre_cliente, nc.apellido_paterno, nc.apellido_materno, dp.estado
FROM detalles_pedido dp
JOIN pedido p ON dp.id_pedido = p.id
JOIN cliente c ON p.id_cliente = c.id
JOIN nombre_cliente nc ON c.id_nombre_cliente = nc.id
WHERE dp.estado = 'pendiente';


-- Consulta que agrupa los articulos por categoria ademas los ordena de manera acendente
SELECT c.nombre AS categoria, p.nombre AS producto, a.modelo, a.precio, a.stock
FROM articulo a
JOIN producto p ON a.id_producto = p.id JOIN categoria c ON a.id_categoria = c.id
WHERE a.stock > 0 -- Mientras que haya disponibilidad
ORDER BY c.nombre, a.precio DESC; -- los ordena por nombre de categoria y despues por precio 

GROUP BY a.categoria AC

-- Consulta que primero saca el promedio y depues seleciona con la mejor calificacion

WITH promedio AS(
SELECT a.modelo AS articulo,
    AVG(r.calificacion) AS calificacion
FROM resenas r
JOIN articulo a ON r.id_articulo = a.id
GROUP BY a.id
)
SELECT * FROM promedio WHERE calificion = (SELECT MAX(calificacion) FROM promedio);