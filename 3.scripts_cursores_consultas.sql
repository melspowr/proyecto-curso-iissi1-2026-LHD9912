-- Consulta 1: Buscar cuántos mensajes hay en el chat de cada lienzo

SELECT  lienzos.nombre AS lienzo ,COUNT(mensajes.id) AS num_mensajes
FROM lienzos
LEFT JOIN chats ON lienzos.id=chats.lienzoId
LEFT JOIN mensajes ON mensajes.chatId=chats.id
GROUP BY lienzos.id, lienzos.nombre;

-- Consulta 2:  Conseguir la valoración global

SELECT lienzos.nombre AS nombre_lienzos, AVG(comentarios.valoracion) AS valoracion_global
FROM lienzos
LEFT JOIN comentarios ON comentarios.lienzoId = lienzos.id
GROUP BY lienzos.id, lienzos.nombre;

-- Consulta 3: Conseguir los chats cuyo número de integrantes sea mayor o igual a 2.

SELECT chats.id AS chat, calcular_num_integrantes(chats.lienzoId) AS num_integrantes
FROM chats
GROUP BY chats.id
HAVING num_integrantes>=2;

-- Consulta 4: Buscar a todos los usuarios que comentaron en un lienzo durante el mes pasado.

SELECT usuarios.nombre AS nombre, COUNT(comentarios.usuarioId)
FROM usuarios
JOIN comentarios ON comentarios.usuarioId = usuarios.id
WHERE comentarios.fechaComentario>=(CURDATE()-INTERVAL 1 MONTH)
GROUP BY usuarios.id;

-- Consulta 5: Conseguir todos los lienzos con una valoración global mayor a 2, con al menos 2 categorías y con 3 capas

SELECT lienzos.nombre AS nombre, calcular_valoracion_global(lienzos.id) AS valoracion, COUNT(DISTINCT lienzoscategorias.id) AS numero_categorias,COUNT(DISTINCT capas.id) AS numero_capas
FROM lienzos
JOIN lienzoscategorias ON lienzoscategorias.lienzoId = lienzos.id
JOIN capas ON capas.lienzoId = lienzos.id
GROUP BY lienzos.id,lienzos.nombre
HAVING valoracion>2 AND numero_categorias>=2 AND numero_capas>=3;

-- Consulta 6: Listar los usuarios que sean propietarios de un lienzo y que en ese lienzo los numeros de integrantes sean mayores que 2.

SELECT DISTINCT usuarios.nombre AS nombre, roles.tipoRol AS rol
FROM usuarios
JOIN roles ON roles.usuarioId = usuarios.id
WHERE roles.tipoRol = 'propietario' AND EXISTS(SELECT calcular_num_integrantes(chats.lienzoId)
	FROM lienzos
	JOIN chats ON chats.lienzoId = lienzos.id
	WHERE calcular_num_integrantes(chats.lienzoId)>2 AND roles.lienzoId = lienzos.id);

-- Consulta 7: Listar todas las carpetas seleccionadas por las que se crearon hace 2 meses y que tengan dos o más lienzos contenidos cuyos
-- comentarios también fueron creados hace 2 meses.

SELECT carpetas.nombre AS carpeta, lienzoscarpetas.lienzoId AS lienzo
FROM carpetas
JOIN lienzoscarpetas ON lienzoscarpetas.carpetaId = carpetas.id
WHERE MONTH(carpetas.fechaCreacion) = MONTH(CURDATE()-INTERVAL 2 MONTH) AND YEAR(carpetas.fechaCreacion) = YEAR(CURDATE() - INTERVAL 2 MONTH) AND 
(SELECT COUNT(*) AS num_lienzos
FROM lienzoscarpetas lc
	WHERE lc.carpetaId = carpetas.id AND
	EXISTS(SELECT comentarios.fechaComentario
		FROM comentarios
		WHERE comentarios.lienzoId = lc.lienzoId AND
		MONTH(comentarios.fechaComentario) = MONTH(CURDATE()-INTERVAL 2 MONTH)
		AND YEAR(comentarios.fechaComentario) = YEAR(CURDATE() - INTERVAL 2 MONTH)))>=2;

-- Consulta 8: Listar los usuarios junto al número de comentarios que haya creado ordenados de mayor a menor.

SELECT usuarios.nombre AS nombre, COUNT(comentarios.id) AS num_comentarios
FROM usuarios
JOIN comentarios ON comentarios.usuarioId = usuarios.id
GROUP BY usuarios.id, usuarios.nombre
ORDER BY num_comentarios DESC;

-- Consulta 9: Calcular cuantos lienzos distintos tiene asignados un usuario según su tipo de rol

SELECT usuarios.nombre AS nombre, roles.tipoRol AS rol, COUNT(roles.lienzoId) AS lienzo
FROM usuarios
JOIN roles ON roles.usuarioId = usuarios.id
GROUP BY usuarios.id,usuarios.nombre, roles.tipoRol;

-- Consulta 10: Listar los lienzos cuyo numero de integrantes del chat sean mayores que la media.
SELECT lienzos.nombre, calcular_num_integrantes(lienzos.id) AS num_integrantes
FROM lienzos
JOIN chats ON chats.lienzoId = lienzos.id
WHERE calcular_num_integrantes(lienzos.id)>
	(SELECT AVG(calcular_num_integrantes(l.id))
	FROM Lienzos l);

