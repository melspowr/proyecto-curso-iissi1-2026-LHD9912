-- Funcion 1: Calcular la valoracion global de un lienzo
DELIMITER //

CREATE FUNCTION calcular_valoracion_global(lienzoId INT)
RETURNS DECIMAL(3, 2)
BEGIN
    DECLARE valoracionG DECIMAL(3, 2);

    SELECT AVG(comentarios.valoracion) INTO valoracionG
    FROM lienzos LEFT JOIN comentarios ON comentarios.lienzoId = lienzos.id;

    RETURN valoracionG;
END//

DELIMITER ;

-- Funcion 2: Calcular el número de capas en cada lienzo
DELIMITER //

CREATE OR REPLACE FUNCTION calcular_num_capas(lienzoId INT)
RETURNS INT
BEGIN
    DECLARE numCapas INT;

	 SELECT COUNT(*) INTO numCapas
    FROM capas WHERE capas.lienzoId = lienzoId;

    RETURN numCapas;
END//

DELIMITER ;
