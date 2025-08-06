DELIMITER //
-- Proceso para validar si el cliente a comprado el producto para poder opinar sobre el
CREATE TRIGGER validar_resena 
BEFORE INSERT ON resenas -- 
FOR EACH ROW
BEGIN
-- Compara hasta buscar y lo almacenara en contador 
    DECLARE cont INT;
    SELECT COUNT(*) 
    INTO cont
    FROM detalles_pedido dp
    JOIN pedido p ON dp.id_pedido = p.id
    WHERE dp.id_articulo = NEW.id_articulo AND p.id_cliente = NEW.id_cliente; 

    IF cont = 0 THEN -- Si no se encontro resultado en la busqueda lanzara un mensaje 
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'El cliente no ha comprado este producto.';
    END IF;
END;
//

DELIMITER ;