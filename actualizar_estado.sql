DELIMITER $$
-- Proceso para actualizar el estado de un pedido
CREATE PROCEDURE actualizar_estado( -- Creacion del proceso
    IN dp_id INT,IN est VARCHAR(20) -- Variables para insertar los el id para buscar el pedido y est que sera el nuevo valor de estado
)
BEGIN
    UPDATE detalles_pedido SET estado = est -- Actualizacion del estado
    WHERE id = dp_id; -- Mientras el id apereca en detalles de pedido
END$$

DELIMITER ;