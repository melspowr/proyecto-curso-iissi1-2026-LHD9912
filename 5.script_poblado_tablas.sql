INSERT INTO Usuarios (usuario, correo, contraseña) VALUES
('Melo', 'melspowr@yahoo.com', 'amoWindows'),
('Lu', 'Lusilu@gmail.com', 'lucaMeDaMiedo'),
('Ivan', 'Darka17@gmail.com', 'soyUnPoquilloJudío67');

INSERT INTO Lienzos (nombre, fechaCreacion) VALUES
('Apuntes ADDA', '2026-09-01 10:00:00'),
('Dibujo de William Chocolate', '2026-11-04 18:00:00'),
('Sintaxis básica de hebreo', '2026-11-01 11:00:00');

INSERT INTO Roles (usuarioId, lienzoId, tipoRol) VALUES
(2, 1, 'propietario'),
(1, 1, 'editor'),
(3, 1, 'editor'),
(2, 2, 'propietario'),
(1, 2, 'editor'),
(3, 2, 'editor'),
(1, 3, 'propietario'),
(2, 3, 'editor'),
(3, 3, 'lector');

INSERT INTO Capas (lienzoId, usuarioId, numeroCapa, fechaCreacion) VALUES
(1, 2, 1, '2026-09-01 10:00:00'),
(1, 1, 2, '2026-09-05 16:30:00'),
(1, 3, 3, '2026-09-07 12:15:00'),
(2, 2, 1, '2026-11-04 18:00:00'),
(2, 1, 2, '2026-11-05 09:30:00'),
(2, 3, 3, '2026-11-06 20:45:00'),
(3, 1, 1, '2026-11-01 11:00:00'),
(3, 2, 2, '2026-11-02 17:20:00'),
(3, 1, 3, '2026-11-03 19:10:00');

INSERT INTO Categorias (nombre) VALUES
('ADDA'),
('DibujosPerrosMarrones'),
('HebreoDesde0');

INSERT INTO LienzosCategorias (lienzoId, categoriaId) VALUES
(1, 1),
(2, 2),
(3, 3);

INSERT INTO Carpetas (usuarioId, nombre, fechaCreacion, descripcion) VALUES
(3, 'ADDA', '2026-09-18 09:00:00', 'Apuntes, exámenes, ejercicios y más para superar la tediosa y tétrica asignatura de programación!'),
(1, 'DibujosPerrosMarrones', '2026-09-02 12:00:00', 'Dibujos del perro onubense que inspiró al nombre de este sitio web'),
(2, 'HebreoDesde0', '2026-11-04 18:30:00', 'Saber hebreo está de moda! No te quedes atrás en los tiempos venideros y aprende desde 0 de forma fácil y sencilla'),
(3, 'Idiomas', '2026-10-20 09:00:00', 'Lienzos de idiomas que quiero tener a mano para estudiar');

INSERT INTO LienzosCarpetas (lienzoId, carpetaId) VALUES
(1, 1),
(2, 2),
(3, 3),
(3, 4);

INSERT INTO Comentarios (lienzoId, usuarioId, contenido, fechaComentario, valoracion) VALUES
(3, 3, 'Magníficos apuntes sobre la lengua prometida desde hace 3000 años', '2026-11-04 20:00:00', 4.5),
(3, 2, 'No me gustan los apuntes, parecen hechos por alguien tacaño, ahorra mucho en todo', '2026-11-05 10:15:00', 1),
(1, 3, 'Muy buenos apuntes, ahora solo me queda entenderlos', '2026-09-10 17:40:00', 4.5);

INSERT INTO Chats (lienzoId, descripcion, fechaCreacion, numeroIntegrantes) VALUES
(1, 'Chat del lienzo Apuntes ADDA', '2026-09-01 10:00:00', 3),
(2, 'Chat del lienzo Dibujo de William Chocolate', '2026-11-04 18:00:00', 3),
(3, 'Chat del lienzo Sintaxis básica de hebreo', '2026-11-01 11:00:00', 2);

INSERT INTO Mensajes (chatId, usuarioId, contenido, fechaHora) VALUES
(1, 2, 'Aviso!!! Máximo de 20 minutos mirando los apuntes, si estás más tiempo empezarás a perder pelo PERMANENTEMENTE de forma preocupantemente rápida en una relación de x*10^x siendo x los minutos extras que pases ahí', '2026-09-01 10:05:00'),
(1, 1, 'Es normal que todas las ganas de tener un futuro y de prolongar tu vida se vayan de tu cuerpo intentando hacer la práctica de grafos?', '2026-09-05 16:35:00'),
(2, 2, 'Estaré trabajando en el perro chicos, podeis ir viendo el progreso', '2026-11-04 18:10:00'),
(2, 3, 'Yo me encargo de hacerle la parienta al Willcho, que se le ve solillo', '2026-11-06 20:50:00'),
(3, 1, 'Shalom!', '2026-11-01 11:30:00'),
(3, 2, 'Qué hago si mi frigo no tiene modo shabat?', '2026-11-02 17:25:00');

