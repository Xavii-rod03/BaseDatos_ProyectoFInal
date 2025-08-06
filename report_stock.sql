-- Crea una consulta temporal con los productos que tengan menos de 5 unidades de productos


CREATE VIEW reporte_stock AS
SELECT p.nombre AS producto, a.modelo, a.stock AS articulo
FROM articulo a
INNER JOIN producto p ON a.id_producto = p.id
WHERE a.stock < 5;

-- Ejemplo de su uso.
-- SELECT * FROM report_stock;