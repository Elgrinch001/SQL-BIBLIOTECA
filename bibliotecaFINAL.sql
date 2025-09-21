CREATE DATABASE biblioteca2

USE biblioteca2

CREATE TABLE libro (
    libro_id INT PRIMARY KEY,
    nombre VARCHAR(70) NOT NULL,
    genero VARCHAR(30) NOT NULL,
    autor VARCHAR(50) NOT NULL,
    editorial VARCHAR(30) NOT NULL,
    stock INT NOT NULL CHECK (stock >= 0)
);

ALTER TABLE libro
ADD genero_id INT NOT NULL;

ALTER TABLE libro  
ADD CONSTRAINT FK_genero  
FOREIGN KEY (genero_id) REFERENCES genero_libro(genero_id);

ALTER TABLE libro
DROP COLUMN genero;

ALTER TABLE libro
ADD CONSTRAINT nombre_autor_unicos UNIQUE (nombre, autor);

CREATE TABLE usuario (
    usuario_id INT PRIMARY KEY,
    nombre VARCHAR(30) NOT NULL,
    documento VARCHAR(30) NOT NULL UNIQUE,
    telefono VARCHAR(30),
    correo VARCHAR(40) NOT NULL 
);

ALTER TABLE usuario
ADD CONSTRAINT formato_correo CHECK (correo LIKE '%@%.%');



CREATE TABLE reserva (
    reserva_id INT PRIMARY KEY,
    tipo_reserva VARCHAR(20) NOT NULL,
    fecha_prestamo DATE NOT NULL,
    fecha_devolucion DATE NOT NULL,
    usuario_id INT NOT NULL FOREIGN KEY REFERENCES usuario(usuario_id),
    libro_id INT NOT NULL FOREIGN KEY REFERENCES libro(libro_id)
);

ALTER TABLE reserva
ADD CONSTRAINT Check_fechas CHECK (fecha_prestamo <= fecha_devolucion);

ALTER TABLE reserva
ADD CONSTRAINT chk_tipo_reserva CHECK (tipo_reserva IN ('En sala','Domicilio'));

CREATE TABLE renovacion (
    renovacion_id INT PRIMARY KEY,
    reserva_id INT NOT NULL FOREIGN KEY REFERENCES reserva(reserva_id),
    fecha_renovacion DATE NOT NULL
);



ALTER TABLE renovacion
ADD CONSTRAINT chk_fecha_renovacion CHECK (fecha_renovacion >= GETDATE());


CREATE TABLE genero_libro (
    genero_id INT PRIMARY KEY IDENTITY(1,1),
    nombre_genero VARCHAR(100) NOT NULL UNIQUE,
    descripcion VARCHAR(255),
);



INSERT INTO genero_libro (nombre_genero, Descripcion) VALUES
('Ciencia Ficci�n', 'Relatos imaginarios basados en avances cient�ficos y tecnol�gicos.'),
('Fantas�a', 'Narraciones con elementos sobrenaturales y mundos m�gicos.'),
('Misterio', 'Historias centradas en la resoluci�n de un crimen o un enigma.'),
('Novela Hist�rica', 'Ficci�n ambientada en un per�odo hist�rico real.'),
('Terror', 'Relatos que buscan provocar miedo, angustia o suspenso en el lector.'),
('Romance', 'Historias centradas en relaciones amorosas y sus conflictos.'),
('Aventura', 'Narraciones que implican viajes, riesgos y acci�n trepidante.'),
('Biograf�a', 'La historia de la vida de una persona narrada por otra.'),
('Ensayo', 'Texto en prosa que analiza, interpreta o eval�a un tema.'),
('Distop�a', 'Sociedades ficticias indeseables en s� mismas.');



INSERT INTO libro (libro_id, nombre, autor, editorial, stock, genero_id) VALUES
(101, 'Duna', 'Frank Herbert', 'Acantilado', 15, 1),
(102, 'El Se�or de los Anillos', 'J.R.R. Tolkien', 'Minotauro', 12, 2),
(103, 'Asesinato en el Orient Express', 'Agatha Christie', 'Planeta', 20, 3),
(104, 'Yo, Claudio', 'Robert Graves', 'Alianza Editorial', 8, 4),
(105, 'It (Eso)', 'Stephen King', 'DEBOLSILLO', 18, 5),
(106, 'Orgullo y Prejuicio', 'Jane Austen', 'Penguin Cl�sicos', 25, 6),
(107, 'La Isla del Tesoro', 'Robert Louis Stevenson', 'Anaya', 30, 7),
(108, 'Steve Jobs', 'Walter Isaacson', 'DEBATE', 10, 8),
(109, 'Sapiens: De animales a dioses', 'Yuval Noah Harari', 'DEBATE', 5, 9),
(110, '1984', 'George Orwell', 'DEBOLSILLO', 22, 10);


