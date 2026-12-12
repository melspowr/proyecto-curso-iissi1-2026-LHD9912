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


-- Procedimiento 1: Un procedimiento que muestre los lienzos de un usuario dado, con su fecha y su valoración global, ordenados por fecha.

DELIMITER //

CREATE OR REPLACE PROCEDURE lienzos_ordenados(
	IN p_usuarioID INT
)
BEGIN
	DECLARE p_valoracion_global DECIMAL(3,2);
	
	SELECT usuarios.id AS usuario, lienzos.nombre AS nombre, lienzos.fechaCreacion AS fecha_creacion, p_valoracion_global AS valoracion_global
	FROM usuarios
	JOIN roles ON usuarios.id = roles.usuarioId
	WHERE p_valoracion_global = calcular_valoracion_global(roles.lienzoId)
	GROUP BY usuarios.id
	ORDER BY lienzos.fechaCreacion;
END //
DELIMITER ;

-- CALL lienzos_ordenados(2);
-- Procedimiento 2: Procedimiento que inserta categorías por defecto.

DELIMITER //

CREATE OR REPLACE PROCEDURE insercion_categorias()
BEGIN
	INSERT INTO categorias(nombre) 
	VALUES ('SO'),
	('Estudio sobre la física cuántica'),
	('Recetas de croquetas'),
	('IISSI1');
	INSERT INTO lienzoscategorias(lienzoId,categoriaId) 
	VALUES (1,2),
	(1,3),
	(1,5),
	(2,4),
	(1,6),
	(2,3);
END //
DELIMITER ;

-- CALL insercion_categorias();

-- Procedimiento 3: Insertar un comentario escrito por un usuario a un lienzo. Este tiene que tener el rol editor y su comentario debe tener una valoración
-- superior a 2,5.

DELIMITER //

CREATE OR REPLACE PROCEDURE comentar_con_control_acceso(
	IN p_lienzo_id INT,
	IN p_usuario_id INT,
	IN p_contenido TEXT,
	IN p_fecha_comentario DATE,
	IN p_valoracion DECIMAL(3,1)
)
BEGIN 
	
	DECLARE tipo_rol VARCHAR(255);
	
	IF p_valoracion>2.5 THEN
		SIGNAL SQLSTATE '45000'
			SET MESSAGE_TEXT = 'La valoración debe ser superior a 2.5';
	END IF;
	
	SET tipo_rol = 'editor';
	
	IF NOT EXISTS(SELECT roles.tipoRol
		 FROM roles
		 WHERE roles.usuarioId = p_usuario_id AND roles.lienzoId = p_lienzo_id AND roles.tipoRol = tipo_rol) THEN
		 	SIGNAL SQLSTATE '45001'
		 		SET MESSAGE_TEXT = 'El rol del usuario debe ser editor';
	END IF;
	
	INSERT INTO comentarios(lienzoId,usuarioId,contenido,fechaComentario,valoracion)
	VALUES (p_lienzo_id, p_usuario_id, p_contenido, p_fecha_comentario, p_valoracion);
END //
DELIMITER ;

-- CALL comentar_con_control_acceso(2, 3, 'El lienzo es muy claro y conciso está muy bien', CURDATE(), 3.4)

-- Procedimiento 4: Dado el id de un usuario, devolver cuántos lienzos de ese usuario han recibido comentarios durante el mes pasado.

DELIMITER //

CREATE OR REPLACE PROCEDURE num_lienzos_activos(
IN p_usuario_id INT,
OUT p_num_lienzos INT
)
BEGIN
	SELECT COUNT(DISTINCT lienzos.id) INTO p_num_lienzos
	FROM lienzos
	JOIN roles ON roles.lienzoId = lienzos.id
	WHERE roles.usuarioId = p_usuario_id AND
	roles.tipoRol = 'propietario' AND
	EXISTS(SELECT comentarios.id
			 FROM comentarios
			 WHERE comentarios.lienzoId = lienzos.id AND
			 MONTH(comentarios.fechaComentario) = MONTH(CURDATE()-INTERVAL 1 MONTH) AND
			 YEAR(comentarios.fechaComentario) = YEAR(CURDATE()-INTERVAL 1 MONTH));
END //
DELIMITER ;

-- CALL num_lienzos_activos(1,@num_total_lienzos);
	 
-- SELECT @num_total_lienzos;

-- Procedimiento 5: Cambiar la propiedad de un lienzo de un usuario a otro.

DELIMITER //

CREATE OR REPLACE PROCEDURE cambiar_propiedad_lienzo(
IN p_lienzo_id INT,
IN p_actual_prop_id INT,
IN p_nuevo_prop_id INT
)
BEGIN
	DECLARE rol_act_prop VARCHAR(255);
	DECLARE rol_nue_prop VARCHAR(255);
	
	SELECT roles.tipoRol INTO rol_act_prop
	FROM roles
	WHERE roles.usuarioId = p_actual_prop_id AND roles.lienzoId = p_lienzo_id;
	
	IF rol_act_prop IS NULL OR rol_act_prop != 'propietario' THEN
		SIGNAL SQLSTATE '45000'
			SET MESSAGE_TEXT = 'El rol del actual propietario debe ser propietario';
	END IF;
	
	SELECT roles.tipoRol INTO rol_nue_prop
	FROM roles
	WHERE roles.usuarioId = p_nuevo_prop_id AND roles.lienzoId = p_lienzo_id;
	
	IF rol_nue_prop IS NULL OR rol_nue_prop != 'editor' THEN
		SIGNAL SQLSTATE '45000'
			SET MESSAGE_TEXT = 'El rol del futuro propietario debe ser editor';
	END IF;
	
	UPDATE roles SET tipoRol = 'editor' WHERE roles.usuarioId=p_actual_prop_id AND roles.lienzoId=p_lienzo_id;
	
	UPDATE roles SET tipoRol = 'propietario' WHERE roles.usuarioId=p_nuevo_prop_id AND roles.lienzoId=p_lienzo_id;
END //
DELIMITER ;

-- CALL cambiar_propiedad_lienzo(1, 2, 1);
