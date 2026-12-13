INSERT INTO Usuarios (nombre, correo, contraseña, fechaBaja) VALUES
('Melo', 'melspowr@yahoo.com', 'amoWindows', NULL),
('Lu', 'Lusilu@gmail.com', 'lucaMeDaMiedo', NULL),
('Ivan', 'Darka17@gmail.com', 'soyUnPoquilloJudío67', NULL),
('Pablo',  'pablo.exusuario@example.com', 'contraseña',   '2026-10-15 09:30:00');

INSERT INTO Licencias (nombre) VALUES
('GNU GPL v3'),
('GNU AGPL v3'),
('Creative Commons BY-SA 4.0'),
('GNU FDL v1.3');

INSERT INTO Lienzos (nombre, fechaCreacion, registroCambios,esPublico, fechaEliminacion, lienzoOrigenId, licenciaId) VALUES
('Apuntes ADDA', '2026-09-01', 'Lu añade Tema 3, Melo añade Recursividad multiple',TRUE, NULL, NULL,3),
('Dibujo de William Chocolate', '2026-11-04', 'Melo elimina una Capa',TRUE, NULL, NULL,3),
('Apuntes ADDA (copia de Melo)','2026-10-01', 'Ivan edita Tema 3', TRUE, NULL, 1, 3),
('Apuntes obsoletos','2026-08-20', NULL,FALSE, NOW()-INTERVAL 2 DAY, NULL, 2),
('Sintaxis básica de hebreo', '2026-11-01', 'Ivan elimina Tema 2',TRUE, NULL, NULL, 1);

INSERT INTO Categorias (nombre) VALUES
('Programación'),
('Dibujo'),
('Algoritmia'),
('Idiomas'),
('Matemáticas'),
('Lógica'),
('Bases de datos'),
('Proyectos');

INSERT INTO LienzosCategorias (lienzoId, categoriaId) VALUES
(1,3), (1,1),
(2,2), (2,8),
(3,3), (3,1),
(4,1),
(5,4), (5,6); 

INSERT INTO Roles (usuarioId, lienzoId, tipoRol) VALUES
-- Lienzo 1: Propietario Lu, Editores Melo e Ivan
(2, 1, 'propietario'),
(1, 1, 'editor'),
(3, 1, 'editor'),
-- Lienzo 2: Propietario Lu, Editor Melo
(2, 2, 'propietario'),
(1, 2, 'editor'),
-- Lienzo 3: Propietario Ivan, Editor Lu
(3, 3, 'propietario'),
(2, 3, 'editor'),
-- Lienzo 4: Propietario Ivan, Lector Lu
(3, 4, 'propietario'),
(2, 4, 'lector'),
-- Lienzo 5: Propietario Melo, Editor Ivan
(1, 5, 'propietario'),
(3, 5, 'editor');

INSERT INTO Capas (lienzoId, usuarioId, contenido, fechaCreacion, fechaEliminacion) VALUES
(1, 2, NULL, '2026-09-01 10:00:00', NULL),
(1, 1, NULL, '2026-09-05 16:30:00', NULL),
(1, 3, NULL, '2026-09-07 19:15:00', NULL),
(2, 2, NULL, '2026-11-04 18:00:00', NULL),
(2, 1, NULL, '2026-11-05 12:00:00', NULL),
(3, 3, NULL, '2026-11-01 11:00:00', NULL),
(3, 2, NULL, '2026-11-02 17:20:00', NOW()-INTERVAL 2 DAY),
(4, 3, NULL, '2026-11-04 09:45:00', NULL),
(5, 3, NULL, '2026-11-05 09:45:00', NULL);


INSERT INTO Carpetas (usuarioId, carpetaPadreId, nombre, fechaCreacion, descripcion, esPublico) VALUES
(3, NULL, 'Estudios', '2026-09-16', 'Sacadme de la US', TRUE),
(3, 1, 'ADDA', '2026-09-18', 'Apuntes, exámenes, ejercicios y más para superar la tediosa y tétrica asignatura de programación!', TRUE),
(1, NULL, 'DibujosPerrosMarrones', '2026-09-02', 'Dibujos del perro onubense que inspiró al nombre de este sitio web', FALSE),
(3, 1,'Idiomas', '2026-10-20', 'Lienzos de idiomas que quiero tener a mano para estudiar', TRUE),
(3, 4,'HebreoDesde0', '2026-11-04', 'Saber hebreo está de moda! No te quedes atrás en los tiempos venideros y aprende desde 0 de forma fácil y sencilla', TRUE),
(3, NULL, 'Programación', CURDATE() - INTERVAL 2 MONTH, 'Lienzos de programación', FALSE);

INSERT INTO LienzosCarpetas (lienzoId, carpetaId) VALUES
(2, 3),
(3, 2),
(5, 5),
(1, 6), (3, 6);

INSERT INTO Comentarios (lienzoId, usuarioId, contenido, fechaComentario, valoracion) VALUES
(5, 2, 'Magníficos apuntes sobre la lengua prometida desde hace 3000 años', '2026-11-04', 4.5),
(3, 1, 'No me gustan los apuntes, parecen hechos por alguien tacaño, ahorra mucho en todo', CURDATE(), 1),
(1, 4, 'Muy buenos apuntes, ahora solo me queda entenderlos', '2026-10-15', 4.5),
(1, 4, 'Gracias por compartir los apuntes', CURDATE()-INTERVAL 2 MONTH, NULL),
(3, 2, 'Buen resumen del tema 3',CURDATE()-INTERVAL 2 MONTH, NULL);

INSERT INTO Chats (lienzoId, descripcion, fechaCreacion) VALUES
(1, 'Chat del lienzo Apuntes ADDA', '2026-09-01'),
(2, 'Chat del lienzo Dibujo de William Chocolate', '2026-11-04'),
(3, 'Chat sobre los cambios de Apuntes ADDA v2', '2026-10-01'),
(4, 'Chat del lienzo Apuntes obsoletos', '2026-08-20'),
(5, 'Chat del lienzo Sintaxis básica de hebreo', '2026-11-01');

INSERT INTO Mensajes (chatId, usuarioId, contenido, fechaHora) VALUES
(1, 2, 'Aviso!!! Máximo de 20 minutos mirando los apuntes, si estás más tiempo empezarás a perder pelo PERMANENTEMENTE de forma preocupantemente rápida en una relación de x*10^x siendo x los minutos extras que pases ahí', '2026-09-01 10:05:00'),
(1, 1, 'Es normal que todas las ganas de tener un futuro y de prolongar tu vida se vayan de tu cuerpo intentando hacer la práctica de grafos?', '2026-09-05 16:35:00'),
(2, 2, 'Estaré trabajando en el perro chicos, podeis ir viendo el progreso', '2026-11-04 18:10:00'),
(2, 1, 'Yo me encargo de hacerle la parienta al Willcho, que se le ve solillo', '2026-11-06 20:50:00'),
(5, 1, 'Shalom!', '2026-11-01 11:30:00'),
(5, 3, 'Qué hago si mi frigo no tiene modo shabat?', '2026-11-02 17:25:00');
