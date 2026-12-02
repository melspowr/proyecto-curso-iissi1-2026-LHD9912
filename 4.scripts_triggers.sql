	DELIMITER //
	-- Control sobre edicion de capas
CREATE OR REPLACE TRIGGER tEdicionCapa
BEFORE UPDATE ON Capas FOR EACH ROW
BEGIN
		DECLARE rol ENUM('propietario', 'editor', 'lector');
		SELECT r.tipoRol INTO rol FROM roles r WHERE (new.usuarioId = r.usuarioId AND NEW.lienzoId = r.lienzoId);
		
		IF (rol = 'lector' OR rol IS NULL) THEN
			SIGNAL SQLSTATE '45001' SET MESSAGE_TEXT = 'Un lector no puede cambiar el contenido de una capa';
		END IF;
	END //
	DELIMITER ;
	
	DELIMITER //
	-- Control sobre las autovaloraciones
CREATE OR REPLACE TRIGGER tAutovaloraciones
BEFORE INSERT ON Comentarios FOR EACH ROW
BEGIN
		DECLARE rol ENUM('propietario', 'editor', 'lector');
		SELECT r.tipoRol INTO rol 
		FROM roles r WHERE 
		(NEW.lienzoId = r.lienzoId AND NEW.usuarioId = r.usuarioId);
		
		IF (rol = 'propietario' AND NEW.valoracion IS NOT NULL) THEN
			SIGNAL SQLSTATE '45003' SET MESSAGE_TEXT = 'Un propietario no puede dejar un comentario en su lienzo';
		END IF;
	END //
	DELIMITER ;
	
	DELIMITER //
  -- Control sobre Minimo de Categorías
CREATE OR REPLACE TRIGGER tMinimoUnaCategoria
BEFORE DELETE ON LienzosCategorias FOR EACH ROW
BEGIN
    DECLARE numCategorias INT;

    SELECT COUNT(*) INTO numCategorias
    FROM LienzosCategorias
    WHERE lienzoId = OLD.lienzoId;

    IF (numCategorias <= 1) THEN
        SIGNAL SQLSTATE '45002'
        SET MESSAGE_TEXT = 'Error: Un lienzo debe tener siempre al menos una categoría asignada.';
    END IF;
END //

DELIMITER ;
