# UD5 · Solucionario de ejercicios y prácticas

**Material del profesor**

Este documento reúne las soluciones de los ejercicios y prácticas de la UD5. Incluye explicaciones, resultados esperados y criterios de corrección.

> **Nota de uso:** las consultas se han preparado para el esquema de videoclub utilizado en la unidad. Los resultados indicados corresponden a los datos de prueba de la práctica.

## Índice

- [5.0. Introducción y valores NULL](#50-introduccin-y-valores-null)
- [5.1. Consultas y herramientas SQL](#51-consultas-y-herramientas-sql)
- [5.2. Filtrado y expresiones](#52-filtrado-y-expresiones)
- [5.3. Combinación de tablas: INNER JOIN](#53-combinacin-de-tablas-inner-join)
- [5.4. Combinación de tablas: OUTER JOIN](#54-combinacin-de-tablas-outer-join)
- [5.5. Agrupaciones y funciones de agregación](#55-agrupaciones-y-funciones-de-agregacin)
- [5.6. Subconsultas](#56-subconsultas)
- [5.7. Operaciones de conjuntos](#57-operaciones-de-conjuntos)
- [5.8. Índices](#58-ndices)

### Práctica 5.0.a

Filas: 6, 10, 12, 8, 12, 7 y 10, en el orden de la tabla del 5.0.
pelicula.director en Documental sin firma: director desconocido o no registrado.
socio.avalador, telefono o direccion: sin avalador o dato no facilitado.
alquila.fecha_devolucion: ejemplar todavía sin devolver.

> **Criterio: se exige entender que NULL es ausencia de valor, no cero ni texto vacío.**

### Ejercicio 5.1.a

Falso. Solo ordena el resultado devuelto.
Verdadero. Ejecuta el mismo servidor; cambia la presentación. Sin ORDER BY, además, el orden de las filas no está garantizado.
Falso. Las mayúsculas son una convención de legibilidad.
Verdadero. Por ejemplo, SELECT CURDATE(); o SELECT 2+3;.

> **Criterio: sin justificación, el apartado no puntúa.**

### Ejercicio 5.1.b

WHERE se evalúa antes que SELECT, así que el alias aún no existe (error 1054).

```sql
SELECT titulo AS pelicula
FROM pelicula
WHERE titulo = 'Iron Valley';
Práctica 5.1.a
SHOW TABLES devuelve las siete tablas y la consulta, 10 filas.
Ventajas de Workbench: autocompletado, rejilla de resultados, edición de guiones.
Ventajas de la consola: ligera, disponible sin entorno gráfico, fácil de usar en remoto.
En la consola de Windows las tildes pueden verse mal según su codificación; no se penaliza.
Criterio: entrega el guion con las sentencias y razona las ventajas.
Práctica 5.1.b
N.º	Resultado	Causa	Corrección
1	Error 1146	La tabla peliculas no existe	FROM pelicula
2	Error 1064	Coma sobrante antes de FROM	SELECT titulo FROM pelicula;
3	Error 1054	Sin comillas, España se toma como columna	= 'España'
4	Error 1064	WHERE escrito después de ORDER BY	WHERE antes de ORDER BY
5	Sin error	Falta la coma y productora actúa como alias	SELECT titulo, productora
```

### Ejercicio 5.2.a

Falso. La comparación da desconocido; se usa IS NULL.
Verdadero. Incluye los extremos.
Falso. La segunda letra de «Ana» es «n».
Falso. Solo afecta al resultado.

### Ejercicio 5.2.b

Devuelve todas las españolas (6, sin importar la fecha) y las francesas posteriores a 2020 (ninguna).

```sql
WHERE (nacionalidad = 'España' OR nacionalidad = 'Francia')
  AND fecha_estreno > '2020-01-01';
```

WHERE nacionalidad IN ('España', 'Francia')
  AND fecha_estreno > '2020-01-01';

El resultado correcto son 4: El último faro, La casa de piedra, Documental sin firma y El faro del norte.

### Práctica 5.2.a

```sql
SELECT nombre, telefono FROM socio;                                  -- 1
SELECT titulo AS pelicula, fecha_estreno AS estreno FROM pelicula;   -- 2
SELECT DISTINCT productora FROM pelicula ORDER BY productora;        -- 3
SELECT dni, id_peli,
       DATEDIFF(fecha_devolucion, fecha_alquiler) AS dias
FROM alquila;                                                        -- 4
7 filas. 2) 10 filas. 3) Atlántico Films, Blue Peak, Lumière Sud, Norte Producciones y Sur Cine. 4) 10 filas, 3 con NULL: sin fecha de devolución no se puede calcular.
Práctica 5.2.b
sql
SELECT titulo FROM pelicula WHERE nacionalidad <> 'España';          -- 1
SELECT titulo, fecha_estreno FROM pelicula
WHERE fecha_estreno BETWEEN '2018-01-01' AND '2021-12-31';           -- 2
SELECT titulo, nacionalidad FROM pelicula
WHERE nacionalidad IN ('Francia', 'Argentina');                      -- 3
SELECT id_peli, numero, estado FROM ejemplar WHERE estado <> 'bueno';-- 4
SELECT titulo FROM pelicula
WHERE (productora = 'Atlántico Films' OR productora = 'Norte Producciones')
  AND fecha_estreno >= '2020-01-01';                                 -- 5
N.º	Filas	Resultado
1	4	Le jardin secret, Red Horizon, Iron Valley, Cartas desde Rosario
2	4	Noche en Lugo, El último faro, Red Horizon, Documental sin firma
3	2	Le jardin secret, Cartas desde Rosario
4	4	Ejemplares (película-número) 1-2, 2-3, 4-1 y 7-1
5	4	El último faro, La casa de piedra, Documental sin firma, El faro del norte
Práctica 5.2.c
sql
SELECT titulo FROM pelicula WHERE titulo LIKE '%faro%';              -- 1
SELECT nombre, direccion FROM socio WHERE direccion LIKE 'Rúa%';     -- 2
SELECT nombre FROM actor WHERE nombre LIKE '_a%';                    -- 3
SELECT nombre FROM socio WHERE avalador IS NULL;                     -- 4
SELECT dni, id_peli, numero, fecha_alquiler FROM alquila
WHERE fecha_devolucion IS NULL;                                      -- 5
SELECT nombre, COALESCE(telefono, 'sin teléfono') AS telefono
FROM socio WHERE telefono IS NULL OR direccion IS NULL;              -- 6
El último faro y El faro del norte. 2) Marta López, Noa Fernández, Diego Vázquez y Sara Méndez. 3) Carme Vidal y David Cole. 4) Marta López, Laura Díaz y Sara Méndez. 5) 3 filas. 6) Noa Fernández (sin teléfono) y Laura Díaz (sin dirección).
Práctica 5.2.d
sql
SELECT titulo, YEAR(fecha_estreno) AS anio
FROM pelicula ORDER BY fecha_estreno DESC LIMIT 4;                   -- 1
```

SELECT CONCAT(UPPER(nombre), ' (', nacionalidad, ')') AS ficha
FROM actor WHERE sexo = 'M' ORDER BY nombre;                         -- 2

SELECT dni, fecha_alquiler,
       DATEDIFF('2026-12-29', fecha_alquiler) AS dias_fuera
FROM alquila WHERE fecha_devolucion IS NULL
ORDER BY fecha_alquiler;                                             -- 3

SELECT titulo, fecha_estreno FROM pelicula
ORDER BY fecha_estreno LIMIT 3 OFFSET 3;                             -- 4
El faro del norte (2024), La casa de piedra (2023), Iron Valley (2022) y El último faro (2021).
Ana Souto, Carme Vidal, Emma Stone Ridge y Sofía Luna, con el formato pedido.
22222222B (56 días), 33333333C (28) y 11111111A (11).
Red Horizon, Noche en Lugo y Documental sin firma.

> **Criterios de corrección (todas las prácticas): la consulta debe devolver las filas y columnas pedidas y seguir siendo válida si cambian los datos. No se acepta, por ejemplo, filtrar por identificadores concretos para «acertar» el resultado. Son válidas las soluciones equivalentes.**

## Clave del profesor

### Ejercicio 5.3.a

Falso. Son 7 × 6 = 42.
Falso. Muestra 9, porque una no tiene director.
Falso. No están relacionadas directamente; se pasa por alquila.
Falso. Basta con dos alias.

### Ejercicio 5.3.b

Falta comparar el número de ejemplar, así que cada alquiler se une con todas las copias de la película.

```sql
JOIN ejemplar e ON e.id_peli = al.id_peli AND e.numero = al.numero;
```

Sin ON, MySQL hace el producto cartesiano: 10 × 12 = 120 filas.

### Práctica 5.3.a

```sql
SELECT p.titulo, d.nombre, d.nacionalidad
FROM pelicula p JOIN director d ON p.director = d.nombre;            -- 1
```

SELECT p.titulo, e.numero, e.estado
FROM pelicula p JOIN ejemplar e ON e.id_peli = p.id
ORDER BY p.titulo, e.numero;                                         -- 2

SELECT p.titulo, a.actor
FROM actua a JOIN pelicula p ON p.id = a.id_peli
WHERE a.prota = TRUE;                                                -- 3

Filas: 9, 12 y 9 (Noche en Lugo tiene dos protagonistas y El faro del norte, ninguno). No hace falta unir con actor, porque actua ya contiene el nombre.

### Práctica 5.3.b

```sql
SELECT s.nombre, p.titulo, al.fecha_alquiler
FROM alquila al
JOIN socio s    ON s.dni = al.dni
JOIN pelicula p ON p.id  = al.id_peli
ORDER BY al.fecha_alquiler;                                          -- 1
```

SELECT s.nombre, s.telefono, p.titulo, al.numero
FROM alquila al
JOIN socio s    ON s.dni = al.dni
JOIN pelicula p ON p.id  = al.id_peli
WHERE al.fecha_devolucion IS NULL;                                   -- 2

SELECT al.dni, al.id_peli, al.numero, e.estado
FROM alquila al
JOIN ejemplar e ON e.id_peli = al.id_peli
               AND e.numero  = al.numero;                            -- 3
10 filas. 2) Marta López (Noche en Lugo, 1), Pablo Otero (Red Horizon, 2) y Noa Fernández (El último faro, 1, sin teléfono). 3) 10 filas; solo la de 66666666F está en estado regular y el resto, bueno.

### Práctica 5.3.c

```sql
SELECT DISTINCT a.actor
FROM actua a JOIN pelicula p ON p.id = a.id_peli
WHERE p.director = 'Iria Castro';                                    -- 1
```

SELECT DISTINCT s.nombre
FROM socio s
JOIN alquila al ON al.dni = s.dni
JOIN actua a    ON a.id_peli = al.id_peli
WHERE a.actor = 'Ana Souto';                                         -- 2

SELECT DISTINCT a.actor
FROM socio s
JOIN alquila al ON al.dni = s.dni
JOIN actua a    ON a.id_peli = al.id_peli
WHERE s.nombre = 'Marta López';                                      -- 3
Ana Souto y Brais Lema.
Marta López, Noa Fernández e Iván Rey.
Ana Souto, Brais Lema, Carme Vidal, Emma Stone Ridge y David Cole.

### Práctica 5.3.d

```sql
SELECT s.nombre AS socio, av.nombre AS avalador
FROM socio s JOIN socio av ON s.avalador = av.dni;                   -- 1
```

SELECT p1.director, p1.titulo, p2.titulo
FROM pelicula p1
JOIN pelicula p2 ON p1.director = p2.director AND p1.id < p2.id;     -- 2

SELECT a1.actor, a2.actor, p.titulo
FROM actua a1
JOIN actua a2   ON a1.id_peli = a2.id_peli AND a1.actor < a2.actor
JOIN pelicula p ON p.id = a1.id_peli;                                -- 3

SELECT s.nombre, av.nombre AS avalador, av2.nombre AS segundo
FROM socio s
JOIN socio av  ON s.avalador  = av.dni
JOIN socio av2 ON av.avalador = av2.dni;                             -- 4
4 filas: Pablo y Noa (avalados por Marta), Iván (por Pablo) y Diego (por Noa).
5 parejas: tres de Iria Castro, una de John Carter y una de Xoán Pereira.
Ana y Brais (La marea baja), Brais y Carme (Noche en Lugo), David y Emma (Red Horizon).
Iván Rey → Pablo Otero → Marta López y Diego Vázquez → Noa Fernández → Marta López.

> 💡 La condición < evita emparejar una fila consigo misma y repetir la pareja al revés.

> **Criterios de corrección: uniones completas y por las claves correctas, sin tablas innecesarias que alteren el resultado. No se acepta sustituir un nombre pedido por su identificador.**

### Ejercicio 5.4.a

INNER: todo alquiler tiene socio.
LEFT desde actor: hay que conservarlos todos.
LEFT desde ejemplar más IS NULL: se busca lo que no tiene pareja.
INNER: solo interesan las que tienen director.

### Ejercicio 5.4.b

El WHERE actúa después de componer. Un socio con todos sus alquileres devueltos solo genera filas con fecha de devolución, que se eliminan, así que desaparece. Además, se confunde «sin alquileres» (NULL por falta de pareja) con «sin devolver».

```sql
SELECT s.nombre, al.fecha_alquiler
FROM socio s
LEFT JOIN alquila al
       ON al.dni = s.dni
      AND al.fecha_devolucion IS NULL;
Práctica 5.4.a
sql
SELECT p.titulo, d.nombre
FROM pelicula p LEFT JOIN director d ON d.nombre = p.director;       -- 1
```

SELECT d.nombre, p.titulo
FROM director d LEFT JOIN pelicula p ON p.director = d.nombre
ORDER BY d.nombre;                                                   -- 2

SELECT s.nombre, av.nombre AS avalador
FROM socio s LEFT JOIN socio av ON av.dni = s.avalador;              -- 3

SELECT d.nombre, p.titulo
FROM pelicula p RIGHT JOIN director d ON p.director = d.nombre
ORDER BY d.nombre;                                                   -- 4

Filas: 10 (Documental sin firma con NULL), 10 (Marco Bianchi con NULL), 7 (3 sin avalador) y 10.

### Práctica 5.4.b

```sql
SELECT p.titulo FROM pelicula p
LEFT JOIN ejemplar e ON e.id_peli = p.id
WHERE e.id_peli IS NULL;                                             -- 1
```

SELECT d.nombre FROM director d
LEFT JOIN pelicula p ON p.director = d.nombre
WHERE p.id IS NULL;                                                  -- 2

SELECT a.nombre FROM actor a
LEFT JOIN actua ac ON ac.actor = a.nombre
WHERE ac.actor IS NULL;                                              -- 3

SELECT s.nombre FROM socio s
LEFT JOIN alquila al ON al.dni = s.dni
WHERE al.dni IS NULL;                                                -- 4

SELECT p.titulo, e.numero
FROM ejemplar e
JOIN pelicula p ON p.id = e.id_peli
LEFT JOIN alquila al ON al.id_peli = e.id_peli AND al.numero = e.numero
WHERE al.dni IS NULL;                                                -- 5
La casa de piedra y El faro del norte.
Marco Bianchi.
Hugo Rial.
Laura Díaz y Sara Méndez.
La marea baja (2), Noche en Lugo (3), Cartas desde Rosario (1) y Documental sin firma (1).

### Práctica 5.4.c

```sql
SELECT p.titulo, e.numero, al.dni
FROM pelicula p
LEFT JOIN ejemplar e ON e.id_peli = p.id
LEFT JOIN alquila al ON al.id_peli = e.id_peli
                    AND al.numero  = e.numero
                    AND al.fecha_devolucion IS NULL
ORDER BY p.id, e.numero;                                             -- 1
```

SELECT p.titulo
FROM pelicula p
LEFT JOIN ejemplar e ON e.id_peli = p.id
                    AND e.estado = 'bueno'
WHERE e.id_peli IS NULL;                                             -- 2
14 filas: 12 ejemplares y 2 películas sin copias.
Le jardin secret, Cartas desde Rosario, La casa de piedra y El faro del norte.
Hay 3 copias prestadas. No se pueden alquilar por falta de copias La casa de piedra y El faro del norte. El último faro tiene su única copia prestada, así que tampoco está disponible ahora: se valora que el alumnado lo detecte y distinga ambos casos.

> **Criterios de corrección: debe conservarse la tabla correcta y las condiciones sobre la tabla opcional deben ir en ON. No puntúa una consulta que obtenga las filas esperadas escribiendo a mano los nombres o identificadores.**

### Ejercicio 5.5.a

WHERE: es una condición sobre cada fila.
HAVING: depende del recuento del grupo.
WHERE: filtra filas antes de agrupar.
HAVING: depende de una agregación.

### Ejercicio 5.5.b

10, 9 y 5. COUNT(director) omite el NULL de Documental sin firma y DISTINCT elimina los repetidos.

### Práctica 5.5.a

```sql
SELECT COUNT(*) AS total, MIN(fecha_estreno) AS primera,
       MAX(fecha_estreno) AS ultima
FROM pelicula;                                                       -- 1
```

SELECT COUNT(*) AS filas, COUNT(director) AS con_director,
       COUNT(DISTINCT director) AS directores
FROM pelicula;                                                       -- 2

SELECT COUNT(fecha_devolucion) AS devueltos,
       SUM(DATEDIFF(fecha_devolucion, fecha_alquiler)) AS dias,
       ROUND(AVG(DATEDIFF(fecha_devolucion, fecha_alquiler)), 2) AS media
FROM alquila;                                                        -- 3
10, 15/05/2008 y 12/04/2024. 2) 10, 9 y 5. 3) 7, 19 y 2,71.

### Práctica 5.5.b

```sql
SELECT nacionalidad, COUNT(*) AS n FROM pelicula
GROUP BY nacionalidad ORDER BY n DESC;                               -- 1
```

SELECT estado, COUNT(*) AS n FROM ejemplar GROUP BY estado;          -- 2

SELECT YEAR(fecha_alquiler) AS anio, MONTH(fecha_alquiler) AS mes,
       COUNT(*) AS n
FROM alquila GROUP BY anio, mes ORDER BY anio, mes;                  -- 3
España 6, Estados Unidos 2, Argentina 1 y Francia 1. 2) bueno 8, regular 2 y dañado 2. 3) Septiembre 1, octubre 2, noviembre 2 y diciembre 5 (2026).

### Práctica 5.5.c

```sql
SELECT s.nombre, COUNT(al.dni) AS n
FROM socio s LEFT JOIN alquila al ON al.dni = s.dni
GROUP BY s.dni, s.nombre ORDER BY n DESC;                            -- 1
```

SELECT p.titulo, COUNT(e.numero) AS n
FROM pelicula p LEFT JOIN ejemplar e ON e.id_peli = p.id
GROUP BY p.id, p.titulo ORDER BY n DESC;                             -- 2

SELECT p.titulo, COUNT(al.dni) AS n
FROM pelicula p LEFT JOIN alquila al ON al.id_peli = p.id
GROUP BY p.id, p.titulo ORDER BY n DESC;                             -- 3
Marta López 3; Iván Rey, Noa Fernández y Pablo Otero 2; Diego Vázquez 1; Laura Díaz y Sara Méndez 0.
Noche en Lugo 3; La marea baja y Red Horizon 2; La casa de piedra y El faro del norte 0; las demás 1.
Noche en Lugo 3; La marea baja y Red Horizon 2; El último faro, Iron Valley y Le jardin secret 1; las cuatro restantes 0.

### Práctica 5.5.d

```sql
SELECT director, COUNT(*) AS n FROM pelicula
WHERE director IS NOT NULL
GROUP BY director HAVING COUNT(*) >= 2;                              -- 1
```

SELECT s.nombre, COUNT(*) AS n
FROM socio s JOIN alquila al ON al.dni = s.dni
WHERE al.fecha_alquiler >= '2026-10-01'
GROUP BY s.dni, s.nombre HAVING COUNT(*) >= 2;                       -- 2

SELECT s.nombre,
       ROUND(AVG(DATEDIFF(al.fecha_devolucion, al.fecha_alquiler)), 2) AS media
FROM socio s JOIN alquila al ON al.dni = s.dni
WHERE al.fecha_devolucion IS NOT NULL
GROUP BY s.dni, s.nombre HAVING media > 2.5;                         -- 3

SELECT p.titulo, COUNT(*) AS actores, SUM(a.prota) AS protagonistas
FROM pelicula p JOIN actua a ON a.id_peli = p.id
GROUP BY p.id, p.titulo HAVING COUNT(*) >= 2;                        -- 4
Iria Castro 3, John Carter 2 y Xoán Pereira 2.
Marta López, Iván Rey, Pablo Otero y Noa Fernández, con 2 cada uno.
Diego Vázquez, Iván Rey y Pablo Otero, con 3 días.
La marea baja (2 y 1), Noche en Lugo (2 y 2) y Red Horizon (2 y 1).

> 💡 SUM(a.prota) funciona porque en MySQL BOOLEAN se guarda como 0 o 1.

> **Criterios de corrección: agrupación por la clave cuando se resume por socio o película, uso correcto de WHERE y HAVING, y presencia de las filas con cero donde se piden.**

### Ejercicio 5.6.a

=: la subconsulta devuelve un único director.
IN: devuelve una lista de socios.
NOT EXISTS: se comprueba la ausencia.
> ALL: debe superar todas las fechas.

Son válidas otras opciones razonadas, como EXISTS en la 2.

### Ejercicio 5.6.b

Hay socios con avalador nulo, y la comparación con NULL da desconocido.

```sql
WHERE dni NOT IN (SELECT avalador FROM socio WHERE avalador IS NOT NULL)
```

WHERE NOT EXISTS (SELECT 1 FROM socio x WHERE x.avalador = socio.dni)

### Práctica 5.6.a

```sql
SELECT titulo FROM pelicula
WHERE fecha_estreno = (SELECT MIN(fecha_estreno) FROM pelicula);     -- 1
```

SELECT titulo FROM pelicula
WHERE director = (SELECT director FROM pelicula
                  WHERE titulo = 'Red Horizon')
  AND titulo <> 'Red Horizon';                                       -- 2

SELECT dni, id_peli,
       DATEDIFF(fecha_devolucion, fecha_alquiler) AS dias
FROM alquila
WHERE DATEDIFF(fecha_devolucion, fecha_alquiler) >
      (SELECT AVG(DATEDIFF(fecha_devolucion, fecha_alquiler))
       FROM alquila);                                                -- 3
Cartas desde Rosario. 2) Iron Valley. 3) 4 alquileres, de 3, 3, 4 y 3 días.

### Práctica 5.6.b

```sql
SELECT nombre FROM socio
WHERE dni IN (SELECT dni FROM alquila
              WHERE fecha_devolucion IS NULL);                       -- 1
```

SELECT nombre FROM socio
WHERE dni IN (SELECT avalador FROM socio);                           -- 2

SELECT nombre FROM socio
WHERE dni NOT IN (SELECT avalador FROM socio
                  WHERE avalador IS NOT NULL);                       -- 3

SELECT nombre FROM socio
WHERE dni IN (SELECT dni FROM alquila
              WHERE id_peli IN (SELECT id_peli FROM actua
                                WHERE actor = 'Ana Souto'));         -- 4
Marta López, Pablo Otero y Noa Fernández.
Los mismos tres.
Iván Rey, Laura Díaz, Diego Vázquez y Sara Méndez.
Marta López, Noa Fernández e Iván Rey.

### Práctica 5.6.c

```sql
SELECT s.nombre FROM socio s
WHERE NOT EXISTS (SELECT 1 FROM alquila a WHERE a.dni = s.dni);      -- 1
```

SELECT p.titulo FROM pelicula p
WHERE EXISTS (SELECT 1 FROM ejemplar e
              WHERE e.id_peli = p.id AND e.estado = 'dañado');       -- 2

SELECT p.titulo, p.nacionalidad FROM pelicula p
WHERE p.fecha_estreno = (SELECT MAX(p2.fecha_estreno)
                         FROM pelicula p2
                         WHERE p2.nacionalidad = p.nacionalidad);    -- 3

SELECT s.nombre,
       (SELECT COUNT(*) FROM alquila a WHERE a.dni = s.dni) AS n
FROM socio s;                                                        -- 4
Laura Díaz y Sara Méndez.
Noche en Lugo y Cartas desde Rosario.
El faro del norte, Iron Valley, Le jardin secret y Cartas desde Rosario.
7 filas, con los valores 3, 2, 2, 2, 0, 1 y 0 en el orden de los DNI.

### Práctica 5.6.d

```sql
SELECT s.nombre, COUNT(*) AS n
FROM socio s JOIN alquila a ON a.dni = s.dni
GROUP BY s.dni, s.nombre
HAVING COUNT(*) = (SELECT MAX(t.n)
                   FROM (SELECT COUNT(*) AS n FROM alquila
                         GROUP BY dni) AS t);                        -- 1
```

SELECT AVG(t.n) AS media, MAX(t.n) AS maximo
FROM (SELECT COUNT(*) AS n FROM alquila GROUP BY dni) AS t;          -- 2

SELECT p.titulo, COUNT(*) AS n
FROM pelicula p JOIN ejemplar e ON e.id_peli = p.id
GROUP BY p.id, p.titulo
HAVING COUNT(*) > (SELECT AVG(t.n)
                   FROM (SELECT COUNT(*) AS n FROM ejemplar
                         GROUP BY id_peli) AS t);                    -- 3

SELECT DISTINCT s.dni, s.nombre
FROM socio s JOIN alquila a ON a.dni = s.dni
WHERE a.fecha_devolucion IS NULL;                                    -- 4
Marta López, con 3. Este apartado combina JOIN y subconsulta.
Media 2 y máximo 3.
La marea baja (2), Noche en Lugo (3) y Red Horizon (2), frente a una media de 1,5.
Se añade DISTINCT, porque un socio con varios pendientes saldría repetido. Con estos datos no se nota, ya que ninguno tiene más de uno.

> **Criterios de corrección: la subconsulta debe obtener el valor de los datos, sin escribirlo a mano, y el operador debe admitir el número de filas que devuelve. Se valoran las soluciones equivalentes.**

### Ejercicio 5.7.a

UNION (o UNION ALL si se quieren ver los homónimos).
INTERSECT.
EXCEPT.
UNION ALL: no se debe eliminar ningún movimiento.

### Ejercicio 5.7.b

Devuelve solo Italia. No hay INTERSECT, así que se evalúa de izquierda a derecha: primero la unión y después se restan las nacionalidades de las películas.

### Práctica 5.7.a

```sql
SELECT nacionalidad FROM director
UNION
SELECT nacionalidad FROM actor;                                      -- 1
```

SELECT nacionalidad FROM director
UNION ALL
SELECT nacionalidad FROM actor;                                      -- 2

SELECT nombre, 'director' AS rol FROM director
UNION ALL
SELECT nombre, 'actor' FROM actor
ORDER BY rol, nombre;                                                -- 3

SELECT fecha_alquiler AS fecha, 'alquiler' AS tipo, dni, id_peli
FROM alquila WHERE fecha_alquiler >= '2026-12-01'
UNION ALL
SELECT fecha_devolucion, 'devolución', dni, id_peli
FROM alquila WHERE fecha_devolucion >= '2026-12-01'
ORDER BY fecha, tipo;                                                -- 4
5 filas. 2) 14 filas, porque se conservan las repetidas. 3) 14 filas. 4) 8 movimientos: 5 alquileres y 3 devoluciones.

