-- Creacion de un proceso almacenado para la verifiaccion que un producto no se duplque ni con categoria distintas
DELIMITER //

CREATE TRIGGER validar_producto -- Cracionn del trigger
BEFORE INSERT ON articulo
FOR EACH ROW
BEGIN
    DECLARE contador INT; -- contaror
    SELECT COUNT(*)
    INTO contador -- Cambiara el contador al encontrar un producto
    FROM articulo
    WHERE modelo = NEW.modelo AND id_categoria = NEW.id_categoria;
    IF contador > 0 THEN -- Si el contador es mayor a 0 lanzara un mesaje
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Ya existe un producto con el mismo modelo en esta categoria.';
    END IF;
END;
//
DELIMITER ;