-- Trigger 1: Control sobre Inserción de capas
DELIMITER //

CREATE OR REPLACE TRIGGER tInsercionCapa
BEFORE INSERT ON Capas FOR EACH ROW
BEGIN
	DECLARE rol ENUM('propietario', 'editor', 'lector');
	SELECT r.tipoRol INTO rol FROM Roles r WHERE (new.usuarioId = r.usuarioId AND NEW.lienzoId = r.lienzoId);
	
	IF (rol = 'lector' OR rol IS NULL) THEN
		SIGNAL SQLSTATE '45001' SET MESSAGE_TEXT = 'Solo el propietario o un editor pueden crear capas en el lienzo';
	END IF;
END //
DELIMITER ;

-- Trigger 2: Control sobre actualizacion de capas
DELIMITER //

CREATE OR REPLACE TRIGGER tEdicionCapaUpdate
BEFORE UPDATE ON Capas FOR EACH ROW
BEGIN
	DECLARE rol ENUM('propietario', 'editor', 'lector');
		-- Comprueba que no se ha cambiado el propietario ni el lienzo al que está asociada la capa, ya que esto no se puede
	IF NEW.usuarioId != OLD.usuarioId OR NEW.lienzoId != OLD.lienzoId THEN
    	SIGNAL SQLSTATE '45001'
   	SET MESSAGE_TEXT = 'No se puede cambiar el autor ni el lienzo de una capa';
   END IF;
    	
	SELECT r.tipoRol INTO rol FROM Roles r WHERE (new.usuarioId = r.usuarioId AND NEW.lienzoId = r.lienzoId);
	IF (rol = 'lector' OR rol IS NULL) THEN
		SIGNAL SQLSTATE '45001' SET MESSAGE_TEXT = 'Solo el propietario o un editor pueden modificar capas en el lienzo';
	END IF;
END //
DELIMITER ;

-- Trigger 3: Control sobre la insercion de comentarios y valoraciones de editores y propietarios de un lienzo	
DELIMITER //

CREATE OR REPLACE TRIGGER tAutovaloracionesInsert 
BEFORE INSERT ON Comentarios FOR EACH ROW

BEGIN
	DECLARE rol ENUM('propietario', 'editor', 'lector');
		
	IF (NEW.valoracion IS NOT NULL) THEN
		SELECT r.tipoRol INTO rol FROM roles r WHERE 
		(NEW.lienzoId = r.lienzoId AND NEW.usuarioId = r.usuarioId);
		
		IF (rol = 'propietario' OR rol = 'editor') THEN
			SIGNAL SQLSTATE '45003' 	
			SET MESSAGE_TEXT = 'Ni el propietario ni editores pueden valorar su propio lienzo';
		END IF;
		
	END IF;
END //
DELIMITER ;

-- Trigger 4: Control sobre la actualización de comentarios y valoraciones de editores y propietarios de un lienzo	
DELIMITER //

CREATE OR REPLACE TRIGGER tAutovaloracionesUpdate
BEFORE UPDATE ON Comentarios FOR EACH ROW

BEGIN
	DECLARE rol ENUM('propietario', 'editor', 'lector');
		
	IF (NEW.valoracion IS NOT NULL) THEN
		SELECT r.tipoRol INTO rol FROM Roles r 
		WHERE (NEW.lienzoId = r.lienzoId AND NEW.usuarioId = r.usuarioId);
		
		IF (rol = 'propietario' OR rol = 'editor') THEN
			SIGNAL SQLSTATE '45003' 	
			SET MESSAGE_TEXT = 'Ni el propietario ni editores pueden valorar su propio lienzo';
		END IF;
		
	END IF;
END //
DELIMITER ;

-- Trigger 5: Control sobre la eliminación de la última categoria asociada al lienzo 
DELIMITER //

CREATE OR REPLACE TRIGGER tMinimoUnaCategoria
BEFORE DELETE ON LienzosCategorias FOR EACH ROW
BEGIN
    DECLARE numCategorias INT;

    SELECT COUNT(*) INTO numCategorias
    FROM LienzosCategorias
    WHERE lienzoId = OLD.lienzoId;

    IF (numCategorias <= 1) THEN
        SIGNAL SQLSTATE '45002'
        SET MESSAGE_TEXT = 'Un lienzo debe tener siempre al menos una categoría asignada.';
    END IF;
END //

-- Trigger 6: Impide dejar comentarios en un lienzo privado sin invitación

DELIMITER //
CREATE OR REPLACE TRIGGER tComentarioLienzoPrivado
BEFORE INSERT ON Comentarios FOR EACH ROW
BEGIN
	IF NEW.usuarioId IS NOT NULL
		AND obtener_rol(NEW.usuarioId, NEW.lienzoId) IS NULL THEN
      SIGNAL SQLSTATE '45006'
      SET MESSAGE_TEXT = 'No se puede comentar en un lienzo privado sin invitación';
    END IF;
END//
DELIMITER ;

-- Trigger 7: Control sobre el la duplicidad de propietario de un lienzo (Insert)
DELIMITER //

CREATE OR REPLACE TRIGGER tDuenoUnicoInsert
BEFORE INSERT ON Roles FOR EACH ROW
BEGIN
	IF NEW.tipoRol = 'propietario' AND EXISTS (
		SELECT tipoRol FROM Roles
		WHERE lienzoId = NEW.lienzoId AND tipoRol = 'propietario') THEN
		SIGNAL SQLSTATE '45007'
		SET MESSAGE_TEXT = 'Un lienzo solo puede tener un propietario';
	END IF;
END //
DELIMITER ;

-- Trigger 8: Control sobre la duplicidad de propietario de un lienzo (Update)
DELIMITER //

CREATE OR REPLACE TRIGGER tDuenoUnicoUpdate
BEFORE UPDATE ON Roles FOR EACH ROW
BEGIN
	IF NEW.tipoRol = 'propietario' AND EXISTS (
		SELECT tipoRol FROM Roles
		WHERE lienzoId = NEW.lienzoId AND tipoRol = 'propietario' AND id != NEW.id) THEN
		SIGNAL SQLSTATE '45007'
		SET MESSAGE_TEXT = 'Un lienzo solo puede tener un propietario';
	END IF;
END //
DELIMITER ;

-- Trigger 9: Un lienzo bifurcado hereda la licencia del origen y no puede cambiarla
DELIMITER //
CREATE OR REPLACE TRIGGER tLicenciaBifurcacion
BEFORE INSERT ON Lienzos FOR EACH ROW
BEGIN
	DECLARE v_licencia INT;
	IF NEW.lienzoOrigenId IS NOT NULL THEN
		SELECT licenciaId INTO v_licencia FROM Lienzos WHERE id = NEW.lienzoOrigenId;
		IF NEW.licenciaId != v_licencia THEN
			SIGNAL SQLSTATE '45009'
			SET MESSAGE_TEXT = 'Un lienzo bifurcado debe mantener la licencia de su origen';
		END IF;
	END IF;
END //
DELIMITER ;