### Práctica 5.7.b

```sql
SELECT nacionalidad FROM director
INTERSECT SELECT nacionalidad FROM actor;                            -- 1
```

SELECT id FROM pelicula
EXCEPT SELECT id_peli FROM ejemplar;                                 -- 2

SELECT dni FROM alquila
WHERE fecha_alquiler BETWEEN '2026-10-01' AND '2026-10-31'
INTERSECT
SELECT dni FROM alquila
WHERE fecha_alquiler BETWEEN '2026-12-01' AND '2026-12-31';          -- 3

SELECT dni FROM socio
EXCEPT SELECT dni FROM alquila;                                      -- 4

SELECT id_peli, numero FROM ejemplar
EXCEPT SELECT id_peli, numero FROM alquila;                          -- 5
España, Francia, Estados Unidos y Argentina.
8 y 10.
11111111A.
55555555E y 77777777G.
(1,2), (2,3), (7,1) y (9,1).

### Práctica 5.7.c

```sql
SELECT p.titulo, d.nombre
FROM pelicula p LEFT JOIN director d ON d.nombre = p.director
UNION
SELECT p.titulo, d.nombre
FROM pelicula p RIGHT JOIN director d ON d.nombre = p.director;      -- 1
```

SELECT nombre FROM socio
WHERE dni IN (SELECT dni FROM socio
              EXCEPT SELECT dni FROM alquila);                       -- 2

