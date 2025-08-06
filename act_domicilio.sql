DELIMITER $$
CREATE PROCEDURE actualizar_domicilio( -- Cracion del proceso
-- Nuevos valores insertados
    IN dom_id INT,IN n_e INT,IN c_p VARCHAR(15), IN cal VARCHAR(50), IN col VARCHAR(50),IN ciu VARCHAR(50),IN est VARCHAR(50)
)
BEGIN
--Actualizacion de los datos
    UPDATE domicilio SET
    -- CAmbios de los valores por los nuevos 
        numero_exterior = n_e,
        codigo_postal = c_p,
        calle = cal,
        colonia = col,
        ciudad = ciu,
        estado = est 
    WHERE id = dom_id;-- Condicion para saber si exite el id y poder actualizar
END$$
DELIMITER ;
