# Solucionario del profesor · UD3 · RA2 «Crea bases de datos»

**Módulo:** Bases de Datos · **Unidad:** UD3 

---

## Cómo usar este solucionario

| Aspecto | Detalle |
|---|---|
| **Entorno** | MySQL Server **8.0.46** y MySQL Workbench **8.0** en Windows. Rutas con `MySQL Server 8.0` y servicio `MySQL80`. Con MySQL 8.4, sustituye `8.0` por `8.4` y `MySQL80` por `MySQL84`. |
| **Esquemas de trabajo** | `kit` (3.0.12), `musica` (3.0.B), `tipos`, `escuela`, `claves`, `restricciones`, `acciones`, `gimnasio` y `bbdd_videoclub` (con nombres estándar: `actor`, `actua`, `alquila`, `director`, `ejemplar`, `pelicula`, `socio`). |
| **Scripts de apoyo** | `kit_01_estructura.sql`, `kit_02_datos.sql`, `kit_03_ejercicio_b.sql`, `videoclub_datos_3_6.sql` y `verificacion_proyecto_ud3.sql`. |
| **Numeración** | **3.5 a 3.8:** *Ejercicio / Práctica* con letras (`3.5.a`). **3.0 a 3.4:** numeración original `3.x.n`; entre paréntesis, la letra equivalente (`n` → `a`, `b`, `c`…: 1=a, 2=b, … 9=i, 12=l) por si tus manuales ya usan letras. Se indica el **tipo**: *Ejercicio* (conceptual) o *Práctica* (en el ordenador). |
| **Códigos de error** | Se citan los habituales de MySQL. Los marcados con **†** no se han podido verificar en un servidor concreto: léelos como orientación y confirma el mensaje. |
| **📝 Notas** | Las marcadas con 📝 son para el profesor. Si repartes el documento al alumnado, bórralas. |
| **Resultados que dependen del equipo** | Tamaños de fichero, fechas (`CURDATE()`), direcciones IP, nombres de servicio e identificadores generados pueden diferir. |

## Índice