INSERT INTO usuario (usuario_id, nombre, documento, telefono, correo) VALUES
(1, 'Ana P�rez', '1035448710', '3101234567', 'ana.perez@email.com'),
(2, 'Luis Garc�a', '71789456', '3207654321', 'luis.garcia@email.com'),
(3, 'Sof�a Rodr�guez', '1039876543', '3159876543', 'sofia.r@email.com'),
(4, 'Carlos Mart�nez', '80123987', '3005551234', 'carlos.m@email.com'),
(5, 'Luc�a Hernandez', '1045678901', '3123456789', 'lucia.h@email.com'),
(6, 'Javier G�mez', '98765432', '3187654321', 'javier.g@email.com'),
(7, 'Valentina Diaz', '1001234567', '3145678901', 'valentina.d@email.com'),
(8, 'Mateo S�nchez', '79876543', '3219876543', 'mateo.s@email.com'),
(9, 'Camila Moreno', '1017890123', '3112345678', 'camila.m@email.com'),
(10, 'Daniel Jim�nez', '94567890', '3167890123', 'daniel.j@email.com');

INSERT INTO reserva (reserva_id, tipo_reserva, fecha_prestamo, fecha_devolucion, usuario_id, libro_id) VALUES
(201, 'Domicilio', '2025-09-01', '2025-09-15', 1, 101),
(202, 'En sala', '2025-09-02', '2025-09-02', 2, 103),
(203, 'Domicilio', '2025-09-03', '2025-09-17', 3, 105),
(204, 'Domicilio', '2025-09-05', '2025-09-19', 4, 110),
(205, 'Domicilio', '2025-09-05', '2025-09-20', 5, 102),
(206, 'En sala', '2025-09-08', '2025-09-08', 6, 108),
(207, 'Domicilio', '2025-09-10', '2025-09-24', 7, 106),
(208, 'Domicilio', '2025-09-11', '2025-09-25', 8, 104),
(209, 'Domicilio', '2025-09-12', '2025-09-26', 9, 107),
(210, 'En sala', '2025-09-15', '2025-09-15', 10, 109);


ALTER TABLE renovacion NOCHECK CONSTRAINT chk_fecha_renovacion;

INSERT INTO renovacion (renovacion_id, reserva_id, fecha_renovacion) VALUES
(301, 201, '2025-09-14'),
(302, 203, '2025-09-16'),
(303, 204, '2025-09-18'),
(304, 205, '2025-09-19'),
(305, 207, '2025-09-23'),
(306, 208, '2025-09-24'),
(307, 209, '2025-09-25'),
(308, 201, '2025-09-28'), 
(309, 203, '2025-09-30'),
(310, 205, '2025-10-04');

ALTER TABLE renovacion WITH NOCHECK CHECK CONSTRAINT chk_fecha_renovacion;

SELECT *
FROM reserva r
INNER JOIN usuario u ON r.usuario_id = u.usuario_id
INNER JOIN libro l ON r.libro_id = l.libro_id;

SELECT *
FROM reserva
INNER JOIN usuario
ON usuario.usuario_id = reserva.usuario_id;

SELECT l.nombre, g.nombre_genero
FROM libro l
INNER JOIN genero_libro g 
ON l.genero_id = g.genero_id;

SELECT r.reserva_id,
u.nombre AS usuario,
l.nombre AS libro,
l.autor,
r.tipo_reserva,
r.fecha_prestamo,
r.fecha_devolucion
FROM reserva r
INNER JOIN usuario u ON r.usuario_id = u.usuario_id
INNER JOIN libro l ON r.libro_id = l.libro_id;

SELECT r.reserva_id,
       u.nombre AS usuario,
       l.nombre AS libro,
       ren.fecha_renovacion
FROM renovacion ren
INNER JOIN reserva r ON ren.reserva_id = r.reserva_id
INNER JOIN usuario u ON r.usuario_id = u.usuario_id
INNER JOIN libro l ON r.libro_id = l.libro_id;