INSERT INTO Usuarios (nombre, correo, contraseña) VALUES ('', '', '');
INSERT INTO Usuarios (nombre, correo, contraseña) VALUES ('', '', '');
INSERT INTO Usuarios (nombre, correo, contraseña) VALUES ('', '','');

INSERT INTO Lienzos (nombre, fechaCreacion, registroCambios) VALUES ('','2026-02-09', '');
INSERT INTO Lienzos (nombre, fechaCreacion, registroCambios) VALUES ('','2007-03-08');
INSERT INTO Lienzos (nombre, fechaCreacion, registroCambios) VALUES ('','2009-06-09', '');

INSERT INTO Roles (usuarioId,)  VALUES (
	select id from Usuarios where nombre = ''
	)