1. [3.0 · Instalación y primeros pasos (ejercicios y prácticas 3.0.A y 3.0.B)](#30--instalación-y-primeros-pasos)
2. [3.0.12 · SQL mínimo para probar lo que creamos](#3012--sql-mínimo-para-probar-lo-que-creamos)
3. [3.1 · CA2.1 · Formato de almacenamiento](#31--ca21--formato-de-almacenamiento)
4. [3.2 · CA2.3 · Tipos de datos](#32--ca23--tipos-de-datos)
5. [3.3 · CA2.2 · Tablas y relaciones](#33--ca22--tablas-y-relaciones)
6. [3.4 · CA2.4 · Campos clave](#34--ca24--campos-clave)
7. [3.5 · CA2.5 · Restricciones](#35--ca25--restricciones)
8. [3.6 · CA2.6 · Vistas](#36--ca26--vistas)
9. [3.7 · CA2.7 · Usuarios y privilegios](#37--ca27--usuarios-y-privilegios)
10. [3.8 · CA2.8 · Asistentes, herramientas gráficas y lenguajes](#38--ca28--asistentes-herramientas-gráficas-y-lenguajes)
11. [Proyecto de la UD3](#proyecto-de-la-ud3--del-modelo-a-la-base-de-datos)
12. [Anexo · Códigos de error de la unidad](#anexo--códigos-de-error-de-la-unidad)

---

# 3.0 · Instalación y primeros pasos

## Autoevaluación del apartado 3.0

1. **Nada:** el servidor sigue en marcha como servicio. Solo se cierra el cliente.
2. **Host, puerto, usuario y contraseña.**
3. La LTS es estable y mantiene la funcionalidad durante todo su soporte. La versión con el número más alto puede ser una *Innovation*, que cambia cada pocos meses y se queda sin soporte pronto.
4. `Ctrl+Enter` ejecuta la sentencia donde está el cursor; `Ctrl+Shift+Enter`, todo el script o la selección.
5. En Linux los nombres de tablas distinguen mayúsculas: en minúsculas el código funciona igual en cualquier sistema.

### ✏️ Ejercicio 3.0.1 (= 3.0.a) · Verdadero o falso

| | Respuesta | Justificación |
|---|---|---|
| a | **Falso** | El servidor corre como servicio; Workbench es solo un cliente. |
| b | **Verdadero** | 3306 es el puerto por defecto. |
| c | **Verdadero** | `127.0.0.1` es la dirección del propio equipo (*loopback*). |
| d | **Falso** | Las palabras reservadas no distinguen mayúsculas; el resultado es el mismo. |
| e | **Verdadero** | Error 1175 (*Safe Updates*, activo por defecto en Workbench). |

### ✏️ Ejercicio 3.0.2 (= 3.0.b) · Servidor o cliente

- **Servidor:** `mysqld.exe` y el servicio `MySQL80` (la forma en que Windows ejecuta el servidor).
- **Cliente:** `mysql.exe` y MySQL Workbench.

### ✏️ Ejercicio 3.0.3 (= 3.0.c) · Elegir la versión

> Las versiones *Innovation* se publican cada pocos meses con cambios de funcionalidad y dejan de tener soporte cuando sale la siguiente. En un curso nos interesa una versión **estable y con soporte largo**, para que lo aprendido en septiembre siga siendo válido en junio y exista documentación fiable. Por eso se usa una LTS.

📝 Tu servidor es 8.0.46: la serie 8.0 **dejó de tener soporte en abril de 2026**. Vale para clase, no para producción.

### ✏️ Práctica 3.0.4 (= 3.0.d) · El servicio de MySQL

| Pregunta | Respuesta esperable |
|---|---|
| a) Nombre | `MySQL80` (puede variar si se cambió en el asistente) |
| b) Estado | `Running` / En ejecución |
| c) Inicio | Automático |
| d) Ruta | `C:\Program Files\MySQL\MySQL Server 8.0\bin\mysqld.exe` con `--defaults-file=` apuntando a `my.ini` en `C:\ProgramData\MySQL\MySQL Server 8.0\` |

📝 Verifícalo en un equipo del aula: la ruta exacta de `my.ini` puede variar según cómo se instaló.

### ✏️ Práctica 3.0.5 (= 3.0.e) · Conectar de dos maneras

- Versión: `8.0.46` en ambos clientes.
- `SELECT CURRENT_USER(), @@port;` → `root@localhost` y `3306`.
- **Igual:** el servidor, los datos y el usuario.
- **Distinto:** la presentación (texto frente a cuadrícula), la forma de ejecutar (`;` + Enter frente a botón o atajo) y que Workbench guarda la conexión.

### ✏️ Práctica 3.0.6 (= 3.0.f) · Atajos de Workbench

| Atajo | Resultado |
|---|---|
| `Ctrl+Enter` | Se ejecuta **solo** `SELECT VERSION();`: una pestaña de resultados y una línea nueva en *Action Output*. |
| `Ctrl+Shift+Enter` | Se ejecutan **las dos**: dos pestañas de resultados y dos líneas en *Action Output*. |

### ✏️ Ejercicio 3.0.7 (= 3.0.g) · Encuentra el error

| | Fallo | Corrección |
|---|---|---|
| a | `SELEC` mal escrito | `SELECT VERSION();` |
| b | Falta el `;` tras `SHOW DATABASES` | `SHOW DATABASES;` |
| c | Falta el espacio tras `--` | `-- Esto es un comentario` |
| d | La base de datos no existe (error 1049) | `SHOW DATABASES;` y usar un nombre existente |

### ✏️ Ejercicio 3.0.8 (= 3.0.h) · Casos de soporte

| | Causa probable | Qué hacer |
|---|---|---|
| a | El servicio aún no ha arrancado o está parado | `Get-Service MySQL80`; si está detenido, arrancarlo (con administrador) o esperar |
| b | Contraseña incorrecta | Reintentar con cuidado; si se ha perdido, avisar al profesor |
| c | No hay base de datos activa (error 1046) | `USE musica;` o `SELECT * FROM musica.artistas;` |

### ✏️ Práctica 3.0.9 (= 3.0.i) · Informe del entorno — rúbrica (10 puntos)

| Criterio | Puntos |
|---|:-:|
| Versión y nombre/estado del servicio correctos | 2 |
| Puerto, host y usuario | 2 |
| Rutas de programas y *datadir* | 2 |
| Clientes utilizados | 1 |
| Capturas | 2 |
| Redacción clara y extensión adecuada | 1 |

## ✏️ Práctica 3.0.A · Instalar MySQL Server y Workbench (con administrador temporal)

| Paso | Comprobación esperable |
|---|---|
| 1 · Visual C++ Redistributable | El instalador termina con éxito (o indica que ya estaba instalado) |
| 2 a 4 · Servidor | El asistente de configuración termina con todos los pasos en verde |
| 4 · Permisos de archivos | Se elige la opción que **omite los cambios de permisos**, para que `Data` se pueda **ver** sin ser administrador |
| 5 · Cliente de terminal | `SELECT VERSION();` devuelve `8.0.46` (o la versión instalada); `datadir` en `C:\ProgramData\MySQL\MySQL Server 8.0\Data\` |
| 5b · `Uploads` | `icacls "C:\ProgramData\MySQL\MySQL Server 8.0\Uploads" /grant "*S-1-5-32-545:(OI)(CI)M"` termina sin errores (permite a los usuarios estándar guardar CSV) |
| 8 · Workbench | La consulta `SELECT VERSION(), @@datadir;` devuelve la versión y la ruta de `Data` |

**Preguntas de la entrega:**
- **Servicio de Windows frente a arranque manual:** el servicio lo gestiona Windows, arranca con el sistema sin que nadie inicie sesión y se controla desde `services.msc`; el arranque manual depende de una ventana abierta y de un usuario.
- **Por qué `127.0.0.1`:** es explícito (IPv4); `localhost` es un nombre que el sistema debe resolver y a veces se traduce a IPv6.

📝 Con 8.0 el instalador es *MySQL Installer*, no el MSI de 8.4: adapta los nombres de las pantallas.

## ✏️ Práctica 3.0.B · Primer contacto con MySQL Workbench (artistas y canciones)

**Paso 1 · Zonas de la interfaz**

| Zona | Función esperable |
|---|---|
| Navigator | Explorar esquemas, tablas, vistas, etc. y administrar el servidor |
| Editor SQL | Escribir y ejecutar sentencias |
| Barra del editor | ⚡ ejecuta todo o la selección; el rayo con cursor, la sentencia donde está el cursor |
| Result Grid | Muestra resultados y permite editarlos si proceden de una sola tabla |
| Action Output | Historial de lo ejecutado, con hora, mensaje y duración |
| Panel de información | Datos del objeto seleccionado |

**Pregunta:** *schema* y *database* **son sinónimos** en MySQL (en otros SGBD, como Oracle o PostgreSQL, no).

**Pasos 2 a 4 · SQL esperado** (el juego de caracteres debe elegirse explícitamente como `utf8mb4`)

```sql
CREATE SCHEMA `musica` DEFAULT CHARACTER SET utf8mb4 ;

CREATE TABLE `musica`.`artistas` (
  `id_artista` INT NOT NULL AUTO_INCREMENT,
  `nombre` VARCHAR(60) NOT NULL,
  `pais` VARCHAR(40) NULL,
  PRIMARY KEY (`id_artista`));

CREATE TABLE `musica`.`canciones` (
  `id_cancion` INT NOT NULL AUTO_INCREMENT,
  `titulo` VARCHAR(80) NOT NULL,
  `duracion_seg` INT NULL,
  `anio_lanzamiento` INT NULL,
  `id_artista` INT NOT NULL,
  PRIMARY KEY (`id_cancion`),
  INDEX `fk_canciones_artistas_idx` (`id_artista` ASC) VISIBLE,
  CONSTRAINT `fk_canciones_artistas`
    FOREIGN KEY (`id_artista`)
    REFERENCES `musica`.`artistas` (`id_artista`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION);
```

📝 Detalles como `VISIBLE` o el orden de las líneas varían según la versión. Lo importante: identificar PK, `NOT NULL`, FK e índice.

**Paso 6 · Modificar y borrar.** El autoincremental **no reutiliza** ids: tras insertar y borrar *La Tortura* (id 7), *La Fortuna* recibe el **id 8**. Si el alumno obtiene otro id, ha hecho más inserciones de prueba o ha fallado alguna (un `INSERT` fallido también consume número en InnoDB).

**Paso 7 · Errores esperados**

| Sentencia | Error | Explicación |
|---|---|---|
| Canción de un artista inexistente (99) | **1452** | No existe el artista 99 en la tabla padre |
| `DELETE FROM artistas WHERE id_artista = 3;` | **1451** | Shakira tiene canciones: el borrado dejaría filas huérfanas |
| `DELETE FROM artistas WHERE id_artista = 4;` (Estopa, sin canciones) | Funciona | No hay filas hijas |
| `UPDATE … SET anio_lanzamiento = anio_lanzamiento;` | **1175** | Sin `WHERE` |
| `UPDATE … WHERE titulo = 'Malamente';` | **1175** | `titulo` no es clave |
| `UPDATE … WHERE id_cancion = 1;` | Funciona | `WHERE` sobre la clave primaria |

**Paso 8:** `ALTER TABLE musica.artistas ADD COLUMN genero VARCHAR(30) NULL AFTER pais;`

**Paso 9 · Resultado de la consulta final** (tras los cambios del paso 6 y la baja de Estopa):

| artista | titulo | duracion_seg |
|---|---|---:|
| Bad Bunny | Dákiti | 206 |
| Bad Bunny | Tití Me Preguntó | 243 |
| Rosalía | Despechá | 157 |
| Rosalía | Malamente | 152 |
| Shakira | Hips Don't Lie | 218 |
| Shakira | La Fortuna | 180 |
| Shakira | Waka Waka | 202 |

La consulta usa el `JOIN` solo como demostración: se estudia en la unidad siguiente. Se muestra el **nombre** del artista porque la clave foránea `id_artista` permite buscar la fila correspondiente en `artistas`: así no repetimos el nombre en cada canción (redundancia, tema de normalización).

**Paso 10 · Diagrama:** relación **1:N** (patas de gallo en `canciones` y `1` en `artistas`). Diferencias de notación respecto a la UD2: tablas con columnas dentro, claves foráneas visibles, pata de gallo y ausencia de rombo.

**Paso 11 · Copia y restauración:** si falla el *Data Export* o el *Data Import* de Workbench, la alternativa es `mysqldump` desde terminal (3.1.6).

**Preguntas de reflexión (respuestas modelo)**

1. `id_artista` e `id_cancion`: identifican de forma única, no cambian y son cortos. `nombre` podría repetirse o cambiar (nombre artístico).
2. `AI` genera el siguiente número; los de filas borradas **no se reutilizan**.
3. `id_artista` en `canciones` apunta a `artistas`: evita canciones huérfanas y borrar artistas con canciones.
4. Datos: filas (`INSERT`, `UPDATE`, `DELETE`). Estructura: columnas, tipos, claves (`CREATE`, `ALTER`, `DROP`).
5. Abierta: lo gráfico y el SQL son equivalentes, y el SQL es portable, repetible y guardable en un script.

| Rúbrica 3.0.B (10 puntos) | Puntos |
|---|:-:|
| Esquema y dos tablas (capturas 1 y 2) | 2 |
| Datos insertados y modificados (captura 3 y paso 6) | 2 |
| Los tres errores provocados y explicados (captura 4, paso 7) | 2 |
| `ALTER TABLE` y consulta final (paso 8, captura 5) | 1,5 |
| Diagrama y respuestas del paso 10 | 1 |
| Copia y restauración | 0,5 |
| Preguntas de reflexión | 1 |

---

# 3.0.12 · SQL mínimo para probar lo que creamos

*Base de datos `kit` (scripts `kit_01_estructura.sql` y `kit_02_datos.sql`) y `kit_b` (script `kit_03_ejercicio_b.sql`).*

### ✏️ Ejercicio 3.0.12.a · Verdadero o falso

| | Respuesta | Justificación |
|---|---|---|
| 1 | **Verdadero** | Los números van sin comillas. |
| 2 | **Falso** | Solo vale pasando **todas** las columnas en el orden exacto; se rompe si la tabla cambia. |
| 3 | **Verdadero** | Aunque Workbench lo bloquea con *Safe Updates* (1175). |
| 4 | **Falso** | `DELETE FROM t` borra las filas y conserva la tabla; `DROP TABLE` elimina la tabla. |
| 5 | **Falso** | Se usa `IS NULL`. |
| 6 | **Verdadero** | `AND` tiene más precedencia que `OR`. |
| 7 | **Falso** | Tras `COMMIT` los cambios son definitivos. |
| 8 | **Falso** | El DDL provoca una confirmación implícita. |

### ✏️ Ejercicio 3.0.12.b · ¿Qué devuelve? ¿Qué cambia?

| Nº | Resultado |
|---|---|
| 1 | **D, C, B** (ids 4, 3 y 2) |
| 2 | Filas **1, 4 y 5**: 200, 250 y 300 son mayores que 190; la 2 (180) no cumple y la 3 (`NULL`) tampoco |
| 3 | Filas **3 y 5** |
| 4 | Filas **1, 2, 3 y 4**: se evalúa `id_artista = 1 OR (id_artista = 2 AND anio = 2020)` |
| 5 | **E** (300) y **D** (250) |
| 6 | **Coinciden 2** (filas 3 y 4); **cambia 1** (la 4 pasa a 260; `NULL + 10` sigue siendo `NULL`) |
| 7 | Se **borran 2** filas: la 3 y la 4 |
| 8 | **0 filas**: `= NULL` nunca es verdadero |

📝 El script `kit_03_ejercicio_b.sql` permite contrastar las predicciones (las sentencias 6 a 8 se ejecutan dentro de una transacción con `ROLLBACK`).

### ✏️ Ejercicio 3.0.12.c · Escribe la sentencia

*(Se supone que `artista` solo tiene los ids 1 a 3, así que el nuevo artista recibe el id 4.)*

```sql
-- 1
INSERT INTO artista (nombre, pais) VALUES ('Banda Demo', 'Chile');
-- 2
INSERT INTO cancion (titulo, duracion_seg, anio, id_artista)
VALUES ('Intro', 60, 2024, 4), ('Final', 300, 2024, 4);
-- 3
SELECT titulo FROM cancion WHERE anio = 2024 ORDER BY duracion_seg DESC;
-- 4
SELECT * FROM cancion WHERE duracion_seg BETWEEN 180 AND 240;
-- 5
SELECT * FROM cancion WHERE titulo LIKE 'P%';
-- 6
UPDATE artista SET pais = 'Argentina' WHERE id_artista = 4;
-- 7
UPDATE cancion SET duracion_seg = duracion_seg + 30 WHERE id_artista = 4;
-- 8
DELETE FROM cancion WHERE duracion_seg < 90;
-- 9
DELETE FROM cancion WHERE id_artista = 4;     -- primero las hijas
DELETE FROM artista WHERE id_artista = 4;
```

- **6:** debe filtrar por la clave primaria. Un `WHERE nombre = 'Banda Demo'` falla con *Safe Updates*.
- **7:** `id_artista` es clave foránea y lleva índice: *Safe Updates* lo admite †.
- **8:** `duracion_seg` no está indexada: **1175**. Solución: `SELECT id_cancion … WHERE duracion_seg < 90;` y luego `DELETE … WHERE id_cancion IN (…)`.
- **9:** hay que borrar antes las canciones; si no, **1451**.

### ✏️ Ejercicio 3.0.12.d · Encuentra el error

| | Resultado | Corrección |
|---|---|---|
| 1 | **1136** Column count doesn't match value count | Añadir el valor de `pais` (o `NULL`) o quitar la columna |
| 2 | **1054** Unknown column 'España' | Entrecomillar: `'España'` |
| 3 | **1175** | Añadir `WHERE` con clave |
| 4 | **1046** *No database selected* (si hay otra base activa que no contiene la tabla: **1146**) | `USE kit;` o `kit.cancion` |
| 5 | **No da error** (0 filas) | Usar `IS NULL` |
| 6 | **1451** | Borrar antes las canciones del artista |
| 7 | **1452** | El artista 99 no existe |
| 8 | **1064** | `'Hips Don''t Lie'` |

### ✏️ Práctica 3.0.12.a · `INSERT` y `SELECT`

| Nº | Consulta | Filas |
|:-:|---|:-:|
| 1 | `SELECT * FROM cancion;` | **10** |
| 2 | `SELECT titulo, duracion_seg FROM cancion;` | 10 |
| 3 | `… WHERE duracion_seg > 200` | **5** (ids 4, 5, 6, 9, 10) |
| 4 | `… WHERE anio = 2020` | **2** |
| 5 | `… WHERE anio >= 2024 AND duracion_seg < 100` | **2** (ids 7 y 8) |
| 6 | `… WHERE duracion_seg IS NULL` | **1** |
| 7 | `… WHERE duracion_seg BETWEEN 200 AND 250` | **3** (ids 1, 4, 6) |
| 8 | `… WHERE titulo LIKE '%canción'` | **5** (ids 1 a 5) |
| 9 | `SELECT * FROM artista WHERE pais IS NULL;` | **1** |
| 10 | `… ORDER BY duracion_seg DESC LIMIT 3` | **Final** (320), **Quinta** (300), **Balada** (275) |
| 11 | `SELECT * FROM artista ORDER BY nombre;` | 4 (Banda Demo, Dúo Prueba, Los Ejemplos, Solista Test) |
| 12 | `… WHERE id_artista IN (1, 4)` | **5** (ids 1, 2, 6, 7, 8) |
| 13 | `… WHERE anio <> 2024 AND duracion_seg > 240 ORDER BY anio` | **3**: Quinta (2005), Balada (2012), Cuarta (2020) |

**Errores del paso 5:** valor de menos → **1136**; texto sin comillas → **1054**; canción de un artista inexistente → **1452**.

### ✏️ Práctica 3.0.12.b · `UPDATE` y `DELETE` con red de seguridad

| Paso | Resultado |
|---|---|
| 1 | **Rows matched: 3** (ids 3, 4 y 10), **Changed: 2**: la 3 tiene `NULL` y `NULL + 10` sigue siendo `NULL` |
| 2 | Ambas dan **1175**: la primera no tiene `WHERE`; la segunda filtra por `titulo`, que no está indexado. Correcta: `… WHERE id_cancion = 7;` |
| 3 | `UPDATE cancion SET duracion_seg = 190 WHERE id_cancion = 3;` y `UPDATE artista SET pais = 'Perú' WHERE id_artista = 3;` |
| 4 | `DELETE FROM cancion WHERE id_cancion = 8;`. `DELETE … WHERE duracion_seg < 90` da **1175**: se averigua el id con un `SELECT` (queda el 7) y `DELETE FROM cancion WHERE id_cancion = 7;` |
| 5 | Totales: **8** → **6** dentro de la transacción → **8** tras el `ROLLBACK` |
| 6 | `DELETE FROM artista WHERE id_artista = 2;` → **1451** (tiene las canciones 3, 4 y 10). Correcto: borrar antes sus canciones y después el artista |
| 7 | El `DELETE` **no se deshace**: el `CREATE TABLE` provoca una confirmación implícita |

📝 Si el recuento inicial del paso 5 no es 8, el alumnado habrá hecho otros cambios; lo importante es la **diferencia** entre los tres valores.