(SELECT titulo, fecha_estreno FROM pelicula
 ORDER BY fecha_estreno LIMIT 1)
UNION ALL
(SELECT titulo, fecha_estreno FROM pelicula
 ORDER BY fecha_estreno DESC LIMIT 1);                               -- 3
11 filas.
Laura Díaz y Sara Méndez.
Cartas desde Rosario (15/05/2008) y El faro del norte (12/04/2024).

> **Criterios de corrección: operador adecuado, columnas coherentes en número y orden, y justificación de la elección entre UNION y UNION ALL.**

### Ejercicio 5.8.a

Sí, y además único: se busca constantemente y es muy selectivo.
No: la tabla es diminuta y la columna, poco selectiva.
No, o los mínimos: cada índice penaliza las inserciones.
Ya queda indexada por la clave ajena.

### Ejercicio 5.8.b

Recorre toda la tabla para quedarse con 25 filas. Revisaría la columna del WHERE, crearía un índice sobre ella (o reescribiría la condición si ya existe) y volvería a medir.

### Práctica 5.8.a

```sql
EXPLAIN SELECT * FROM historico WHERE dni = '00000042X';
EXPLAIN ANALYZE SELECT * FROM historico WHERE dni = '00000042X';
CREATE INDEX idx_historico_dni ON historico(dni);
```

