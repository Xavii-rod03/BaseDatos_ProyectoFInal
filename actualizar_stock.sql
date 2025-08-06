-- Proceso para actualizar el stock depues de registrar una compra
DELIMITER // -- delimitado

CREATE TRIGGER actualizar_stock -- Creacion del trigger
AFTER INSERT ON detalles_pedido -- Insertara los datos en detalles de pedido
FOR EACH ROW
BEGIN
    
    UPDATE articulo 
    SET stock = stock - NEW.cantidad  -- Restara la cantidad del pedido
    WHERE id = NEW.id_articulo;
END;
//

DELIMITER ;
