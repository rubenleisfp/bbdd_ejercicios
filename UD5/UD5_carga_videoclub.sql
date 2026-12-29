-- UD5 (5.0). Carga de datos comun. ATENCION: borra y vuelve a crear bbdd_videoclub
SET NAMES utf8mb4;
DROP DATABASE IF EXISTS bbdd_videoclub;
CREATE DATABASE bbdd_videoclub CHARACTER SET utf8mb4;
USE bbdd_videoclub;

CREATE TABLE director (
  nombre       VARCHAR(60) PRIMARY KEY,
  nacionalidad VARCHAR(30)
);
CREATE TABLE pelicula (
  id            INT PRIMARY KEY,
  titulo        VARCHAR(80) NOT NULL,
  productora    VARCHAR(50),
  nacionalidad  VARCHAR(30),
  fecha_estreno DATE,
  director      VARCHAR(60),
  CONSTRAINT fk_pelicula_director FOREIGN KEY (director) REFERENCES director(nombre)
);
CREATE TABLE ejemplar (
  id_peli INT,
  numero  INT,
  estado  VARCHAR(20) NOT NULL,
  PRIMARY KEY (id_peli, numero),
  CONSTRAINT fk_ejemplar_pelicula FOREIGN KEY (id_peli) REFERENCES pelicula(id)
);
CREATE TABLE actor (
  nombre       VARCHAR(60) PRIMARY KEY,
  nacionalidad VARCHAR(30),
  sexo         CHAR(1)
);
CREATE TABLE actua (
  actor   VARCHAR(60),
  id_peli INT,
  prota   BOOLEAN NOT NULL DEFAULT FALSE,
  PRIMARY KEY (actor, id_peli),
  CONSTRAINT fk_actua_actor FOREIGN KEY (actor) REFERENCES actor(nombre),
  CONSTRAINT fk_actua_pelicula FOREIGN KEY (id_peli) REFERENCES pelicula(id)
);
CREATE TABLE socio (
  dni       CHAR(9) PRIMARY KEY,
  nombre    VARCHAR(60) NOT NULL,
  direccion VARCHAR(100),
  telefono  VARCHAR(15),
  avalador  CHAR(9),
  CONSTRAINT fk_socio_avalador FOREIGN KEY (avalador) REFERENCES socio(dni)
);
CREATE TABLE alquila (
  dni              CHAR(9),
  id_peli          INT,
  numero           INT,
  fecha_alquiler   DATE,
  fecha_devolucion DATE,
  PRIMARY KEY (dni, id_peli, numero, fecha_alquiler),
  CONSTRAINT fk_alquila_socio FOREIGN KEY (dni) REFERENCES socio(dni),
  CONSTRAINT fk_alquila_ejemplar FOREIGN KEY (id_peli, numero) REFERENCES ejemplar(id_peli, numero)
);

INSERT INTO director VALUES
('Iria Castro','España'),('Xoán Pereira','España'),('Claire Martin','Francia'),
('John Carter','Estados Unidos'),('Lucía Ferreiro','Argentina'),('Marco Bianchi','Italia');

INSERT INTO pelicula VALUES
(1,'La marea baja','Atlántico Films','España','2015-03-20','Iria Castro'),
(2,'Noche en Lugo','Atlántico Films','España','2019-11-08','Xoán Pereira'),
(3,'El último faro','Norte Producciones','España','2021-06-18','Iria Castro'),
(4,'Le jardin secret','Lumière Sud','Francia','2012-09-05','Claire Martin'),
(5,'Red Horizon','Blue Peak','Estados Unidos','2018-07-27','John Carter'),
(6,'Iron Valley','Blue Peak','Estados Unidos','2022-02-11','John Carter'),
(7,'Cartas desde Rosario','Sur Cine','Argentina','2008-05-15','Lucía Ferreiro'),
(8,'La casa de piedra','Norte Producciones','España','2023-10-06','Xoán Pereira'),
(9,'Documental sin firma','Atlántico Films','España','2020-01-17',NULL),
(10,'El faro del norte','Norte Producciones','España','2024-04-12','Iria Castro');

INSERT INTO ejemplar VALUES
(1,1,'bueno'),(1,2,'regular'),(2,1,'bueno'),(2,2,'bueno'),(2,3,'dañado'),(3,1,'bueno'),
(4,1,'regular'),(5,1,'bueno'),(5,2,'bueno'),(6,1,'bueno'),(7,1,'dañado'),(9,1,'bueno');

INSERT INTO actor VALUES
('Ana Souto','España','M'),('Brais Lema','España','H'),('Carme Vidal','España','M'),
('Pierre Dubois','Francia','H'),('Emma Stone Ridge','Estados Unidos','M'),
('David Cole','Estados Unidos','H'),('Sofía Luna','Argentina','M'),('Hugo Rial','España','H');

INSERT INTO actua VALUES
('Ana Souto',1,TRUE),('Brais Lema',1,FALSE),('Brais Lema',2,TRUE),('Carme Vidal',2,TRUE),
('Ana Souto',3,TRUE),('Pierre Dubois',4,TRUE),('Emma Stone Ridge',5,TRUE),('David Cole',5,FALSE),
('David Cole',6,TRUE),('Sofía Luna',7,TRUE),('Carme Vidal',8,TRUE),('Ana Souto',10,FALSE);

INSERT INTO socio VALUES
('11111111A','Marta López','Rúa do Porto 3','600111222',NULL),
('22222222B','Pablo Otero','Avenida da Mariña 15','600222333','11111111A'),
('33333333C','Noa Fernández','Rúa Nova 8',NULL,'11111111A'),
('44444444D','Iván Rey','Praza Maior 1','600444555','22222222B'),
('55555555E','Laura Díaz',NULL,'600555666',NULL),
('66666666F','Diego Vázquez','Rúa do Sol 22','600666777','33333333C'),
('77777777G','Sara Méndez','Rúa do Porto 10','600777888',NULL);

INSERT INTO alquila VALUES
('11111111A',1,1,'2026-09-02','2026-09-05'),('11111111A',5,1,'2026-10-10','2026-10-12'),
('22222222B',2,1,'2026-10-15','2026-10-18'),('22222222B',5,2,'2026-11-03',NULL),
('33333333C',2,2,'2026-11-20','2026-11-22'),('33333333C',3,1,'2026-12-01',NULL),
('44444444D',1,1,'2026-12-05','2026-12-09'),('44444444D',6,1,'2026-12-12','2026-12-14'),
('11111111A',2,1,'2026-12-18',NULL),('66666666F',4,1,'2026-12-20','2026-12-23');