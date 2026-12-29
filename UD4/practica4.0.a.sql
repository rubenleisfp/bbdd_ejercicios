DROP DATABASE IF EXISTS bbdd_videoclub;
CREATE DATABASE bbdd_videoclub;
USE bbdd_videoclub;

CREATE TABLE director (
  nombre VARCHAR(60) PRIMARY KEY,
  nacionalidad VARCHAR(30)
);

CREATE TABLE pelicula (
  id INT AUTO_INCREMENT PRIMARY KEY,
  titulo VARCHAR(100) NOT NULL,
  productora VARCHAR(60),
  nacionalidad VARCHAR(30),
  fecha_estreno DATE,
  director VARCHAR(60),
  FOREIGN KEY (director) REFERENCES director(nombre)
);

CREATE TABLE ejemplar (
  id_peli INT,
  numero INT,
  estado VARCHAR(20) NOT NULL,
  PRIMARY KEY (id_peli, numero),
  FOREIGN KEY (id_peli) REFERENCES pelicula(id)
);

CREATE TABLE actor (
  nombre VARCHAR(60) PRIMARY KEY,
  nacionalidad VARCHAR(30),
  sexo CHAR(1)
);

CREATE TABLE actua (
  actor VARCHAR(60),
  id_peli INT,
  prota BOOLEAN NOT NULL DEFAULT FALSE,
  PRIMARY KEY (actor, id_peli),
  FOREIGN KEY (actor) REFERENCES actor(nombre),
  FOREIGN KEY (id_peli) REFERENCES pelicula(id)
);

CREATE TABLE socio (
  dni CHAR(9) PRIMARY KEY,
  nombre VARCHAR(60) NOT NULL,
  direccion VARCHAR(100),
  telefono CHAR(9),
  avalador CHAR(9),
  FOREIGN KEY (avalador) REFERENCES socio(dni)
);

CREATE TABLE alquila (
  dni CHAR(9),
  id_peli INT,
  numero INT,
  fecha_alquiler DATE,
  fecha_devolucion DATE,
  PRIMARY KEY (dni, id_peli, numero, fecha_alquiler),
  FOREIGN KEY (dni) REFERENCES socio(dni),
  FOREIGN KEY (id_peli, numero) REFERENCES ejemplar(id_peli, numero)
);

INSERT INTO director VALUES
  ('Alejandro Amenábar', 'España'),
  ('Daniel Monzón', 'España'),
  ('Jean-Pierre Jeunet', 'Francia');

INSERT INTO pelicula VALUES
  (1, 'Mar adentro', 'Sogecine', 'España', '2004-09-03', 'Alejandro Amenábar'),
  (2, 'Celda 211', 'Vaca Films', 'España', '2009-11-06', 'Daniel Monzón'),
  (3, 'Amélie', 'UGC', 'Francia', '2001-04-25', 'Jean-Pierre Jeunet');

INSERT INTO ejemplar VALUES
  (1, 1, 'bueno'), (1, 2, 'regular'), (2, 1, 'bueno'), (3, 1, 'deteriorado');

INSERT INTO actor VALUES
  ('Javier Bardem', 'España', 'H'),
  ('Belén Rueda', 'España', 'M'),
  ('Luis Tosar', 'España', 'H'),
  ('Audrey Tautou', 'Francia', 'M');

INSERT INTO actua VALUES
  ('Javier Bardem', 1, TRUE), ('Belén Rueda', 1, TRUE),
  ('Luis Tosar', 2, TRUE), ('Audrey Tautou', 3, TRUE);

INSERT INTO socio VALUES
  ('11111111A', 'Ana López', 'Rúa do Porto 3', '600111222', NULL),
  ('22222222B', 'Brais Otero', 'Avda. da Mariña 10', '600333444', '11111111A');

INSERT INTO alquila VALUES
  ('11111111A', 1, 1, '2026-11-02', '2026-11-04'),
  ('22222222B', 2, 1, '2026-12-20', NULL);