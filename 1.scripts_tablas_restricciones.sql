DROP TABLE IF EXISTS LienzosCarpetas;
DROP TABLE IF EXISTS LienzosCategorias;
DROP TABLE IF EXISTS Mensajes;
DROP TABLE IF EXISTS Chats;
DROP TABLE IF EXISTS Comentarios;
DROP TABLE IF EXISTS Capas;
DROP TABLE IF EXISTS Roles;
DROP TABLE IF EXISTS Carpetas;
DROP TABLE IF EXISTS Categorias;
DROP TABLE IF EXISTS Lienzos;
DROP TABLE IF EXISTS Licencias;
DROP TABLE IF EXISTS Usuarios;


CREATE TABLE Usuarios (
    id INT PRIMARY KEY AUTO_INCREMENT,
    nombre VARCHAR(255) NOT NULL,
    correo VARCHAR(255) UNIQUE NOT NULL,
    contraseña VARCHAR(255) NOT NULL CHECK (CHAR_LENGTH(contraseña) >= 8),
    fechaBaja DATETIME
);

CREATE TABLE Licencias (
    id INT PRIMARY KEY AUTO_INCREMENT,
    nombre VARCHAR(255) NOT NULL UNIQUE CHECK (CHAR_LENGTH(nombre)>0)
);

CREATE TABLE Lienzos (
    id INT PRIMARY KEY AUTO_INCREMENT,
    nombre VARCHAR(255) NOT NULL CHECK (CHAR_LENGTH(nombre)>0),
    fechaCreacion DATE NOT NULL DEFAULT CURDATE(),
    registroCambios TEXT,
    esPublico BOOLEAN NOT NULL DEFAULT FALSE,
    fechaEliminacion DATETIME,
    lienzoOrigenId INT,
    licenciaId INT NOT NULL,
    FOREIGN KEY (lienzoOrigenId) REFERENCES Lienzos(id)
        ON DELETE SET NULL
		  ON UPDATE RESTRICT,
    FOREIGN KEY (licenciaId) REFERENCES Licencias(id)
        ON DELETE RESTRICT 
		  ON UPDATE CASCADE
);

CREATE TABLE Roles (
    id INT PRIMARY KEY AUTO_INCREMENT,
    usuarioId INT NOT NULL,
    lienzoId INT NOT NULL,
    tipoRol ENUM('propietario', 'editor', 'lector') NOT NULL,
    UNIQUE (usuarioId, lienzoId),
    FOREIGN KEY (usuarioId) REFERENCES Usuarios(id)
        ON DELETE RESTRICT
        ON UPDATE CASCADE,
    FOREIGN KEY (lienzoId) REFERENCES Lienzos(id)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);

CREATE TABLE Capas (
    id INT PRIMARY KEY AUTO_INCREMENT,
    lienzoId INT NOT NULL,
    usuarioId INT NOT NULL,
    contenido TEXT,
    fechaCreacion DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP(),
    fechaEliminacion DATETIME NULL,
	 FOREIGN KEY (lienzoId) REFERENCES Lienzos(id)
        ON DELETE CASCADE
        ON UPDATE CASCADE,
    FOREIGN KEY (usuarioId) REFERENCES Usuarios(id)
        ON DELETE RESTRICT
        ON UPDATE CASCADE
);

CREATE TABLE Comentarios (
    id INT PRIMARY KEY AUTO_INCREMENT,
    lienzoId INT NOT NULL,
    usuarioId INT,
    contenido TEXT NOT NULL CHECK (CHAR_LENGTH(contenido) > 0),
    fechaComentario DATE NOT NULL DEFAULT CURDATE(),
    valoracion DECIMAL(4, 2) CHECK (valoracion BETWEEN 0 AND 5),
    FOREIGN KEY (lienzoId) REFERENCES Lienzos(id)
        ON DELETE CASCADE
        ON UPDATE CASCADE,
    FOREIGN KEY (usuarioId) REFERENCES Usuarios(id)
        ON DELETE SET NULL
        ON UPDATE CASCADE
);

CREATE TABLE Chats (
    id INT PRIMARY KEY AUTO_INCREMENT,
    lienzoId INT UNIQUE NOT NULL,
    descripcion TEXT,
    fechaCreacion DATE NOT NULL DEFAULT CURDATE(),
    FOREIGN KEY (lienzoId) REFERENCES Lienzos(id)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);

CREATE TABLE Mensajes (
    id INT PRIMARY KEY AUTO_INCREMENT,
    chatId INT NOT NULL,
    usuarioId INT,
    contenido VARCHAR(255) NOT NULL  CHECK (CHAR_LENGTH(contenido)>0),
    fechaHora DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (chatId) REFERENCES Chats(id)
        ON DELETE CASCADE
        ON UPDATE CASCADE,
    FOREIGN KEY (usuarioId) REFERENCES Usuarios(id)
        ON DELETE SET NULL
        ON UPDATE CASCADE
);

CREATE TABLE Categorias (
    id INT PRIMARY KEY AUTO_INCREMENT,
    nombre VARCHAR(255) UNIQUE NOT NULL CHECK (CHAR_LENGTH(nombre) > 0)
);

CREATE TABLE LienzosCategorias (
    id INT PRIMARY KEY AUTO_INCREMENT,
    lienzoId INT NOT NULL,
    categoriaId INT NOT NULL,
    UNIQUE (lienzoId, categoriaId),
    FOREIGN KEY (lienzoId) REFERENCES Lienzos(id)
        ON DELETE CASCADE
        ON UPDATE CASCADE,
    FOREIGN KEY (categoriaId) REFERENCES Categorias(id)
        ON DELETE RESTRICT
        ON UPDATE CASCADE
);

CREATE TABLE Carpetas (
    id INT PRIMARY KEY AUTO_INCREMENT,
    usuarioId INT NOT NULL,
    carpetaPadreId INT,
	 nombre VARCHAR(255) NOT NULL,
    fechaCreacion DATE NOT NULL DEFAULT CURDATE(),
    descripcion TEXT,
    esPublico BOOLEAN NOT NULL DEFAULT FALSE,
    FOREIGN KEY (usuarioId) REFERENCES Usuarios(id)
        ON DELETE RESTRICT
        ON UPDATE CASCADE,
	FOREIGN KEY (carpetaPadreId) REFERENCES Carpetas(id)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);

CREATE TABLE LienzosCarpetas (
    id INT PRIMARY KEY AUTO_INCREMENT,
    lienzoId INT NOT NULL,
    carpetaId INT NOT NULL,
    UNIQUE (lienzoId, carpetaId),
    FOREIGN KEY (lienzoId) REFERENCES Lienzos(id)
        ON DELETE CASCADE
        ON UPDATE CASCADE,
    FOREIGN KEY (carpetaId) REFERENCES Carpetas(id)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);
