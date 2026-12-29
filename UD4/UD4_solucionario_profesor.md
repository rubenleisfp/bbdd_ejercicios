# UD4 · Solucionario de ejercicios y prácticas

**Material del profesor**

Este documento reúne las soluciones de los ejercicios y prácticas de la
UD4. Las observaciones y los criterios de corrección se conservan junto
a cada apartado.

> **Nota de uso:** los bloques identificados como A y B deben ejecutarse
> en las conexiones correspondientes cuando la práctica requiera
> concurrencia. No ejecutes esos bloques todos seguidos en una única
> sesión.

## Índice

- [4.1. Introducción y herramientas
  SQL](#41-introducción-y-herramientas-sql)
- [4.2. Inserción, actualización y
  borrado](#42-inserción-actualización-y-borrado)
- [4.3. Copia y recuperación de
  datos](#43-copia-y-recuperación-de-datos)
- [4.4. Variables y operaciones
  relacionadas](#44-variables-y-operaciones-relacionadas)
- [4.5. Transacciones y propiedades
  ACID](#45-transacciones-y-propiedades-acid)
- [4.6. Control de transacciones y puntos de
  recuperación](#46-control-de-transacciones-y-puntos-de-recuperación)
- [4.7. Bloqueos y niveles de
  aislamiento](#47-bloqueos-y-niveles-de-aislamiento)
- [4.8. Integridad referencial y
  restricciones](#48-integridad-referencial-y-restricciones)

## 4.1. Introducción y herramientas SQL

### Ejercicio 4.1.a

| Sentencia  | Grupo | Razón                                          |
|:-----------|:------|:-----------------------------------------------|
| UPDATE     | DML   | Modifica filas                                 |
| DROP TABLE | DDL   | Elimina la estructura                          |
| ROLLBACK   | TCL   | Anula una transacción                          |
| GRANT      | DCL   | Concede permisos                               |
| TRUNCATE   | DDL   | Vacía la tabla; MySQL la trata como definición |
| SELECT     | DQL   | Lee datos (se admite DML si se justifica)      |
| INSERT     | DML   | Añade filas                                    |

> **Criterio: grupo y justificación correctos. El error más probable es
> considerar TRUNCATE como DML.**

### Ejercicio 4.1.b

Rejilla: es un cambio puntual y visual. Asistente de importación: carga
masiva desde archivo. Guion SQL: es repetible y revisable. Cliente
mysql: funciona en consola.

> **Criterio: se aceptan otras opciones bien razonadas, como un UPDATE
> suelto en el primer caso.**

### Práctica 4.1.a

``` sql
INSERT INTO `bbdd_videoclub`.`actor` (`nombre`, `nacionalidad`, `sexo`)
VALUES ('Marta Etura', 'España', 'M');

UPDATE `bbdd_videoclub`.`socio`
SET `telefono` = '600999888' WHERE (`dni` = '11111111A');

DELETE FROM `bbdd_videoclub`.`actor` WHERE (`nombre` = 'Marta Etura');
Paso 4: con el modo seguro activado aparece el Error 1175 y no cambia nada. Si estaba desactivado, se modifican todas las direcciones y hay que restaurar con el guion 4.0.a.
Paso 5: la cláusula WHERE sobre la clave primaria (dni, nombre).
```

> **Criterio: las tres sentencias correctas, explicación del paso 4 y
> relación entre WHERE y clave primaria.**

## 4.2. Inserción, actualización y borrado

### Ejercicio 4.2.a

Falso. Hay que dar NULL o DEFAULT en su posición. Falso. Se anula la
sentencia completa. Falso. REPLACE borra e inserta si hay duplicado.
Falso. Borra filas; para vaciar un dato se usa UPDATE.

### Ejercicio 4.2.b

Falta el valor del id (Error 1136): añadir NULL al principio. AND crea
una expresión lógica: separar las asignaciones con coma. Sobra \*.
Además, hay que borrar antes sus filas de actua. Deben ser dos grupos de
dos valores: VALUES (‘A’,‘M’), (‘B’,‘H’). WHERE avalador IS NULL.

### Ejercicio 4.2.c

Coincide 1 fila y cambian 0. Se insertan 2, con NULL en las demás
columnas. Se borra 1: el ejemplar (1, 2). El de la película 3 está
deteriorado.

> **Criterio (ejercicios): respuesta correcta y justificación.**

### Práctica 4.2.a

``` sql
INSERT INTO director VALUES ('Icíar Bollaín', 'España');

INSERT INTO pelicula
VALUES (NULL, 'También la lluvia', 'Morena Films', 'España',
        '2011-01-05', 'Icíar Bollaín');              -- id 4

INSERT INTO pelicula (director, fecha_estreno, titulo)
VALUES ('Icíar Bollaín', '1999-05-28', 'Flores de otro mundo');  -- id 5

INSERT INTO ejemplar VALUES (4, 1, 'bueno'), (4, 2, 'bueno');

INSERT INTO actor VALUES
  ('Gael García Bernal', 'México', 'H'),
  ('Karra Elejalde', 'España', 'H');

INSERT INTO actua VALUES
  ('Gael García Bernal', 4, TRUE),
  ('Karra Elejalde', 4, DEFAULT);

INSERT INTO socio
SET dni = '33333333C', nombre = 'Carme Vidal',
    telefono = '600777888', avalador = '11111111A';

INSERT INTO socio (dni, nombre) VALUES ('44444444D', 'Duarte Rey');
```

Los id 4 y 5 suponen un guion recién cargado y ningún intento fallido.

### Práctica 4.2.b

``` sql
SET SQL_SAFE_UPDATES = 0;

UPDATE alquila SET fecha_devolucion = '2026-12-26'
WHERE dni = '22222222B' AND id_peli = 2 AND numero = 1
  AND fecha_alquiler = '2026-12-20';

UPDATE socio SET direccion = 'Rúa Real 2', avalador = '22222222B'
WHERE dni = '44444444D';

UPDATE socio SET telefono = NULL WHERE dni = '33333333C';

UPDATE ejemplar SET estado = 'revisado' WHERE id_peli = 1;   -- 2 filas

UPDATE ejemplar
SET estado = CASE estado
               WHEN 'revisado' THEN 'bueno'
               WHEN 'deteriorado' THEN 'regular'
               ELSE estado
             END;                                            -- cambian 3

UPDATE ejemplar SET numero = numero + 1
WHERE id_peli = 4 ORDER BY numero DESC;

SET SQL_SAFE_UPDATES = 1;
```

**En el apartado 6, empezar por el 1 lo convertiría en 2, que ya existe
(Error 1062). En orden descendente, el 2 pasa antes a 3.**

### Práctica 4.2.c

``` sql
INSERT INTO socio (dni, nombre, telefono)
VALUES ('11111111A', 'Ana López', '600000001') AS nuevo
ON DUPLICATE KEY UPDATE telefono = nuevo.telefono;

-- Error 1062: no entra ninguno
INSERT INTO actor VALUES
  ('Carmen Machi', 'España', 'M'),
  ('Javier Bardem', 'España', 'H'),
  ('Javier Cámara', 'España', 'H');

-- Entran 2 y hay 1 aviso
INSERT IGNORE INTO actor VALUES
  ('Carmen Machi', 'España', 'M'),
  ('Javier Bardem', 'España', 'H'),
  ('Javier Cámara', 'España', 'H');
SHOW WARNINGS;
```

REPLACE INTO actor (nombre, sexo) VALUES (‘Carmen Machi’, ‘M’);

Tras el REPLACE, la nacionalidad queda en NULL.

### Práctica 4.2.d

``` sql
DELETE FROM ejemplar WHERE id_peli = 4 AND numero = 3;

DELETE FROM pelicula WHERE id = 1;          -- Error 1451
DELETE FROM socio WHERE dni = '11111111A';  -- Error 1451

DELETE FROM socio WHERE dni = '44444444D';

DELETE FROM actor
WHERE nombre IN ('Carmen Machi', 'Javier Cámara')
ORDER BY nombre DESC LIMIT 1;               -- Javier Cámara

DELETE FROM actua WHERE id_peli = 4;
DELETE FROM ejemplar WHERE id_peli = 4;
DELETE FROM pelicula WHERE id = 4;
```

La película 1 tiene ejemplares y reparto. Ana tiene alquileres y avala a
otros socios.

> **Criterio (prácticas): sentencia en la forma pedida, resultado
> comprobado y errores explicados, sin desactivar las claves foráneas.**

## 4.3. Copia y recuperación de datos

### Ejercicio 4.3.a

INSERT … SELECT, porque el destino ya existe. CREATE TABLE … SELECT,
porque crea y rellena en un paso. CREATE TABLE … LIKE, porque copia la
estructura sin datos (sin claves foráneas).

> **Criterio: elección y justificación.**

### Práctica 4.3.a

``` sql
INSERT INTO alquila (dni, id_peli, numero, fecha_alquiler, fecha_devolucion)
VALUES ('22222222B', 3, 1, '2026-10-01', '2026-10-03');

CREATE TABLE hist_alquiler LIKE alquila;

INSERT INTO hist_alquiler
SELECT * FROM alquila
WHERE fecha_devolucion IS NOT NULL;   -- 2 filas

SELECT * FROM alquila;
SELECT * FROM hist_alquiler;

SET SQL_SAFE_UPDATES = 0;
DELETE FROM alquila WHERE fecha_devolucion IS NOT NULL;   -- 2 filas
SET SQL_SAFE_UPDATES = 1;
```

Al repetir el paso 3 se copian 0 filas, porque en alquila ya no quedan
alquileres devueltos. Si se repitiera antes de borrar, daría el Error
1062 por clave primaria duplicada.

> **Criterio: orden copiar, comprobar y borrar. En el 4.6 se verá cómo
> proteger esta operación con una transacción.**

### Práctica 4.3.b

``` sql
CREATE TABLE actua_copia LIKE actua;
INSERT INTO actua_copia SELECT * FROM actua;

DELETE FROM actua WHERE id_peli = 1;      -- 2 filas

INSERT INTO actua
SELECT * FROM actua_copia WHERE id_peli = 1;

CREATE TABLE pelicula_es AS
SELECT id, titulo, director
FROM pelicula
WHERE nacionalidad = 'España';            -- 2 filas
```

A pelicula_es le faltan la clave primaria, el AUTO_INCREMENT, la clave
foránea hacia director y las columnas no seleccionadas.

> **Criterio: recuperar solo las filas borradas, sin duplicados, y
> reconocer las restricciones perdidas.**

## 4.4. Variables y operaciones relacionadas

### Ejercicio 4.4.a

Base de datos → director → película → guardar id → ejemplares → actor →
reparto.

El director va antes que la película, la película antes que ejemplares y
reparto, y el actor antes que el reparto. El id se guarda justo tras
insertar la película.

> **Criterio: se acepta cualquier orden que respete esas dependencias.**

### Ejercicio 4.4.b

Nadie: no hay filas y conserva el valor. Ana López. Error 1172, porque
hay dos socios. No se debe confiar en el valor de @n tras el error.

### Práctica 4.4.a

``` sql
SET NAMES utf8mb4;
USE bbdd_videoclub;

INSERT INTO director VALUES ('Fernando León de Aranoa', 'España');

INSERT INTO pelicula (titulo, productora, nacionalidad, fecha_estreno, director)
VALUES ('Los lunes al sol', 'Elías Querejeta PC', 'España',
        '2002-09-27', 'Fernando León de Aranoa');
SET @id = LAST_INSERT_ID();

INSERT INTO ejemplar VALUES (@id, 1, 'bueno'), (@id, 2, 'bueno');

INSERT INTO actor VALUES ('Nieve de Medina', 'España', 'M');

INSERT INTO actua VALUES
  ('Javier Bardem', @id, TRUE),
  ('Luis Tosar', @id, TRUE),
  ('Nieve de Medina', @id, FALSE);

SELECT * FROM pelicula WHERE id = @id;
SELECT * FROM ejemplar WHERE id_peli = @id;
SELECT * FROM actua WHERE id_peli = @id;
```

> **Criterio: uso de la variable sin id escrito a mano, orden correcto y
> comprobaciones.**

### Práctica 4.4.b

``` sql
USE bbdd_videoclub;
CREATE TABLE IF NOT EXISTS hist_alquiler LIKE alquila;

INSERT IGNORE INTO hist_alquiler
SELECT * FROM alquila WHERE fecha_devolucion IS NOT NULL;

SET SQL_SAFE_UPDATES = 0;
DELETE FROM alquila WHERE fecha_devolucion IS NOT NULL;
SET SQL_SAFE_UPDATES = 1;
```

**Primera ejecución: 1 fila archivada y 1 borrada. Segunda: 0 y 0, con
un aviso de que la tabla ya existe.**

> **Criterio: copiar antes de borrar y poder repetirlo.**

### Práctica 4.4.c

``` sql
USE bbdd_videoclub;
SET @titulo = 'Mar adentro';

SET @id = NULL;
SELECT id INTO @id FROM pelicula WHERE titulo = @titulo;

SELECT COALESCE(MAX(numero), 0) + 1 INTO @num
FROM ejemplar WHERE id_peli = @id;

INSERT INTO ejemplar VALUES (@id, @num, 'bueno');
```

Para Mar adentro se crea el ejemplar 3. Con Titanic, @id queda en NULL y
el INSERT falla (Error 1048), porque id_peli forma parte de la clave
primaria.

> **Criterio: cálculo correcto y explicación del fallo. Sin SET @id =
> NULL, se insertaría un ejemplar en la película anterior.**

## 4.5. Transacciones y propiedades ACID

### Ejercicio 4.5.a

Durabilidad. Atomicidad. Aislamiento. Consistencia.

> **Criterio: propiedad y justificación.**

### Ejercicio 4.5.b

Bloque 1: solo A. B estaba pendiente. Bloque 2: solo C. El CREATE TABLE
la confirma y termina la transacción; como autocommit sigue a 1, D
también se confirma sola. Quedan por tanto C y D. Bloque 3: solo E. F
estaba pendiente.

> **Criterio: en el bloque 2 la respuesta correcta es C y D. Es el caso
> que más se presta a error.**

### Práctica 4.5.a

``` sql
-- A
START TRANSACTION;
INSERT INTO socio (dni, nombre) VALUES ('66666666F', 'Xoán Pazos');
SELECT * FROM socio WHERE dni = '66666666F';   -- 1 fila

-- B
SELECT * FROM socio WHERE dni = '66666666F';   -- 0 filas

-- A
COMMIT;

-- B
SELECT * FROM socio WHERE dni = '66666666F';   -- 1 fila
```

> **Criterio: evidencias y explicación del aislamiento. Si B no ve la
> fila tras el COMMIT, probablemente tenga una transacción abierta: debe
> cerrarla con COMMIT.**

### Práctica 4.5.b

``` sql
-- A
START TRANSACTION;
INSERT INTO actor (nombre) VALUES ('Prueba');
CREATE TABLE prueba (n INT);      -- confirma la inserción

-- B
SELECT * FROM actor WHERE nombre = 'Prueba';   -- 1 fila

-- A
DROP TABLE prueba;
DELETE FROM actor WHERE nombre = 'Prueba';
```

## 4.6. Control de transacciones y puntos de recuperación

### Ejercicio 4.6.a

Se guardan A y D. ROLLBACK TO SAVEPOINT p2 da el Error 1305, porque p2
desapareció al volver a p1. El COMMIT posterior se ejecuta si el entorno
continúa tras el error; en Workbench, si el guion se detiene, hay que
lanzarlo a mano.

### Ejercicio 4.6.b

Falso. Ya es permanente. Verdadero. Sigue abierta. Falso. Queda un
hueco.

> **Criterio (ejercicios): respuesta y justificación.**

### Práctica 4.6.a

``` sql
START TRANSACTION;
SET SQL_SAFE_UPDATES = 0;
DELETE FROM alquila;
DELETE FROM actua;
SELECT COUNT(*) FROM alquila;   -- 0
SELECT COUNT(*) FROM actua;     -- 0
ROLLBACK;
SELECT COUNT(*) FROM alquila;   -- 2
SELECT COUNT(*) FROM actua;     -- 4
SET SQL_SAFE_UPDATES = 1;
```

> **Criterio: recuentos antes y después, sin recargar el guion.**

### Práctica 4.6.b

``` sql
START TRANSACTION;

INSERT IGNORE INTO director VALUES ('Icíar Bollaín', 'España');
INSERT INTO pelicula (titulo, productora, nacionalidad, fecha_estreno, director)
VALUES ('Te doy mis ojos', 'La Iguana', 'España', '2003-10-10', 'Icíar Bollaín');
SET @id = LAST_INSERT_ID();
SAVEPOINT pelicula_ok;

INSERT INTO ejemplar VALUES (@id, 1, 'bueno'), (@id, 2, 'bueno');
SAVEPOINT ejemplares_ok;

INSERT INTO actua VALUES ('Javier Bardem', @id, TRUE);
ROLLBACK TO SAVEPOINT ejemplares_ok;

INSERT INTO actor VALUES ('Laia Marull', 'España', 'M');
INSERT INTO actua VALUES ('Laia Marull', @id, TRUE), ('Luis Tosar', @id, TRUE);

COMMIT;

SELECT * FROM ejemplar WHERE id_peli = @id;  -- 2 filas
SELECT * FROM actua WHERE id_peli = @id;     -- Laia Marull y Luis Tosar
```

> **Criterio: marcas en su sitio, Bardem fuera del reparto y transacción
> confirmada.**

### Práctica 4.6.c

``` sql
START TRANSACTION;
INSERT INTO pelicula (titulo) VALUES ('Prueba');
SELECT LAST_INSERT_ID();    -- 4
ROLLBACK;

INSERT INTO pelicula (titulo) VALUES ('Prueba 2');
SET @id = LAST_INSERT_ID(); -- 5
DELETE FROM pelicula WHERE id = @id;
```

## 4.7. Bloqueos y niveles de aislamiento

### Ejercicio 4.7.a

No. 2. No. 3. Sí. 4. Sí. 5. No.

> **Criterio: justificar con la compatibilidad S y X y con que el
> bloqueo es por fila.**

### Ejercicio 4.7.b

SKIP LOCKED. 2. NOWAIT. 3. Esperar.

### Práctica 4.7.a

``` sql
-- A
START TRANSACTION;
SELECT * FROM ejemplar WHERE id_peli = 1 AND numero = 1 FOR UPDATE;

-- B
SELECT * FROM ejemplar WHERE id_peli = 1 AND numero = 1;   -- responde
START TRANSACTION;
SELECT * FROM ejemplar WHERE id_peli = 1 AND numero = 1
FOR UPDATE;                        -- Error 1205 a los 20 s
SELECT * FROM ejemplar WHERE id_peli = 1 AND numero = 1
FOR UPDATE NOWAIT;                 -- Error 3572
SELECT * FROM ejemplar WHERE id_peli = 1
ORDER BY numero LIMIT 1
FOR UPDATE SKIP LOCKED;            -- ejemplar 2
ROLLBACK;

-- A
ROLLBACK;
```

### Práctica 4.7.b

A queda esperando en el paso 4. En el paso 5 se detecta el ciclo y una
de las dos, normalmente B, recibe el Error 1213; la otra continúa. Se
evita actualizando siempre los socios en el mismo orden (por DNI).

> **Criterio: distinguir el interbloqueo (1213) de la espera agotada
> (1205).**

### Práctica 4.7.c

Base de datos: `videoclub`

Socio utilizado: Ana (`11111111A`).

## PRUEBA 1: REPEATABLE READ

### Conexión A

``` sql
-- A1. Configurar el aislamiento e iniciar transacción
SET SESSION TRANSACTION ISOLATION LEVEL REPEATABLE READ;
START TRANSACTION;

-- A2. Primera consulta del teléfono
SELECT telefono
FROM socio
WHERE dni = '11111111A';

-- OBSERVACIÓN:
-- Anotar el teléfono obtenido. 600111222
-- Dejar la transacción abierta.
```

### Conexión B

``` sql
-- B1. Modificar el teléfono
UPDATE socio
SET telefono = '600222222'
WHERE dni = '11111111A';

-- B2. Confirmar el cambio
COMMIT;
```

### Conexión A

``` sql
-- A3. Repetir exactamente la misma consulta
SELECT telefono
FROM socio
WHERE dni = '11111111A';

-- OBSERVACIÓN:
-- ¿Se muestra el teléfono antiguo o el nuevo?
-- ¿Por qué?

-- A4. Finalizar la transacción
COMMIT;
```

## PRUEBA 2: READ COMMITTED

### Conexión A

``` sql
-- A1. Configurar el aislamiento e iniciar transacción
SET SESSION TRANSACTION ISOLATION LEVEL READ COMMITTED;
START TRANSACTION;

-- A2. Primera consulta del teléfono
SELECT telefono
FROM socio
WHERE dni = '11111111A';

-- OBSERVACIÓN:
-- Anotar el teléfono obtenido. 600222222
-- Dejar la transacción abierta.
```

### Conexión B

``` sql
-- B1. Modificar el teléfono
UPDATE socio
SET telefono = '600333333'
WHERE dni = '11111111A';

-- B2. Confirmar el cambio
COMMIT;
```

### Conexión A

``` sql
-- A3. Repetir exactamente la misma consulta
SELECT telefono
FROM socio
WHERE dni = '11111111A';

-- OBSERVACIÓN:
-- ¿Se muestra el teléfono antiguo o el nuevo?
-- ¿Por qué?

-- A4. Finalizar la transacción
COMMIT;
```

## CONCLUSIONES

Explicar las diferencias observadas entre REPEATABLE READ y READ
COMMITTED.

Definir qué es una lectura no repetible y explicar qué nivel de
aislamiento evita este fenómeno.

## 4.8. Integridad referencial y restricciones

### Ejercicio 4.8.a

1062: clave primaria duplicada. 1452: no existe la película 99. 1451:
tiene una película asociada. 1048: nombre es obligatorio.

### Ejercicio 4.8.b

CASCADE: el reparto no tiene sentido sin la película. RESTRICT: hay que
conservar el historial. SET NULL: el avalado se conserva. También se
admite RESTRICT si el negocio exige avalista.

### Práctica 4.8.a

``` sql
ALTER TABLE ejemplar ADD CONSTRAINT chk_estado
  CHECK (estado IN ('bueno', 'regular', 'deteriorado'));
ALTER TABLE alquila ADD CONSTRAINT chk_fechas
  CHECK (fecha_devolucion >= fecha_alquiler);

UPDATE ejemplar SET estado = 'roto'
WHERE id_peli = 1 AND numero = 1;                   -- 3819
UPDATE alquila SET fecha_devolucion = '2000-01-01'
WHERE dni = '22222222B' AND id_peli = 2 AND numero = 1
  AND fecha_alquiler = '2026-12-20';                -- 3819

ALTER TABLE ejemplar
  DROP FOREIGN KEY ejemplar_ibfk_1,
  ADD CONSTRAINT fk_ejemplar_pelicula FOREIGN KEY (id_peli)
    REFERENCES pelicula(id) ON DELETE CASCADE;
ALTER TABLE actua
  DROP FOREIGN KEY actua_ibfk_2,
  ADD CONSTRAINT fk_actua_pelicula FOREIGN KEY (id_peli)
    REFERENCES pelicula(id) ON DELETE CASCADE;

DELETE FROM pelicula WHERE id = 3;   -- arrastra 1 ejemplar y 1 fila de reparto
DELETE FROM pelicula WHERE id = 1;   -- 1451

ALTER TABLE socio
  DROP FOREIGN KEY socio_ibfk_1,
  ADD CONSTRAINT fk_socio_avalador FOREIGN KEY (avalador)
    REFERENCES socio(dni) ON DELETE SET NULL;

INSERT INTO socio (dni, nombre) VALUES ('88888888H', 'Avalista');
INSERT INTO socio (dni, nombre, avalador)
VALUES ('99999999J', 'Avalado', '88888888H');
DELETE FROM socio WHERE dni = '88888888H';
SELECT * FROM socio WHERE dni = '99999999J';        -- avalador NULL
```

La película 1 falla porque alquila referencia su ejemplar 1 sin cascada,
y se anula todo el borrado.

### Práctica 4.8.b

alquilar.sql sigue el modelo de 4.8.3:

``` sql
SET @dni = '11111111A', @peli = 1, @num = 2;
START TRANSACTION;
SELECT * FROM ejemplar WHERE id_peli = @peli AND numero = @num FOR UPDATE;
INSERT INTO alquila (dni, id_peli, numero, fecha_alquiler)
SELECT @dni, @peli, @num, CURDATE() FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM alquila
  WHERE id_peli = @peli AND numero = @num AND fecha_devolucion IS NULL);
SELECT ROW_COUNT();
COMMIT;
```

devolver.sql:

``` sql
SET @peli = 2, @num = 1, @estado = 'regular';
START TRANSACTION;
SELECT * FROM ejemplar WHERE id_peli = @peli AND numero = @num FOR UPDATE;
UPDATE alquila SET fecha_devolucion = CURDATE()
WHERE id_peli = @peli AND numero = @num AND fecha_devolucion IS NULL;
SET @filas = ROW_COUNT();
UPDATE ejemplar SET estado = @estado
WHERE id_peli = @peli AND numero = @num AND @filas = 1;
COMMIT;
```

**Resultados esperados: 1 fila; 0 filas; error 1452; alquiler cerrado y
estado actualizado; la segunda conexión espera y obtiene 0 filas.**

**Limitaciones aceptables: la regla se puede saltar con un INSERT
directo, y un guion no decide por sí solo entre COMMIT y ROLLBACK si
algo falla.**
