-- Funcion 1: Calcular la valoracion global de un lienzo
DELIMITER //

CREATE FUNCTION calcular_valoracion_global(lienzoId INT)
RETURNS DECIMAL(3, 2)
DETERMINISTIC
BEGIN
    DECLARE valoracionG DECIMAL(3, 2);

    SELECT AVG(comentarios.valoracion) INTO valoracionG
    FROM lienzos LEFT JOIN comentarios ON comentarios.lienzoId = lienzos.id;

    RETURN valoracionG;
END//

DELIMITER ;