Devuelve 25 filas. Antes: ALL, unas 600 000 filas estimadas (la estimación supera las 500 000 reales). Después: ref con idx_historico_dni y 25 filas. En la prueba, el tiempo bajó de unos 195 ms a menos de 1 ms.

### Práctica 5.8.b

```sql
CREATE INDEX idx_historico_fecha ON historico(fecha_alquiler);
```

EXPLAIN SELECT COUNT(*) FROM historico
WHERE YEAR(fecha_alquiler) = 2025;

EXPLAIN SELECT COUNT(*) FROM historico
WHERE fecha_alquiler >= '2025-01-01'
  AND fecha_alquiler <  '2026-01-01';
Con YEAR: index, recorre todo el índice.
Con rango: range, unas 93 000 filas estimadas.
Ambas cuentan 49 982.
'0000004%': range. '%042X': ALL.

### Práctica 5.8.c

```sql
CREATE INDEX idx_historico_peli_fecha
    ON historico(id_peli, fecha_alquiler);
EXPLAIN SELECT * FROM historico WHERE id_peli = 7;
EXPLAIN SELECT * FROM historico
WHERE id_peli = 7 AND fecha_alquiler >= '2025-01-01';
DROP INDEX idx_historico_fecha ON historico;
EXPLAIN SELECT * FROM historico WHERE fecha_alquiler = '2025-03-01';
EXPLAIN SELECT id_peli, COUNT(*) FROM historico
WHERE id_peli = 7 GROUP BY id_peli;
EXPLAIN SELECT fecha_alquiler FROM historico WHERE id_peli = 7;
Paso 2: usa el índice compuesto (ref y range).
Paso 3: ALL, porque falta la primera columna del índice.
Paso 4: con HAVING recorre el índice entero (index); con WHERE, ref y unas 500 filas. El recuento es 500.
Paso 5: ambas usan ref, pero solo la segunda muestra Using index, porque no necesita leer la tabla.
```

> **Criterios de corrección: se valora la comparación antes y después y su explicación, no el tiempo exacto. Debe comprobarse que la consulta optimizada devuelve lo mismo que la original.**
