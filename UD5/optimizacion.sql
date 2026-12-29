-- UD5 (5.8). Datos de volumen. Borra y vuelve a crear bbdd_optimizacion.
-- No modifica bbdd_videoclub. Se puede ejecutar varias veces.
SET NAMES utf8mb4;
DROP DATABASE IF EXISTS bbdd_optimizacion;
CREATE DATABASE bbdd_optimizacion CHARACTER SET utf8mb4;
USE bbdd_optimizacion;

CREATE TABLE digito (d INT PRIMARY KEY);
INSERT INTO digito VALUES (0),(1),(2),(3),(4),(5),(6),(7),(8),(9);

CREATE TABLE historico (
  id               INT PRIMARY KEY,
  dni              CHAR(9) NOT NULL,
  id_peli          INT NOT NULL,
  fecha_alquiler   DATE NOT NULL,
  fecha_devolucion DATE NOT NULL,
  observaciones    VARCHAR(100) NOT NULL
);

-- 500 000 filas generadas combinando digitos (sin valores aleatorios)
INSERT INTO historico
SELECT n + 1,
       CONCAT(LPAD((n * 7919) % 20000, 8, '0'), 'X'),
       (n * 31) % 1000 + 1,
       DATE_ADD('2017-01-01', INTERVAL (n * 13) % 3650 DAY),
       DATE_ADD('2017-01-01', INTERVAL (n * 13) % 3650 + n % 5 + 1 DAY),
       REPEAT('x', 80)
FROM (
  SELECT a.d + b.d*10 + c.d*100 + d.d*1000 + e.d*10000 + f.d*100000 AS n
  FROM digito a, digito b, digito c, digito d, digito e, digito f
  WHERE f.d < 5
) AS numeros;

ANALYZE TABLE historico;