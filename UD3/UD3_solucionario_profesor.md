# Solucionario del profesor · UD3 · «Crea bases de datos»

**Módulo:** Bases de Datos · **Unidad:** UD3 ** *Crea bases de datos definindo a súa estrutura e as características dos seus elementos segundo o modelo relacional*

| CA | Apartado | CA | Apartado |
|---|:-:|---|:-:|
|Formato de almacenamiento | 3.1 | CA2.5 Restricciones | 3.5 |
| Tipos de datos | 3.2 |  Vistas | 3.6 |
| Tablas y relaciones | 3.3 | Usuarios y privilegios | 3.7 |
| Campos clave | 3.4 | Asistentes, herramientas y DDL/DCL | 3.8 |

---

## Cómo usar este solucionario

| Aspecto | Detalle |
|---|---|
| **Entorno** | MySQL Server **8.0.46** y MySQL Workbench **8.0** en Windows. Rutas con `MySQL Server 8.0` y servicio `MySQL80`. Con MySQL 8.4, sustituye `8.0` por `8.4` y `MySQL80` por `MySQL84`. |
| **Esquemas de trabajo** | `kit` (3.0.12), `musica` (3.0.B), `tipos`, `escuela`, `claves`, `restricciones`, `acciones`, `gimnasio` y `bbdd_videoclub` (con nombres estándar: `actor`, `actua`, `alquila`, `director`, `ejemplar`, `pelicula`, `socio`). |
| **Scripts de apoyo** | `kit_01_estructura.sql`, `kit_02_datos.sql`, `kit_03_ejercicio_b.sql` y `videoclub_datos_3_6.sql`. |
| **Numeración** | **3.5 a 3.8:** *Ejercicio / Práctica* con letras (`3.5.a`). **3.0 a 3.4:** numeración original `3.x.n`; entre paréntesis, la letra equivalente (`n` → `a`, `b`, `c`…: 1=a, 2=b, … 9=i, 12=l) por si tus manuales ya usan letras. Se indica el **tipo**: *Ejercicio* (conceptual) o *Práctica* (en el ordenador). |
| **Códigos de error** | Se citan los habituales de MySQL. Los marcados con **†** no se han podido verificar en un servidor concreto: léelos como orientación y confirma el mensaje. |
| **📝 Notas** | Las marcadas con 📝 son para el profesor. Si repartes el documento al alumnado, bórralas. |
| **Resultados que dependen del equipo** | Tamaños de fichero, fechas (`CURDATE()`), direcciones IP, nombres de servicio e identificadores generados pueden diferir. |

## Índice

1. [3.0 · Instalación y primeros pasos (ejercicios y prácticas 3.0.A y 3.0.B)](#30--instalación-y-primeros-pasos)
2. [3.0.12 · SQL mínimo para probar lo que creamos](#3012--sql-mínimo-para-probar-lo-que-creamos)
3. [3.1 · Formato de almacenamiento](#31--ca21--formato-de-almacenamiento)
4. [3.2 · Tipos de datos](#32--ca23--tipos-de-datos)
5. [3.3 · Tablas y relaciones](#33--ca22--tablas-y-relaciones)
6. [3.4 · Campos clave](#34--ca24--campos-clave)
7. [3.5 · Restricciones](#35--ca25--restricciones)
8. [3.6 · Vistas](#36--ca26--vistas)
9. [3.7 · Usuarios y privilegios](#37--ca27--usuarios-y-privilegios)
10. [3.8 · Asistentes, herramientas gráficas y lenguajes](#38--ca28--asistentes-herramientas-gráficas-y-lenguajes)
11. [Anexo · Códigos de error de la unidad](#anexo--códigos-de-error-de-la-unidad)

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


---

# 3.1 · CA2.1 · Formato de almacenamiento

*Rutas de MySQL 8.0: `C:\Program Files\MySQL\MySQL Server 8.0\bin` y `C:\ProgramData\MySQL\MySQL Server 8.0\Data`.*

### ✏️ Ejercicio 3.1.1 (= 3.1.a) · Verdadero o falso

| | Respuesta | Justificación |
|---|---|---|
| a | **Falso** | Cada base de datos es una **carpeta**; con InnoDB, cada **tabla** tiene su propio `.ibd`. |
| b | **Falso** | MyISAM no soporta claves foráneas ni transacciones. Solo InnoDB. |
| c | **Falso** | El CSV es texto plano: no guarda tipos, claves ni relaciones. |
| d | **Falso** | Los datos de una tabla MEMORY viven en RAM y se pierden al reiniciar. La definición de la tabla sí permanece. |
| e | **Falso** | Corrompe la tabla y puede impedir el arranque. Para liberar espacio se usa `DROP TABLE`, o `DELETE` + `OPTIMIZE TABLE`. |

### ✏️ Ejercicio 3.1.2 (= 3.1.b) · ¿Qué motor elijo?

| | Motor | Justificación |
|---|---|---|
| a | **InnoDB** | Necesita clave foránea hacia `clientes`. |
| b | **MEMORY** | Datos temporales y rápidos que pueden perderse. |
| c | **InnoDB** | Requiere transacciones (`COMMIT`/`ROLLBACK`): todo o nada. |
| d | **CSV** | Guarda los datos en un fichero `.CSV` legible por una hoja de cálculo. |

📝 El motor CSV exige que **todas las columnas sean `NOT NULL`** y no admite índices. Admite también como válida la respuesta «InnoDB + exportar a CSV» si la justifican.

### ✏️ Práctica 3.1.3 (= 3.1.c) · Reconocimiento del servidor

| Consulta | Resultado esperable |
|---|---|
| `SELECT VERSION();` | `8.0.46` (la instalada) |
| `SHOW DATABASES;` | `information_schema`, `mysql`, `performance_schema`, `sys` (de sistema) + las creadas por el alumno |
| `SHOW VARIABLES LIKE 'datadir';` | `C:\ProgramData\MySQL\MySQL Server 8.0\Data\` |
| `SHOW ENGINES;` | **InnoDB** con `Support = DEFAULT` |

**Criterio:** identifica las **4 bases de datos de sistema** y el motor por defecto.

### ✏️ Práctica 3.1.4 (= 3.1.d) · Del SQL al disco

| Paso | Resultado |
|---|---|
| 2-3 | Carpeta `academia` con un único fichero: `alumnos.ibd` |
| Tamaño inicial | Entre **100 y 150 KB** (típicamente 112 o 128 KB según versión). Verifícalo en el aula antes de la clase. |
| Tras insertar 3 filas | **No cambia** |

**Explicación:** InnoDB reserva espacio por adelantado (extensiones de varias páginas de 16 KB). Tres filas caben en una página ya reservada, así que el fichero no crece hasta que se llenen las páginas.

### ✏️ Práctica 3.1.5 (= 3.1.e) · Motores de almacenamiento

| Tabla | Ficheros en la carpeta `academia` |
|---|---|
| `alumnos` (InnoDB) | `alumnos.ibd` |
| `notas_antiguas` (MyISAM) | `.MYD` (datos), `.MYI` (índices) y un `.sdi` (metadatos serializados de MySQL 8) |
| `sesion_temporal` (MEMORY) | **Ninguno**: los datos viven en RAM y la definición está en el diccionario de datos interno |

La consulta a `information_schema.TABLES` devuelve tres filas con `InnoDB`, `MyISAM` y `MEMORY`.

> Usaremos InnoDB porque es el único de los motores vistos que permite **claves foráneas** y **transacciones**, bloquea a nivel de **fila**, se recupera automáticamente tras un fallo y es el motor por defecto.

### ✏️ Práctica 3.1.6 (= 3.1.f) · Volcado SQL

```powershell
$bin = "C:\Program Files\MySQL\MySQL Server 8.0\bin"
& "$bin\mysqldump.exe" -u root -p --result-file=C:\Users\TU_USUARIO\academia.sql academia
```

- En el fichero deben localizar: `DROP TABLE IF EXISTS`, `CREATE TABLE`, `LOCK TABLES` e `INSERT INTO`.
- **Diferencia con un CSV:** el volcado contiene la **estructura** (tipos, claves, motor) y los **datos**; el CSV solo los datos en texto.
- Restauración:

```sql
DROP DATABASE academia;
CREATE DATABASE academia;
USE academia;
SOURCE C:/Users/TU_USUARIO/academia.sql
SELECT * FROM alumnos;    -- los 3 alumnos siguen ahí
```

| Error frecuente | Solución |
|---|---|
| `>` en Windows PowerShell 5.1: fichero en **UTF-16** | Usar `--result-file=` |
| Barras `\` en la ruta de `SOURCE` | Usar `/` |
| Esperar `CREATE DATABASE` en el volcado | Solo con `--databases` (`-B`); por eso se recrea la base de datos vacía |
| `mysqldump` no se reconoce | Abrir PowerShell en la carpeta `bin` o usar la ruta completa |

### ✏️ Práctica 3.1.7 (= 3.1.g) · Cargar un CSV

```sql
SHOW VARIABLES LIKE 'secure_file_priv';   -- C:\ProgramData\MySQL\MySQL Server 8.0\Uploads\

CREATE TABLE cursos (
  id      INT PRIMARY KEY,
  nombre  VARCHAR(50),
  horas   INT
);

LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/cursos.csv'
INTO TABLE cursos
FIELDS TERMINATED BY ';'
LINES TERMINATED BY '\r\n'
IGNORE 1 LINES;
```

**Sin `IGNORE 1 LINES`:** MySQL intenta insertar la cabecera (`id;nombre;horas`) y falla en el campo `id` (`Incorrect integer value: 'id'`, modo estricto): la carga se aborta y la tabla queda vacía.

| Síntoma | Causa | Solución |
|---|---|---|
| `ERROR 1290 … --secure-file-priv` | Fichero fuera de la carpeta autorizada, o ruta con `\` | Mover el CSV a `Uploads` y usar `/` |
| `ERROR 29 File not found` | Ruta o nombre incorrectos | Revisar la extensión (¡`.csv.txt`!) |
| Último campo con carácter invisible | `LINES TERMINATED BY '\n'` en un fichero de Windows | `'\r\n'` |
| Tildes rotas | CSV guardado en ANSI | Guardar como UTF-8 y añadir `CHARACTER SET utf8mb4` |
| No deja guardar en `Uploads` | Falta el permiso de escritura (práctica 3.0.A, paso 5b) | `icacls` con administrador, o *Table Data Import Wizard* |

### ✏️ Ejercicio 3.1.8 (= 3.1.h) · Elegir formato

| | Formato | Justificación |
|---|---|---|
| a | **Volcado SQL** | Guarda estructura y datos y permite restaurar todo. |
| b | **CSV** | Se abre directamente en una hoja de cálculo. |
| c | **JSON** | Estándar de las APIs web, ligero y flexible. |
| d | **Volcado SQL** | Reproduce tablas, tipos y datos en el mismo SGBD. |

📝 Se acepta **XML** en (c) con buena justificación.

### ✏️ Práctica 3.1.9 (= 3.1.i) · Diccionario de datos

```sql
-- a) Tablas de academia y su motor
SELECT TABLE_NAME, ENGINE FROM information_schema.TABLES WHERE TABLE_SCHEMA = 'academia';

-- b) Columnas de alumnos
SELECT COLUMN_NAME, DATA_TYPE, IS_NULLABLE
FROM information_schema.COLUMNS
WHERE TABLE_SCHEMA = 'academia' AND TABLE_NAME = 'alumnos';

-- c) Número de tablas por base de datos
SELECT TABLE_SCHEMA, COUNT(*) AS num_tablas
FROM information_schema.TABLES
GROUP BY TABLE_SCHEMA;
```

Resultado de (b): `id` · `int` · NO; `nombre` · `varchar` · YES; `email` · `varchar` · YES. En (c), `TABLES` también cuenta las **vistas** (columna `TABLE_TYPE`).

### ✏️ Práctica 3.1.10 (= 3.1.j) · Mini informe

```sql
SELECT TABLE_NAME, ENGINE,
       ROUND((DATA_LENGTH + INDEX_LENGTH) / 1024, 1) AS kb
FROM information_schema.TABLES
WHERE TABLE_SCHEMA = 'academia';
```

⚠️ MySQL 8 **cachea** estas estadísticas (por defecto 24 horas). Si salen desactualizadas: `ANALYZE TABLE alumnos;` o `SET SESSION information_schema_stats_expiry = 0;`. Las cifras son **estimaciones** y pueden diferir del tamaño real del `.ibd`.

| Rúbrica (10 puntos) | Puntos |
|---|:-:|
| Versión, *datadir* y motor por defecto | 2 |
| Bases de datos, distinguiendo sistema y usuario | 1 |
| Tamaño en disco de la carpeta `academia` | 1 |
| Motor y tamaño de **cada** tabla | 3 |
| Capturas de las consultas | 2 |
| Redacción (10-12 líneas) | 1 |

---

# 3.2 · CA2.3 · Tipos de datos

### ✏️ Práctica 3.2.a · Caso videoclub (tablas, tipos y claves primarias)

*Es la práctica propia de la unidad: el esquema `bbdd_videoclub` con nombres estándar y sin relaciones todavía.*

| Tabla | Columnas y tipos | Clave primaria |
|---|---|---|
| `director` | `nombre` VARCHAR(125) NOT NULL, `nacionalidad` VARCHAR(45) | `nombre` |
| `pelicula` | `id` INT NOT NULL, `titulo` VARCHAR(125) NOT NULL, `productora` VARCHAR(75) NOT NULL, `nacionalidad` VARCHAR(45), `fecha_estreno` CHAR(4), `director` VARCHAR(125) NOT NULL | `id` |
| `ejemplar` | `id_peli` INT NOT NULL, `numero` INT NOT NULL, `estado` VARCHAR(45) | (`id_peli`, `numero`) |
| `actor` | `nombre` VARCHAR(125) NOT NULL, `nacionalidad` VARCHAR(125), `sexo` CHAR(1) NOT NULL | `nombre` |
| `actua` | `actor` VARCHAR(125) NOT NULL, `id_peli` INT NOT NULL, `prota` TINYINT NOT NULL | (`actor`, `id_peli`) |
| `socio` | `dni` CHAR(9) NOT NULL, `nombre` VARCHAR(125), `direccion` VARCHAR(225), `telefono` VARCHAR(10), `avalador` CHAR(9) | `dni` |
| `alquila` | `dni` CHAR(9) NOT NULL, `id_peli` INT NOT NULL, `numero` INT NOT NULL, `fecha_alquiler` DATE NOT NULL, `fecha_devolucion` DATE | (`dni`, `id_peli`, `numero`, `fecha_alquiler`) |

Comprobación: `DESCRIBE bbdd_videoclub.pelicula;` y `DESCRIBE bbdd_videoclub.socio;`.

**Puntos de discusión** (no son errores del script):

| Punto | Comentario |
|---|---|
| `fecha_estreno CHAR(4)` | Válido con una `CHECK` de cuatro cifras; alternativa `YEAR` (rango 1901 a 2155) o `SMALLINT UNSIGNED` |
| `actor.nombre` y `director.nombre` como PK | Clave natural: dos actores pueden llamarse igual. Se documenta como licencia (para el director ya la hay) o se usa un `id` artificial con `UNIQUE` (apartado 3.4) |
| `pelicula.id` sin `AUTO_INCREMENT` | El enunciado de la práctica 214 pide un id autonumérico |
| PK de `alquila` con `dni` | Permite que dos socios alquilen el mismo ejemplar el mismo día; más ajustada: (`id_peli`, `numero`, `fecha_alquiler`) |
| Índices redundantes de Workbench | `KEY` sobre `actor` en `actua` y sobre `id_peli` en `ejemplar`: ya cubiertos por el prefijo de la PK |

### ✏️ Ejercicio 3.2.1 (= 3.2.a) · Verdadero o falso

| | Respuesta | Justificación |
|---|---|---|
| a | **Falso** | El número entre paréntesis es un ancho de visualización, no limita el rango, y está obsoleto. |
| b | **Verdadero** | `DECIMAL` es exacto; `FLOAT` y `DOUBLE` son aproximados. |
| c | **Falso** | `UNSIGNED` solo admite 0 o positivos. |
| d | **Verdadero** | En `VARCHAR(n)`, n son **caracteres**. |
| e | **Falso** | `TIMESTAMP` llega solo hasta el 19 de enero de 2038. |
| f | **Falso** | MySQL espera formato ISO; `'23/11/2005'` da error 1292. |

📝 Un formato corto como `'05/11/23'` **sí** se acepta en silencio (como 2005-11-23). Buen ejemplo para insistir en que la aplicación envíe siempre ISO.

### ✏️ Ejercicio 3.2.2 (= 3.2.b) · El entero más pequeño

| | Tipo | Razonamiento |
|---|---|---|
| a) Edad (0 a 120) | `TINYINT UNSIGNED` | Rango 0-255 |
| b) Estrellas (1 a 5) | `TINYINT UNSIGNED` | Ídem |
| c) Alumnos (hasta 2 000) | `SMALLINT` (o `UNSIGNED`) | `TINYINT` no llega |
| d) 1 500 millones | `INT` (o `UNSIGNED`) | Con signo llega a 2 147 483 647 |
| e) 8 000 millones | `BIGINT` | `INT UNSIGNED` solo llega a 4 294 967 295 |
| f) −60 a 60 | `TINYINT` (con signo) | Rango −128 a 127; hay negativos |

### ✏️ Ejercicio 3.2.3 (= 3.2.c) · Elige el tipo

| | Tipo | Justificación |
|---|---|---|
| a) Precio | `DECIMAL(8,2)` | Dinero: exacto |
| b) Páginas | `SMALLINT UNSIGNED` | Entero no negativo hasta 65 535 |
| c) ISBN | `CHAR(13)` | Longitud fija; no se calcula |
| d) Código postal | `CHAR(5)` | Conserva el cero inicial |
| e) Teléfono | `VARCHAR(15)` | Admite `+34`; no se calcula |
| f) Fecha de publicación | `DATE` | Sin hora |
| g) Nota media | `DECIMAL(4,2)` | De 0,00 a 10,00 |
| h) ¿Disponible? | `BOOLEAN` | Alias de `TINYINT(1)` |
| i) Reseña larga | `TEXT` | Texto largo y variable |
| j) Nombre de usuario | `VARCHAR(30)` | 20-50 es razonable |
| k) % de descuento | `DECIMAL(5,2)` | De 0,00 a 100,00 son 5 cifras |
| l) Fecha y hora del pedido, automática | `TIMESTAMP DEFAULT CURRENT_TIMESTAMP` | También `DATETIME DEFAULT CURRENT_TIMESTAMP` |

**Errores frecuentes:** `INT` para ISBN, teléfono o código postal; `FLOAT` para el precio; `VARCHAR(255)` en todo; `DECIMAL(4,2)` para el descuento (no cabe el 100,00).

### ✏️ Práctica 3.2.4 (= 3.2.d) · Exacto frente a aproximado

| Consulta | `f` (FLOAT) | `d` (DOUBLE) | `e` (DECIMAL) |
|---|---|---|---|
| `f*3, d*3, e*3` | ≈ `0.30000000447…` | ≈ `0.30000000000000004` | `0.30` |
| `… = 0.3` | **0** | **0** | **1** |

Los dígitos exactos varían con el formato de Workbench; lo importante es `f_igual = 0`, `d_igual = 0` y `e_igual = 1`. Saldo bancario: **`DECIMAL`** (por ejemplo, `DECIMAL(12,2)`, con signo por los descubiertos).

### ✏️ Práctica 3.2.5 (= 3.2.e) · Límites y errores

| Nº | Resultado | Código y motivo |
|:-:|---|---|
| 1 | ❌ | **1264** Out of range: 128 supera el máximo de `TINYINT` (127) |
| 2 | ❌ | **1264**: −129 por debajo del mínimo |
| 3 | ❌ | **1264**: `UNSIGNED` no admite negativos |
| 4 | ❌ | **1264**: 256 supera el máximo (255) |
| 5 | ❌ | **1406** Data too long: 6 caracteres en `VARCHAR(5)` |
| 6 | ✅ | `'ñandú'` tiene 5 **caracteres** |
| 7 | ❌ | **1292**: febrero no tiene día 30 |
| 8 | ❌ | **1292**: formato no ISO |
| 9 | ❌ | **1292**: no existe el mes 13 |

`SELECT @@sql_mode;` incluye `STRICT_TRANS_TABLES`: rechaza con error los valores inválidos en tablas transaccionales. **Reto:** sin modo estricto, el `INSERT` de 128 tiene éxito con una advertencia y se guarda **127**: los datos quedan alterados en silencio.

### ✏️ Práctica 3.2.6 (= 3.2.f) · Fechas y zonas horarias

| Paso | Resultado |
|---|---|
| Primer `SELECT` | `creado_ts` y `creado_dt` iguales (hora local) |
| Con `+00:00` | **`creado_ts` cambia** (UTC); `creado_dt` **no** |
| Con `+09:00` | `creado_ts` vuelve a cambiar; `creado_dt` igual |

`TIMESTAMP` guarda el instante en UTC y lo convierte a la zona de la sesión; `DATETIME` guarda el valor literal. Se restaura con `SET time_zone = 'SYSTEM';` (con comillas).

| Sentencia | Resultado |
|---|---|
| `STR_TO_DATE('23/11/2005', '%d/%m/%Y')` | `2005-11-23` (un `DATE`) |
| `DATE_FORMAT('2026-12-25', '%d/%m/%Y')` | `25/12/2026` (texto) |
| `DATE_FORMAT(NOW(), '%d/%m/%Y %H:%i')` | Fecha y hora actuales |

### ✏️ Práctica 3.2.7 (= 3.2.g) · Texto, caracteres y comparaciones

| Consulta | Resultado |
|---|---|
| `'a' = 'á', 'A' = 'a', 'ñ' = 'n'` | **1, 1, 1** |
| `LENGTH('niño'), CHAR_LENGTH('niño')` | **5, 4** |
| `LENGTH('€'), CHAR_LENGTH('€')` | **3, 1** |
| `@@character_set_server, @@collation_server` | `utf8mb4`, `utf8mb4_0900_ai_ci` |

📝 Con esta colación `'ñ' = 'n'` da 1 (`ai`: insensible a acentos). Para ordenar según el español existe `utf8mb4_es_0900_ai_ci`. Compruébalo en tu servidor.

- `LENGTH` cuenta **bytes**; `CHAR_LENGTH`, **caracteres**.
- `'María'` y `'maria'` son iguales (colación `ci`/`ai`); en un `UNIQUE` sobre el nombre de usuario, MySQL rechazaría el segundo. Si no se quiere, colación `_as_cs` o binaria.
- `'ñandú'` cabe en `VARCHAR(5)` porque cuenta **caracteres** y tiene 5.

### ✏️ Ejercicio 3.2.8 (= 3.2.h) · Fallos de diseño

| Columna | Fallo | Corrección |
|---|---|---|
| `id INT(11)` | Ancho obsoleto; no es negativo | `INT UNSIGNED` |
| `dni INT` | El DNI lleva letra | `CHAR(9)` |
| `nombre VARCHAR(255)` | Longitud excesiva | `VARCHAR(100)` |
| `telefono INT` | Pierde el `+34` y los ceros | `VARCHAR(15)` |
| `codigo_postal INT` | Pierde el cero inicial | `CHAR(5)` |
| `fecha_nacimiento VARCHAR(10)` | Fecha como texto | `DATE` |
| `edad INT` | Atributo **derivado** | **Eliminarla** y calcularla |
| `saldo FLOAT` | Dinero aproximado | `DECIMAL(12,2)` |
| `activo VARCHAR(5)` | Sí/no como texto | `BOOLEAN` |
| `alta TIMESTAMP` | Sin valor automático | `TIMESTAMP DEFAULT CURRENT_TIMESTAMP` |

```sql
CREATE TABLE cliente (
  id               INT UNSIGNED NOT NULL AUTO_INCREMENT,
  dni              CHAR(9) NOT NULL,
  nombre           VARCHAR(100) NOT NULL,
  telefono         VARCHAR(15),
  codigo_postal    CHAR(5),
  fecha_nacimiento DATE,
  saldo            DECIMAL(12,2) NOT NULL DEFAULT 0,
  activo           BOOLEAN NOT NULL DEFAULT TRUE,
  alta             TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (id)
);
```

**Criterio:** nota completa con 8 fallos de los 10 posibles. `NOT NULL`, `DEFAULT` y `PRIMARY KEY` se estudian después: aquí solo se evalúan los tipos.

### ✏️ Ejercicio 3.2.9 (= 3.2.i) · Casos de soporte

| | Causa | Solución |
|---|---|---|
| a | `codigo_postal` es `INT`: pierde el cero inicial (`08001` → `8001`). Es un identificador, no se calcula | `ALTER TABLE cliente MODIFY codigo_postal CHAR(5);` y `UPDATE cliente SET codigo_postal = LPAD(codigo_postal, 5, '0') WHERE id_cliente > 0;` (el `WHERE` sobre la clave evita el 1175). **No basta con cambiar el tipo: hay que recuperar los ceros** |
| b | Importes en `FLOAT`/`DOUBLE`: tipos aproximados; el error se acumula | `DECIMAL(n,2)`: el dinero siempre en `DECIMAL` |
| c | MySQL espera formato ISO (`'AAAA-MM-DD'`) | Que la **aplicación** envíe ISO, o `STR_TO_DATE('23/11/2005', '%d/%m/%Y')` |
| d | La colación por defecto no distingue mayúsculas ni acentos | Es el comportamiento esperado (evita suplantaciones). Para distinguirlos: `utf8mb4_0900_as_cs` o binaria |
| e | `TIMESTAMP` solo llega a 2038 | `DATETIME` (o `DATE`) |
| f | `VARCHAR(20)` es demasiado corto; en modo estricto se rechaza (1406) | `ALTER TABLE cliente MODIFY nombre VARCHAR(100) NOT NULL;` Un tamaño razonable para datos reales, ni 20 ni 255 «por si acaso» |

**Idea clave:** las seis incidencias salen de elegir el tipo por cómo «parece» el dato y no por **qué significa**.

### ✏️ Ejercicio 3.2.10 (= 3.2.j) · Espacio y capacidad

**a)** `INT UNSIGNED`: 50 000 000 × 4 B = 200 MB; `BIGINT UNSIGNED`: 400 MB. Diferencia ≈ **200 MB** solo en esa columna (en InnoDB la PK se copia en todos los índices secundarios, así que el ahorro real es mayor).

**b)** Filas al día: 1 000 × 86 400 = **86 400 000**. `INT UNSIGNED` (4 294 967 295) dura ≈ **49,7 días** → **`BIGINT UNSIGNED`**.

**c)** **`INT UNSIGNED`**: con 100 pedidos al día tardaría unos 117 000 años en agotarse. `BIGINT` desperdicia espacio.

### ✏️ Ejercicio 3.2.11 (= 3.2.k) · Atributos de EMPLEADO

| Atributo | Tratamiento | Tipo(s) | Tipo en la UD2 |
|---|---|---|---|
| nif | Una columna | `CHAR(9)` | Simple, monovaluado |
| nombre | Una columna | `VARCHAR(60)` | Simple |
| segundo_apellido | Una columna que admite nulos | `VARCHAR(60) NULL` | Opcional |
| dirección_postal | **Varias columnas** | `calle VARCHAR(100)`, `numero VARCHAR(10)`, `ciudad VARCHAR(60)` | Compuesto |
| números_de_teléfono | **Otra tabla** (`telefono_empleado`) | `VARCHAR(15)` | Multivaluado |
| fecha_contratación | Una columna | `DATE` | Simple |
| antigüedad | **No se guarda** | — | Derivado |
| salario | Una columna | `DECIMAL(10,2)` | Simple |
| email | Una columna | `VARCHAR(100)` | Simple |
| activo | Una columna | `BOOLEAN` | Simple |

### ✏️ Práctica 3.2.12 (= 3.2.l) · Caso Funkos

| Tabla | Columna | Tipo | Justificación |
|---|---|---|---|
| **proveedor** | `codigo` | `INT UNSIGNED` | Identificador |
| | `nombre` | `VARCHAR(100)` | |
| | `calle` / `numero` / `cp` / `ciudad` | `VARCHAR(100)` / `VARCHAR(10)` / `CHAR(5)` / `VARCHAR(60)` | Dirección compuesta |
| | `telefono`, `web` | `VARCHAR(15)`, `VARCHAR(200)` | No se calcula |
| **cliente** | `codigo`, `nombre`, dirección | Igual que arriba | |
| **categoria** | `id` | `SMALLINT UNSIGNED` | Pocas categorías |
| | `nombre`, `descripcion` | `VARCHAR(50)`, `VARCHAR(255)`/`TEXT` | |
| **producto** | `id` | `INT UNSIGNED` | |
| | `precio_actual` | `DECIMAL(8,2)` | Dinero |
| | `stock` | `SMALLINT UNSIGNED` o `INT UNSIGNED` | |
| | `id_categoria` | `SMALLINT UNSIGNED` | **Mismo tipo y signo que `categoria.id`** |
| **venta** | `id`, `id_cliente`, `total_gastado` | `INT UNSIGNED`, `INT UNSIGNED`, `DECIMAL(10,2)` | |

**Tablas adicionales** que detecta el alumnado aventajado: `telefono_cliente` (teléfonos multivaluados), `linea_venta` (N:M con `cantidad` y `precio_venta DECIMAL(8,2)`, que es el precio **al vender**) y `suministro` (N:M producto-proveedor).

La clave foránea debe tener **el mismo tipo y signo** que la columna a la que apunta. `total_gastado` es un dato derivado, pero el enunciado pide guardarlo: válido si lo razonan. Los **teléfonos** de `cliente` se guardan fuera porque son multivaluados (romperían la 1FN).


---

# 3.3 · CA2.2 · Tablas y relaciones

### ✏️ Ejercicio 3.3.1 (= 3.3.a) · Verdadero o falso

| | Respuesta | Justificación |
|---|---|---|
| a | **Verdadero** | `TRUNCATE` vacía los datos y reinicia el `AUTO_INCREMENT`; la estructura permanece. |
| b | **Falso** | Deben coincidir **tipo y signo**. `INT` frente a `INT UNSIGNED` da el error 3780. |
| c | **Falso** | La tabla padre se crea **primero**; si no, error 1824. |
| d | **Falso** | La FK va en el lado **N** (la tabla «hija»). |
| e | **Falso** | `MODIFY COLUMN` redefine **toda** la columna: lo que no escribas (por ejemplo, `NOT NULL`) se pierde. |
| f | **Verdadero** | Una relación N:M siempre genera una tabla intermedia. |

### ✏️ Ejercicio 3.3.2 (= 3.3.b) · ¿Dónde va la clave foránea?

| Relación | FK o tabla nueva | Clave primaria |
|---|---|---|
| a) Departamento–Empleado | FK `id_departamento` en **`empleado`** (lado N) | `id_empleado` |
| b) País–Capital (1:1) | FK con **`UNIQUE`** en una de las dos tablas (p. ej. `pais.id_capital` → `ciudad`) | La propia de cada tabla |
| c) Actor–Película (N:M) | **Tabla nueva** `participacion` con las dos FK | **Compuesta**: (`id_actor`, `id_pelicula`) |
| d) Empleado–Jefe (reflexiva) | FK `id_jefe` en **`empleado`**, hacia la propia tabla, admite `NULL` | `id_empleado` |
| e) Habitación–Hotel (entidad débil) | FK `id_hotel` en **`habitacion`** | **Compuesta**: (`id_hotel`, `num_habitacion`) |
| f) Coche–Vehículo (jerarquía) | FK en **`coche`** hacia `vehiculo` | `id_vehiculo`, a la vez **PK y FK** |

📝 En (b) se acepta cualquiera de las dos direcciones si lleva `UNIQUE`. Si el alumno pone `NOT NULL` en ambas FK a la vez, crea una dependencia circular imposible de insertar: buen enlace con el ejercicio 3.3.11.

### ✏️ Ejercicio 3.3.3 (= 3.3.c) · El orden importa

Grafo: `cliente` y `categoria` no dependen de nadie; `pedido` y `telefono_cliente` dependen de `cliente`; `producto` de `categoria`; `linea_pedido` de `pedido` y `producto`.

1. **Creación (un orden válido):** `cliente` → `categoria` → `pedido` → `producto` → `telefono_cliente` → `linea_pedido`.
2. **Eliminación (un orden válido):** `linea_pedido` → `telefono_cliente` → `producto` → `pedido` → `categoria` → `cliente`.
3. **No es único:** basta con crear cada padre antes que sus hijas y eliminarlo después.

### ✏️ Práctica 3.3.4 (= 3.3.d) · La escuela (práctica 208)

```sql
DROP DATABASE IF EXISTS escuela;
CREATE DATABASE escuela DEFAULT CHARACTER SET utf8mb4;
USE escuela;

CREATE TABLE profesor (
  id_p          INT UNSIGNED NOT NULL AUTO_INCREMENT,
  nif_p         CHAR(9)      NOT NULL,
  nombre        VARCHAR(100) NOT NULL,
  especialidad  VARCHAR(60),
  telefono      VARCHAR(15),
  PRIMARY KEY (id_p)
) ENGINE = InnoDB;

CREATE TABLE alumno (
  num_matricula     INT UNSIGNED NOT NULL AUTO_INCREMENT,
  nombre            VARCHAR(100) NOT NULL,
  fecha_nacimiento  DATE,
  telefono          VARCHAR(15),
  PRIMARY KEY (num_matricula)
) ENGINE = InnoDB;

CREATE TABLE asignatura (
  codigo_asignatura  INT UNSIGNED NOT NULL AUTO_INCREMENT,
  nombre             VARCHAR(80)  NOT NULL,
  id_profesor        INT UNSIGNED NOT NULL,
  PRIMARY KEY (codigo_asignatura),
  CONSTRAINT fk_asignatura_profesor
    FOREIGN KEY (id_profesor) REFERENCES profesor (id_p)
) ENGINE = InnoDB;

CREATE TABLE matricula (
  num_matricula      INT UNSIGNED NOT NULL,
  codigo_asignatura  INT UNSIGNED NOT NULL,
  curso_escolar      CHAR(9)      NOT NULL,
  PRIMARY KEY (num_matricula, codigo_asignatura, curso_escolar),
  CONSTRAINT fk_matricula_alumno
    FOREIGN KEY (num_matricula) REFERENCES alumno (num_matricula),
  CONSTRAINT fk_matricula_asignatura
    FOREIGN KEY (codigo_asignatura) REFERENCES asignatura (codigo_asignatura)
) ENGINE = InnoDB;
```

**Verificaciones:** `SHOW TABLES;` → `alumno`, `asignatura`, `matricula`, `profesor`. `DESCRIBE matricula;` → tres columnas con `PRI`. `SHOW CREATE TABLE matricula;` incluye un **índice automático** `KEY fk_matricula_asignatura (codigo_asignatura)`: la PK ya cubre la FK de `num_matricula`, pero la otra necesita su índice.

**Paso 5 · Pruebas de integridad**

| | Código | Motivo |
|---|---|---|
| a | **1062** `Duplicate entry '2-1-2025-2026'` | La combinación ya existe en la clave compuesta |
| b | **1452** | El profesor 99 no existe |
| c | **1452** | El alumno 99 no existe |
| d | **1451** | El profesor 1 tiene asignaturas |

**Paso 6:** la fila `(2, 1, '2026-2027')` se permite porque el **tercer elemento de la PK**, `curso_escolar`, es distinto. Sin él, un alumno que repite asignatura nunca podría volver a matricularse.

📝 En InnoDB un `INSERT` que falla **consume** un valor de `AUTO_INCREMENT`: la siguiente asignatura tendrá el id 5 y no el 4. `nif_p` debería ser `UNIQUE` (3.4): no lo exijas aquí.

### ✏️ Práctica 3.3.5 (= 3.3.e) · Entidad débil con el asistente

```sql
CREATE TABLE `centros`.`colegio` (
  `id_colegio` INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `nombre` VARCHAR(80) NOT NULL,
  PRIMARY KEY (`id_colegio`));

CREATE TABLE `centros`.`aula` (
  `id_colegio` INT UNSIGNED NOT NULL,
  `num_aula` SMALLINT UNSIGNED NOT NULL,
  `descripcion` VARCHAR(100) NULL,
  PRIMARY KEY (`id_colegio`, `num_aula`),
  CONSTRAINT `fk_aula_colegio`
    FOREIGN KEY (`id_colegio`)
    REFERENCES `centros`.`colegio` (`id_colegio`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION);
```

- **PK de `aula`:** (`id_colegio`, `num_aula`). Hacen falta las dos porque el número de aula se repite entre colegios: es la **dependencia de identificación** de la entidad débil.
- Workbench añade `ON DELETE NO ACTION` y `ON UPDATE NO ACTION` (y, según versión, un índice `fk_aula_colegio_idx`). El esquema debe crearse con `utf8mb4` elegido de forma explícita.

### ✏️ Práctica 3.3.6 (= 3.3.f) · `ALTER TABLE`

```sql
ALTER TABLE alumno ADD COLUMN email VARCHAR(100) AFTER nombre;                -- 1
ALTER TABLE alumno MODIFY COLUMN telefono VARCHAR(20);                         -- 2
ALTER TABLE alumno RENAME COLUMN telefono TO movil;                            -- 3
ALTER TABLE asignatura ADD COLUMN creditos TINYINT UNSIGNED NULL;              -- 4
ALTER TABLE asignatura DROP COLUMN creditos;                                   -- 6
```

**Paso 5:** `nombre` era `VARCHAR(100) NOT NULL`. Tras `MODIFY COLUMN nombre VARCHAR(120)`, `DESCRIBE` muestra `Null = YES`: **se perdió el `NOT NULL`**. Corrección: `ALTER TABLE alumno MODIFY COLUMN nombre VARCHAR(120) NOT NULL;`

**Paso 7:**
- **7a.** `DROP FOREIGN KEY fk_asignatura_profesor;` funciona. El índice asociado permanece.
- **7b.** El `INSERT` con `id_profesor = 99` **tiene éxito**: sin la FK, nada impide crear una asignatura de un profesor inexistente. Es la prueba de que **la FK es lo que garantiza la integridad**.
- **7c.** Volver a crear la FK da **1452** (ya hay una fila huérfana). Se localiza (`SELECT * FROM asignatura WHERE id_profesor = 99;`), se borra por su clave y se repite el `ALTER`.

### ✏️ Práctica 3.3.7 (= 3.3.g) · Eliminar y vaciar

1. `DROP TABLE profesor;` da **3730** (referenciada por `fk_asignatura_profesor`). Orden correcto: `matricula` → `asignatura` → `alumno` → `profesor`.
2. `DELETE` frente a `TRUNCATE`:

| Momento | `id` de la fila nueva |
|---|:-:|
| Tras `DELETE` y `INSERT 'd'` | **4** (el contador continúa) |
| Tras `TRUNCATE` y `INSERT 'e'` | **1** (el contador se reinicia) |

3. `DELETE` borra filas pero **no reinicia** el contador y puede deshacerse en una transacción. `TRUNCATE` recrea la tabla: es más rápido, reinicia el `AUTO_INCREMENT` y no se deshace. El `WHERE id > 0` hace que el `DELETE` use una **clave** (requisito de *Safe Updates*).

### ✏️ Ejercicio 3.3.8 (= 3.3.h) · Un script con errores

| Nº | Sentencia | Error | Causa | Corrección |
|:-:|---|---|---|---|
| 1 | `CREATE DATABASE tienda` | **1064** | Falta el `;` | Añadirlo |
| 2 | `CREATE TABLE pedido …` | **1824** | `cliente` no existe aún | Crear `cliente` antes |
| 3 | `id_cliente INT NOT NULL` | **3780** | La PK es `INT UNSIGNED`: distinto signo | `INT UNSIGNED` |
| 4 | `PRIMARY KEY (id_cliente),` | **1064** | Coma sobrante | Quitarla |
| 5 | `nombre … NOT NULL` en `producto` | **1064** | Falta la coma | Añadirla |
| 6 | `PRIMARY KEY (id_pedido)` en `linea_pedido` | **Ninguno al crear** | Un pedido solo podría tener **una línea** (el segundo insert da 1062) | `PRIMARY KEY (id_pedido, id_producto)` |
| 7 | `REFERENCES producto (nombre)` | **1822** (sin índice) o **6125** (índice no único, en 8.4) | La FK apunta a una columna que no es clave | `REFERENCES producto (id_producto)` |

```sql
DROP DATABASE IF EXISTS tienda;
CREATE DATABASE tienda DEFAULT CHARACTER SET utf8mb4;
USE tienda;

CREATE TABLE cliente (
  id_cliente  INT UNSIGNED NOT NULL AUTO_INCREMENT,
  nombre      VARCHAR(100) NOT NULL,
  email       VARCHAR(100),
  PRIMARY KEY (id_cliente)
);

CREATE TABLE pedido (
  id_pedido   INT UNSIGNED NOT NULL AUTO_INCREMENT,
  id_cliente  INT UNSIGNED NOT NULL,
  fecha       DATE,
  PRIMARY KEY (id_pedido),
  CONSTRAINT fk_pedido_cliente
    FOREIGN KEY (id_cliente) REFERENCES cliente (id_cliente)
);

CREATE TABLE producto (
  id_producto  INT UNSIGNED NOT NULL AUTO_INCREMENT,
  nombre       VARCHAR(100) NOT NULL,
  precio       DECIMAL(8,2),
  PRIMARY KEY (id_producto)
);

CREATE TABLE linea_pedido (
  id_pedido    INT UNSIGNED NOT NULL,
  id_producto  INT UNSIGNED NOT NULL,
  cantidad     SMALLINT UNSIGNED NOT NULL,
  PRIMARY KEY (id_pedido, id_producto),
  CONSTRAINT fk_linea_pedido
    FOREIGN KEY (id_pedido) REFERENCES pedido (id_pedido),
  CONSTRAINT fk_linea_producto
    FOREIGN KEY (id_producto) REFERENCES producto (id_producto)
);
```

📝 Nota completa con **7 fallos**. El nº 6 es el que más se escapa: un script que se ejecuta sin errores puede estar mal diseñado. Con MySQL **8.0.46**, una FK hacia una columna indexada pero **no única** se acepta con una advertencia (en 8.4 da el 6125); `producto.nombre` no tiene índice, así que el error 1822 se mantiene en ambas versiones †.

### ✏️ Ejercicio 3.3.9 (= 3.3.i) · Casos de soporte

| | Causa | Solución |
|---|---|---|
| a | `categoria` es **padre**: la referencia `producto` | Eliminar primero `producto` (o quitar su FK) y después `categoria` |
| b | Tipo o signo distintos entre FK y PK | Igualarlos (`INT UNSIGNED` en ambas) |
| c | El script no es **reejecutable** | `DROP DATABASE IF EXISTS` al principio (o `DROP TABLE IF EXISTS` en orden inverso) |
| d | `MODIFY COLUMN` redefine toda la columna y no se incluyó `NOT NULL` | Repetirlo con la definición completa; antes, mirar `SHOW CREATE TABLE` |
| e | `cliente` es **padre** de otras tablas | Vaciar antes las tablas hijas con `DELETE`; no desactivar la comprobación sin motivo |
| f | `cliente` no existe cuando se crea `pedido` | Reordenar el script |

### ✏️ Práctica 3.3.10 (= 3.3.j) · *Reverse Engineer*

- **a)** **Tres líneas**: `asignatura → profesor`, `matricula → alumno` y `matricula → asignatura`.
- **b)** PK con una llave; FK con otro icono (un rombo). Los iconos varían con la versión.
- **c)** Deben **coincidir**. Diferencias razonables: el EER muestra **tipos de datos**; las líneas de `matricula` suelen ser **identificativas** (continuas), porque la FK forma parte de la PK.
- **d)** *Model → Relationship Notation → Crow's Foot (IE)*.

### ✏️ Práctica 3.3.11 (= 3.3.k) · Claves foráneas circulares (práctica 210)

1. `empleado` referencia a `departamento` y `departamento` a `empleado`: **ninguna se puede crear primero** si las dos FK van en el `CREATE TABLE`.
2. Se crea `departamento` sin la FK del jefe y se añade al final con `ALTER TABLE`:

```sql
DROP DATABASE IF EXISTS empresa;
CREATE DATABASE empresa DEFAULT CHARACTER SET utf8mb4;
USE empresa;

CREATE TABLE departamento (
  codigo_d      INT UNSIGNED NOT NULL AUTO_INCREMENT,
  nombre        VARCHAR(60)  NOT NULL,
  localizacion  VARCHAR(80),
  id_jefe       INT UNSIGNED NULL,
  PRIMARY KEY (codigo_d)
) ENGINE = InnoDB;

CREATE TABLE empleado (
  id_e             INT UNSIGNED NOT NULL AUTO_INCREMENT,
  dni_e            CHAR(9)      NOT NULL,
  nombre           VARCHAR(100) NOT NULL,
  telefono         VARCHAR(15),
  salario          DECIMAL(10,2),
  id_departamento  INT UNSIGNED NOT NULL,
  PRIMARY KEY (id_e),
  CONSTRAINT fk_empleado_departamento
    FOREIGN KEY (id_departamento) REFERENCES departamento (codigo_d)
) ENGINE = InnoDB;

ALTER TABLE departamento
  ADD CONSTRAINT fk_departamento_jefe
  FOREIGN KEY (id_jefe) REFERENCES empleado (id_e);
```

3. **`departamento.id_jefe` debe admitir `NULL`**: para insertar un empleado hace falta su departamento, y para que el departamento tenga jefe hace falta el empleado. La salida es crear el departamento **sin jefe** y asignarlo después. Aquí el `NULL` es imprescindible y el modelo lo justifica.
4. Datos de prueba: dos departamentos, cuatro empleados y, al final, `UPDATE departamento SET id_jefe = 1 WHERE codigo_d = 1;` (y análogo para el segundo).

📝 El modelo **no impide** que el jefe de Informática sea de Ventas: es un **supuesto semántico** no representable con claves foráneas. Para eliminar estas tablas hay que romper el ciclo (`DROP FOREIGN KEY fk_departamento_jefe`).

### ✏️ Práctica 3.3.12 (= 3.3.l) · Región, provincia y localidad (práctica 209)

```sql
-- Creación: region -> provincia -> localidad -> empleado
-- Eliminación: empleado -> localidad -> provincia -> region
DROP DATABASE IF EXISTS nacimientos;
CREATE DATABASE nacimientos DEFAULT CHARACTER SET utf8mb4;
USE nacimientos;

CREATE TABLE region (
  cod_region  SMALLINT UNSIGNED NOT NULL AUTO_INCREMENT,
  nombre      VARCHAR(50) NOT NULL,
  PRIMARY KEY (cod_region)
);

CREATE TABLE provincia (
  cod_provincia  SMALLINT UNSIGNED NOT NULL AUTO_INCREMENT,
  nombre         VARCHAR(50) NOT NULL,
  cod_region     SMALLINT UNSIGNED NOT NULL,
  PRIMARY KEY (cod_provincia),
  CONSTRAINT fk_provincia_region
    FOREIGN KEY (cod_region) REFERENCES region (cod_region)
);

CREATE TABLE localidad (
  cod_localidad  INT UNSIGNED NOT NULL AUTO_INCREMENT,
  nombre         VARCHAR(80) NOT NULL,
  cod_provincia  SMALLINT UNSIGNED NOT NULL,
  PRIMARY KEY (cod_localidad),
  CONSTRAINT fk_localidad_provincia
    FOREIGN KEY (cod_provincia) REFERENCES provincia (cod_provincia)
);

CREATE TABLE empleado (
  id             INT UNSIGNED NOT NULL AUTO_INCREMENT,
  dni            CHAR(9)      NOT NULL,
  nombre         VARCHAR(100) NOT NULL,
  fecha_nac      DATE,
  telefono       VARCHAR(15),
  salario        DECIMAL(10,2),
  cod_localidad  INT UNSIGNED NOT NULL,
  PRIMARY KEY (id),
  CONSTRAINT fk_empleado_localidad
    FOREIGN KEY (cod_localidad) REFERENCES localidad (cod_localidad)
);

INSERT INTO region (nombre) VALUES ('Galicia');
INSERT INTO provincia (nombre, cod_region) VALUES ('A Coruña', 1), ('Lugo', 1);
INSERT INTO localidad (nombre, cod_provincia) VALUES
  ('A Coruña', 1), ('Santiago de Compostela', 1), ('Viveiro', 2);
INSERT INTO empleado (dni, nombre, fecha_nac, telefono, salario, cod_localidad) VALUES
  ('11111111A', 'Ana Ruiz',   '1990-04-12', '600000001', 2300.00, 1),
  ('22222222B', 'Beto Gil',   '1985-09-30', '600000002', 2100.00, 3),
  ('33333333C', 'Carla Sanz', '1992-01-08', '600000003', 2500.00, 2);

DELETE FROM provincia WHERE cod_provincia = 1;      -- ERROR 1451
```

La cadena es **transitiva** (empleado → localidad → provincia → región): el empleado solo guarda la localidad. Es el mismo razonamiento que la **3FN**.

### ✏️ Práctica 3.3.13 (= 3.3.m) · Proyecto: implementa tu diagrama

**Rúbrica orientativa (10 puntos):**

| Criterio | Puntos |
|---|:-:|
| Script reejecutable (`DROP DATABASE IF EXISTS`…) y sin errores | 1 |
| Orden correcto de creación | 1 |
| Tipos de datos con tabla de decisiones justificadas | 1,5 |
| PK, FK y relaciones completas, incluidos los casos especiales | 2,5 |
| Datos de prueba (3 filas por tabla como mínimo) | 0,5 |
| Tres pruebas de integridad con captura (**1452, 1451 y 1062**) | 1,5 |
| Diagrama EER con *Reverse Engineer* | 1 |
| Nota de cambios respecto al diagrama original | 1 |
| Convenciones de nombres y claridad | 0,5 |

| Práctica | Casos especiales que deben aparecer |
|---|---|
| **212 Alquiler de automóviles** | N:M `reserva`–`coche` con litros de gasolina; reflexiva «avalado por» (con `NULL`); código de cliente distinto del DNI |
| **214 Videoclub** | Entidad débil `ejemplar` con PK compuesta; N:M `actor`–`pelicula` con «principal»; reflexiva de socios; `alquiler` con fechas |
| **216 Banco** | Dos niveles de entidad débil: `cuenta` única por sucursal y `transaccion` única por cuenta; N:M `cliente`–`cuenta` |

💡 **FK compuesta** (caso 216): si la PK de `cuenta` es (`id_sucursal`, `num_cuenta`), la FK desde `transaccion` lleva las dos columnas: `FOREIGN KEY (id_sucursal, num_cuenta) REFERENCES cuenta (id_sucursal, num_cuenta)`.

**Rúbrica de la entrega base (ejercicios 3.3.1 a 3.3.12), 10 puntos:** 3.3.1-3.3.3 (1) · 3.3.4 (2) · 3.3.5 (0,5) · 3.3.6 y 3.3.7 (1,5) · 3.3.8 y 3.3.9 (1,5) · 3.3.10 (0,5) · 3.3.11 y 3.3.12 (2) · orden y limpieza de scripts (1).

## ✏️ Práctica 3.3.a · Caso videoclub: crear las relaciones

*Punto de partida: `bbdd_videoclub` al terminar la práctica 3.2.a (tablas, tipos y PK, sin relaciones).*

**Paso 1 · Relaciones y claves foráneas**

| Relación | Cardinalidad | Tabla con la FK | FK | Referencia |
|---|---|---|---|---|
| Película–Director | **1:N** | `pelicula` | `director` | `director (nombre)` |
| Película–Ejemplar | **1:N** (identificativa) | `ejemplar` | `id_peli` | `pelicula (id)` |
| Actor–Película | **N:M** con `prota` | `actua` | `actor` | `actor (nombre)` |
| | | `actua` | `id_peli` | `pelicula (id)` |
| Socio–Ejemplar | **N:M** con fechas | `alquila` | `dni` | `socio (dni)` |
| | | `alquila` | `id_peli`, `numero` (**compuesta**) | `ejemplar (id_peli, numero)` |
| Socio–Socio | **1:N reflexiva** | `socio` | `avalador` | `socio (dni)` |

- **a)** **7 claves foráneas.** **b)** Solo una es compuesta: la de `alquila` hacia `ejemplar` (la PK de `ejemplar` tiene dos columnas). **c)** `socio.avalador` → `socio.dni`. **d)** `ejemplar`: su PK es (`id_peli`, `numero`) y `numero` solo identifica dentro de cada película.

**Paso 2 · Script de relaciones**

```sql
USE bbdd_videoclub;

ALTER TABLE pelicula ADD CONSTRAINT fk_pelicula_director
  FOREIGN KEY (director) REFERENCES director (nombre);

ALTER TABLE ejemplar ADD CONSTRAINT fk_ejemplar_pelicula
  FOREIGN KEY (id_peli) REFERENCES pelicula (id);

ALTER TABLE actua ADD CONSTRAINT fk_actua_actor
  FOREIGN KEY (actor) REFERENCES actor (nombre);

ALTER TABLE actua ADD CONSTRAINT fk_actua_pelicula
  FOREIGN KEY (id_peli) REFERENCES pelicula (id);

ALTER TABLE alquila ADD CONSTRAINT fk_alquila_socio
  FOREIGN KEY (dni) REFERENCES socio (dni);

ALTER TABLE alquila ADD CONSTRAINT fk_alquila_ejemplar
  FOREIGN KEY (id_peli, numero) REFERENCES ejemplar (id_peli, numero);

ALTER TABLE socio ADD CONSTRAINT fk_socio_avalador
  FOREIGN KEY (avalador) REFERENCES socio (dni);
```

Como las tablas ya existen, el orden de los `ALTER` no importa.

**Paso 3 · Verificación** (la consulta sobre `information_schema.KEY_COLUMN_USAGE` devuelve **8 filas**: 7 restricciones, y la FK compuesta de `alquila` ocupa dos filas):

| TABLE_NAME | CONSTRAINT_NAME | COLUMN_NAME | REFERENCED_TABLE_NAME | REFERENCED_COLUMN_NAME |
|---|---|---|---|---|
| actua | fk_actua_actor | actor | actor | nombre |
| actua | fk_actua_pelicula | id_peli | pelicula | id |
| alquila | fk_alquila_ejemplar | id_peli | ejemplar | id_peli |
| alquila | fk_alquila_ejemplar | numero | ejemplar | numero |
| alquila | fk_alquila_socio | dni | socio | dni |
| ejemplar | fk_ejemplar_pelicula | id_peli | pelicula | id |
| pelicula | fk_pelicula_director | director | director | nombre |
| socio | fk_socio_avalador | avalador | socio | dni |

**Paso 4 · Orden de inserción:** padres antes que hijos: `director` → `pelicula` → `ejemplar`; `actor` → `actua`; `socio` (el avalador antes que el avalado) → `alquila`. El primer socio tiene `avalador = NULL` porque **no hay nadie que pueda avalarlo todavía**: es la excepción inevitable (un supuesto semántico; mismo caso que el jefe de la práctica 210).

**Paso 5 · Errores esperados**

| | Código | Motivo |
|---|---|---|
| a | **1452** | El director no existe |
| b | **1452** | La película 99 no existe |
| c | **1452** | El ejemplar `(1, 5)` no existe: la FK compuesta comprueba la **pareja** |
| d | **1452** | El socio `99999999Z` no existe |
| e | **1452** | El avalador no existe (reflexiva) |
| f | **1451** | El director tiene películas |
| g | **1451** | La película tiene ejemplares (y reparto) |
| h | **1062** | Duplicado en la PK de `alquila` |

**Paso 6 · Diagrama:**

| Relación | Línea | Motivo |
|---|---|---|
| `pelicula` – `director` | Discontinua | La FK no forma parte de la PK |
| `ejemplar` – `pelicula` | **Continua** (identificativa) | `id_peli` forma parte de la PK de `ejemplar`: entidad débil |
| `alquila` – `ejemplar` | **Continua** | Las columnas de la FK están en la PK de `alquila` |
| `socio` – `socio` | Discontinua | `avalador` no es parte de la PK |

**Retos:** (A) con `id INT UNSIGNED` en `pelicula` y `id_peli INT` en `ejemplar`, la FK falla con **3780**; hay que igualar tipo y signo. (B) Orden de creación: `director` → `pelicula` → `ejemplar` → `actor` → `actua` → `socio` → `alquila`; el volcado de Workbench puede crearlas en orden alfabético porque empieza con `SET FOREIGN_KEY_CHECKS = 0;` (y lo restaura al final): útil para volcados, pero un olvido deja la base sin protección. (C) `nombre` como PK de `actor`: dos actores pueden llamarse igual; mejor `id` artificial con `UNIQUE`, o documentar la licencia. PK de `alquila` con `dni`: dos socios pueden alquilar el mismo ejemplar el mismo día; más ajustada: (`id_peli`, `numero`, `fecha_alquiler`). Índices redundantes en `actua` y `ejemplar`.

| Rúbrica (10 puntos) | Puntos |
|---|:-:|
| Tabla del paso 1 y respuestas a-d | 2 |
| Script de relaciones: 7 FK correctas y nombradas | 2 |
| Verificación y respuesta del 3.3 | 1 |
| Orden de inserción justificado y respuesta sobre el `NULL` | 1 |
| Los 8 errores del paso 5 | 2 |
| Diagrama y tabla del paso 6 | 1 |
| Retos A, B y C | 1 |


---

# 3.4 · CA2.4 · Campos clave

### ✏️ Ejercicio 3.4.1 (= 3.4.a) · Verdadero o falso

| | Respuesta | Justificación |
|---|---|---|
| a | **Falso** | Solo una por tabla; si hay varias columnas, forman **una** clave compuesta. |
| b | **Falso** | La clave primaria implica `NOT NULL`. |
| c | **Verdadero** | Dos `NULL` no se consideran iguales. |
| d | **Falso** | El `AUTO_INCREMENT` **no reutiliza** números. |
| e | **Falso** | Lo que no puede repetirse es la **combinación** `(a, b)`. |
| f | **Falso** | Un índice normal solo acelera búsquedas; no restringe. |
| g | **Falso** | InnoDB crea un índice interno oculto. Funciona, pero no controlas la clave. |

### ✏️ Ejercicio 3.4.2 (= 3.4.b) · ¿Clave natural o artificial?

| Candidato | Veredicto | Razonamiento |
|---|---|---|
| a) DNI en `empleado` | **`UNIQUE`** | Existe casi siempre, pero hay extranjeros sin DNI y errores de grabación. PK: `id` artificial. |
| b) Email en `cliente` | **`UNIQUE`** (si es obligatorio) | Cambia con el tiempo. Nunca como PK. |
| c) ISBN en `libro` | **`UNIQUE`** | Los libros sin ISBN dejarían la PK a `NULL`; en `UNIQUE` caben varios `NULL`. |
| d) Matrícula del vehículo | **`UNIQUE`** | Cambia al rematricular; una PK que cambia obliga a actualizar todas las FK. |
| e) EAN-13 en `producto` | **PK natural** o **`UNIQUE`** | Existe siempre y no cambia; la práctica habitual sigue siendo `id` artificial + `UNIQUE`. |
| f) Teléfono en `cliente` | **Descartar** | Cambia, puede compartirse y puede faltar. |
| g) Nombre del país | **`UNIQUE`** | Los nombres cambian y varían por idioma. Un código ISO (`CHAR(2)`) sería una buena clave natural. |

### ✏️ Ejercicio 3.4.3 (= 3.4.c) · Elige la clave primaria

| Tabla | Clave primaria | Tipo |
|---|---|---|
| a) `asistencia` | `(id_alumno, id_clase, fecha)` | Compuesta |
| b) `linea_pedido` | `(id_pedido, id_producto)` | Compuesta |
| c) `aula` | `(id_colegio, num_aula)` | Compuesta (entidad débil) |
| d) `usuario` | `id_usuario` + `UNIQUE` en email | Simple, artificial |
| e) `traduccion` | `(id_libro, idioma)` | Compuesta (entidad débil) |
| f) `reserva` | `(id_cliente, id_mesa, fecha)` | Compuesta |

📝 En (a), (b) y (f) se admite también PK artificial + `UNIQUE` sobre la combinación, si la justifican.

### ✏️ Práctica 3.4.4 (= 3.4.d) · `AUTO_INCREMENT`

| Paso | Resultado |
|---|---|
| Primer `INSERT` (dos filas) | ids **100** y **101**. `LAST_INSERT_ID()` devuelve **100**: el primero generado en esa sentencia |
| a) | ❌ **1062** `Duplicate entry 'ana@x.es' for key 'usuario.uq_usuario_email'`. **Consume el valor 102** |
| b) | Carla recibe el **103** |
| c) | Tras borrar el 100 (Ana), Dani recibe el **104**. No hay reciclaje |
| d) | Eva con **500**; Fran recibe el **501** |
| e) | **No da error ni aviso**: MySQL no permite bajar el contador por debajo del máximo y lo deja en `máximo + 1`. Gala recibe el **502** |

El autonumérico garantiza **unicidad**, no continuidad (el intento fallido consumió el 102).

### ✏️ Práctica 3.4.5 (= 3.4.e) · Claves alternativas con `UNIQUE`

| Nº | Resultado | Motivo |
|:-:|---|---|
| 1 | ✅ | |
| 2 | ✅ | `email` a `NULL` |
| 3 | ✅ | Segundo `NULL`: permitido |
| 4 | ❌ **1062** `… for key 'profesor.uq_profesor_nif'` | NIF repetido |
| 5 | ❌ **1062** `… for key 'profesor.uq_profesor_email'` | `'ANA@CENTRO.ES'` y `'ana@centro.es'` son iguales con la colación `ci` |
| 6 | ❌ **1048** `Column 'nif_p' cannot be null` | La columna es `NOT NULL` |

- Las filas 2 y 3 se aceptan porque `NULL` es «desconocido»: dos `NULL` no son iguales para `UNIQUE`.
- La sorpresa de la fila 5 es la colación insensible a mayúsculas (3.2.7).
- El mensaje del 1062 **incluye el nombre de la restricción**: por eso conviene nombrarlas.
- `SHOW INDEX`: tres índices (`PRIMARY`, `uq_profesor_nif`, `uq_profesor_email`); **los tres son únicos** (`Non_unique = 0`).

### ✏️ Práctica 3.4.6 (= 3.4.f) · Clave compuesta y orden de columnas

| Búsqueda | `type` esperable | `key` | `rows` aprox. |
|---|---|---|---|
| `num_matricula = 500` | `ref` | `PRIMARY` | ≈ 1 |
| `codigo_asignatura = 3` | `ALL` (o `index`) | `NULL` (o `PRIMARY`) | ≈ 999 |
| `curso_escolar = '2025-2026'` | `ALL` (o `index`) | `NULL` (o `PRIMARY`) | ≈ 999 |

📝 En una tabla cuyas columnas son todas de la clave, el servidor puede mostrar `index`. Lo que sí debe verse siempre es la **diferencia en `rows`**: acceso directo (1 fila) frente a recorrido completo (~999). Pruébalo antes en el aula.

- Las búsquedas 2 y 3 **no aprovechan la PK**: la clave está ordenada por `num_matricula` primero y las otras columnas no son el **prefijo izquierdo**.
- `INSERT … VALUES (1, 2, '2025-2026')` ❌ **1062** (con `i = 1` se genera `codigo_asignatura = (1 % 10) + 1 = 2`). `INSERT … VALUES (1, 2, '2026-2027')` ✅: cambia `curso_escolar`, la combinación es nueva.

### ✏️ Práctica 3.4.7 (= 3.4.g) · Índices: antes y después

1. `SHOW INDEX`: solo `PRIMARY`, con tres filas (`Seq_in_index` 1, 2 y 3).
2. Con el índice nuevo, `EXPLAIN` muestra `type = ref`, `key = idx_matricula_asignatura` y `rows ≈ 100`.
3. El `type` pasa de `ALL` (o `index`) a **`ref`**.
4. Crear el mismo índice otra vez: ❌ **1061** `Duplicate key name`.
6. `curso_escolar` tiene uno o dos valores distintos (**baja cardinalidad**): un índice así no filtra; el optimizador lo ignoraría y se pagaría el coste de mantenerlo.

### ✏️ Práctica 3.4.8 (= 3.4.h) · `ALTER TABLE` con claves

| Paso | Resultado | Arreglo |
|---|---|---|
| a | ❌ **1062** `Duplicate entry '2' for key 'contacto.PRIMARY'` | `UPDATE contacto SET id = 3 WHERE nombre = 'Carla';` y repetir |
| b | ❌ **1062** `… '11111111A' for key 'contacto.uq_contacto_nif'` | `UPDATE contacto SET nif = '44444444D' WHERE nombre = 'Dani';` y repetir |
| c | ✅ | Dos `NULL` permitidos |
| d | ❌ **1068** `Multiple primary key defined` | Ya hay una PK en `id` |
| e | ✅ | `id` ya es clave, así que admite `AUTO_INCREMENT` (contador en 6) |
| f | ❌ **1075** | Hay una columna autonumérica que dejaría de ser clave |
| g | ✅ | |

Solución del paso f:

```sql
ALTER TABLE claves.contacto MODIFY id INT UNSIGNED NOT NULL;
ALTER TABLE claves.contacto DROP PRIMARY KEY;
-- o en una sola sentencia
ALTER TABLE claves.contacto MODIFY id INT UNSIGNED NOT NULL, DROP PRIMARY KEY;
```

📝 Los `UPDATE` de los pasos a y b necesitan `SET SQL_SAFE_UPDATES = 0;` en la sesión (en una tabla sin claves *Safe Updates* los rechaza, 1175): es el **punto del ejercicio**. Reflexión: sin PK no se identifica una fila con seguridad; conviene definir la clave desde el `CREATE TABLE`.

### ✏️ Práctica 3.4.9 (= 3.4.i) · Completar las claves de `escuela`

```sql
USE escuela;

ALTER TABLE profesor   ADD UNIQUE KEY uq_profesor_nif      (nif_p);
ALTER TABLE asignatura ADD UNIQUE KEY uq_asignatura_nombre (nombre);
CREATE INDEX idx_alumno_nombre ON alumno (nombre);

SHOW INDEX FROM profesor;
SHOW INDEX FROM asignatura;
SHOW INDEX FROM alumno;
SHOW INDEX FROM matricula;

INSERT INTO profesor (nif_p, nombre) VALUES ('12345678A', 'Otra persona');   -- 1062
INSERT INTO asignatura (nombre, id_profesor) VALUES ('Álgebra', 1);          -- 1062
EXPLAIN SELECT * FROM alumno WHERE nombre = 'Ana Rodríguez';                 -- key: idx_alumno_nombre
```

**Punto 4** (índice sobre `curso_escolar`): respuesta abierta. *Sí* si hay mucho histórico y se consulta un curso concreto; *no* si casi todo es del curso actual o la tabla es pequeña. Mejor respuesta: **medir con `EXPLAIN`**.

### ✏️ Ejercicio 3.4.10 (= 3.4.j) · Errores de claves

| Código | Sentencia que lo provoca | Causa y solución |
|---|---|---|
| **1062** | `INSERT INTO claves.usuario (email) VALUES ('ana@x.es');` repetido | Valor duplicado en clave única |
| **1068** | `CREATE TABLE t (a INT PRIMARY KEY, b INT PRIMARY KEY);` | Dos PK: una sola `PRIMARY KEY (a, b)` |
| **1075** | `CREATE TABLE t (a INT AUTO_INCREMENT, b INT);` | Autonumérico que no es clave: añadir `PRIMARY KEY (a)` |
| **1061** | Ejecutar dos veces `CREATE INDEX idx_alumno_nombre ON alumno (nombre);` | Nombre de índice repetido |
| **1091** | `ALTER TABLE alumno DROP INDEX uq_xx;` | El índice no existe: mirar el nombre con `SHOW INDEX` |
| **1553** | `ALTER TABLE matricula DROP INDEX fk_matricula_asignatura;` | El índice sostiene una FK: eliminar antes la FK o crear otro índice que la cubra |

### ✏️ Ejercicio 3.4.11 (= 3.4.k) · Diseño de claves con fallos

| Nº | Problema |
|:-:|---|
| 1 | `usuario.email` como PK: cambia con el tiempo |
| 2 | `telefono INT` |
| 3 | `nombre` admite `NULL` |
| 4 | `publicacion.id` es `AUTO_INCREMENT` sin ser clave (**1075**) |
| 5 | `INT` con signo en un identificador |
| 6 | `publicacion.autor VARCHAR(100)`: guarda el email como texto en vez de una relación |
| 7 | Falta la FK `publicacion → usuario` |
| 8 | `seguidor` con **dos `PRIMARY KEY`** (**1068**) |
| 9 | Columnas `INT UNSIGNED` de `seguidor` que apuntarían a `usuario.email` (`VARCHAR`): tipos incompatibles |
| 10 | Faltan las dos FK de `seguidor` hacia `usuario` |

```sql
CREATE TABLE usuario (
  id_usuario  INT UNSIGNED NOT NULL AUTO_INCREMENT,
  email       VARCHAR(100) NOT NULL,
  nombre      VARCHAR(60)  NOT NULL,
  telefono    VARCHAR(15),
  PRIMARY KEY (id_usuario),
  UNIQUE KEY uq_usuario_email (email)
);

CREATE TABLE publicacion (
  id_publicacion  INT UNSIGNED NOT NULL AUTO_INCREMENT,
  id_autor        INT UNSIGNED NOT NULL,
  texto           TEXT NOT NULL,
  PRIMARY KEY (id_publicacion),
  CONSTRAINT fk_publicacion_usuario
    FOREIGN KEY (id_autor) REFERENCES usuario (id_usuario)
);

CREATE TABLE seguidor (
  id_seguidor  INT UNSIGNED NOT NULL,
  id_seguido   INT UNSIGNED NOT NULL,
  PRIMARY KEY (id_seguidor, id_seguido),
  CONSTRAINT fk_seguidor_seguidor
    FOREIGN KEY (id_seguidor) REFERENCES usuario (id_usuario),
  CONSTRAINT fk_seguidor_seguido
    FOREIGN KEY (id_seguido) REFERENCES usuario (id_usuario)
);
```

Nota completa con **8 problemas**. Extra: `seguidor` es una N:M **reflexiva** y haría falta un `CHECK` para que nadie se siga a sí mismo (3.5; ojo con el conflicto `CHECK` / acciones referenciales).

### ✏️ Ejercicio 3.4.12 (= 3.4.l) · Casos de soporte

| | Causa | Solución |
|---|---|---|
| a | PK natural no única (el nombre) | PK artificial `id_alumno`; el nombre queda como atributo |
| b | `AUTO_INCREMENT` no garantiza continuidad (huecos por fallos y *rollbacks*) | Gestionar la numeración legal aparte: tabla de contadores actualizada dentro de una transacción |
| c | Falta un índice en la columna por la que se busca | `INDEX` y verificar con `EXPLAIN`; con FK declarada el índice ya existe |
| d | El índice sostiene una FK | Eliminar antes la FK, o crear otro índice que la cubra |
| e | Colación `ci` | Es lo esperado. Para distinguir: `MODIFY nombre_usuario VARCHAR(30) COLLATE utf8mb4_0900_as_cs NOT NULL` |
| f | No hay PK | `ALTER TABLE t ADD COLUMN id INT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY FIRST;` y borrar una fila por `id` |

### ✏️ Práctica 3.4.13 (= 3.4.m) · Gimnasio: elige tú las claves

```sql
DROP DATABASE IF EXISTS gimnasio;
CREATE DATABASE gimnasio DEFAULT CHARACTER SET utf8mb4;
USE gimnasio;

CREATE TABLE socio (
  id_socio    INT UNSIGNED NOT NULL AUTO_INCREMENT,
  dni         CHAR(9)      NOT NULL,
  nombre      VARCHAR(100) NOT NULL,
  email       VARCHAR(100) NULL,
  fecha_alta  DATE         NOT NULL,
  PRIMARY KEY (id_socio),
  UNIQUE KEY uq_socio_dni   (dni),
  UNIQUE KEY uq_socio_email (email)
) ENGINE = InnoDB;

CREATE TABLE monitor (
  id_monitor    INT UNSIGNED NOT NULL AUTO_INCREMENT,
  dni           CHAR(9)      NOT NULL,
  nombre        VARCHAR(100) NOT NULL,
  especialidad  VARCHAR(60),
  PRIMARY KEY (id_monitor),
  UNIQUE KEY uq_monitor_dni (dni)
) ENGINE = InnoDB;

CREATE TABLE clase (
  id_clase    INT UNSIGNED     NOT NULL AUTO_INCREMENT,
  nombre      VARCHAR(60)      NOT NULL,
  dia_semana  TINYINT UNSIGNED NOT NULL,        -- 1 = lunes ... 7 = domingo
  hora        TIME             NOT NULL,
  aforo       TINYINT UNSIGNED NOT NULL,
  id_monitor  INT UNSIGNED     NOT NULL,
  PRIMARY KEY (id_clase),
  UNIQUE KEY uq_clase_monitor_horario (id_monitor, dia_semana, hora),
  CONSTRAINT fk_clase_monitor
    FOREIGN KEY (id_monitor) REFERENCES monitor (id_monitor)
) ENGINE = InnoDB;

CREATE TABLE reserva (
  id_socio  INT UNSIGNED NOT NULL,
  id_clase  INT UNSIGNED NOT NULL,
  fecha     DATE         NOT NULL,
  asistio   BOOLEAN      NOT NULL DEFAULT FALSE,
  PRIMARY KEY (id_socio, id_clase, fecha),
  KEY idx_reserva_fecha (fecha),
  CONSTRAINT fk_reserva_socio
    FOREIGN KEY (id_socio) REFERENCES socio (id_socio),
  CONSTRAINT fk_reserva_clase
    FOREIGN KEY (id_clase) REFERENCES clase (id_clase)
) ENGINE = InnoDB;
```

| Tabla | PK | Tipo | Claves alternativas | Justificación |
|---|---|---|---|---|
| `socio` | `id_socio` | Artificial | `dni`, `email` (nullable) | Datos del mundo real que pueden cambiar o faltar |
| `monitor` | `id_monitor` | Artificial | `dni` | Ídem |
| `clase` | `id_clase` | Artificial | `(id_monitor, dia_semana, hora)` | La regla 4 se garantiza con la `UNIQUE` compuesta |
| `reserva` | `(id_socio, id_clase, fecha)` | Compuesta | — | La regla 5 es **exactamente** la definición de la PK |

La `UNIQUE (id_monitor, dia_semana, hora)` empieza por `id_monitor`, así que ya sirve de índice para la FK hacia `monitor`. En `reserva`, la FK de `id_clase` sí necesita índice propio (lo crea el servidor).

| Regla | Prueba | Error |
|---|---|---|
| 1 | Dos socios con el mismo DNI | **1062** `… for key 'socio.uq_socio_dni'` |
| 4 | Dos clases del mismo monitor, día y hora | **1062** `… for key 'clase.uq_clase_monitor_horario'` |
| 5 | La misma reserva dos veces | **1062** `… for key 'reserva.PRIMARY'` |
| Integridad | Reserva de un socio inexistente | **1452** |
| 6 | `EXPLAIN SELECT * FROM reserva WHERE fecha = '2026-11-10';` | `key = idx_reserva_fecha` |

📝 Con tres o cuatro filas el optimizador puede preferir recorrer toda la tabla (`ALL`): genera unos cientos de filas o usa `FORCE INDEX (idx_reserva_fecha)` para comprobar que el índice es utilizable. Se admite una PK artificial (`id_reserva`) con la combinación como `UNIQUE`, si la justifican.

### ✏️ Práctica 3.4.14 (= 3.4.n) · Reto: entidad débil y FK compuesta (videoclub)

```sql
DROP DATABASE IF EXISTS videoclub;
CREATE DATABASE videoclub DEFAULT CHARACTER SET utf8mb4;
USE videoclub;

CREATE TABLE pelicula (
  id_pelicula  INT UNSIGNED NOT NULL AUTO_INCREMENT,
  titulo       VARCHAR(125) NOT NULL,
  anio         YEAR,
  PRIMARY KEY (id_pelicula)
) ENGINE = InnoDB;

CREATE TABLE ejemplar (
  id_pelicula          INT UNSIGNED      NOT NULL,
  num_ejemplar         SMALLINT UNSIGNED NOT NULL,
  estado_conservacion  VARCHAR(45),
  PRIMARY KEY (id_pelicula, num_ejemplar),
  CONSTRAINT fk_ejemplar_pelicula
    FOREIGN KEY (id_pelicula) REFERENCES pelicula (id_pelicula)
) ENGINE = InnoDB;

CREATE TABLE socio (
  id_socio  INT UNSIGNED NOT NULL AUTO_INCREMENT,
  dni       CHAR(9)      NOT NULL,
  nombre    VARCHAR(100) NOT NULL,
  PRIMARY KEY (id_socio),
  UNIQUE KEY uq_socio_dni (dni)
) ENGINE = InnoDB;

CREATE TABLE alquiler (
  id_pelicula       INT UNSIGNED      NOT NULL,
  num_ejemplar      SMALLINT UNSIGNED NOT NULL,
  fecha_inicio      DATE              NOT NULL,
  id_socio          INT UNSIGNED      NOT NULL,
  fecha_devolucion  DATE,
  PRIMARY KEY (id_pelicula, num_ejemplar, fecha_inicio),
  CONSTRAINT fk_alquiler_ejemplar
    FOREIGN KEY (id_pelicula, num_ejemplar)
    REFERENCES ejemplar (id_pelicula, num_ejemplar),
  CONSTRAINT fk_alquiler_socio
    FOREIGN KEY (id_socio) REFERENCES socio (id_socio)
) ENGINE = InnoDB;
```

- **PK de `alquiler`: `(id_pelicula, num_ejemplar, fecha_inicio)`.** Un ejemplar concreto solo puede alquilarse una vez en una fecha de inicio dada; `fecha_inicio` permite alquilarlo otra vez en otra fecha. **El socio no entra en la clave**: si entrara, dos socios podrían alquilar el mismo ejemplar el mismo día. Se acepta una PK artificial con `UNIQUE` sobre esa combinación. Limitación: no impide alquilar un ejemplar antes de devolverlo (solape de fechas): supuesto semántico.
- **Pruebas:** alquilar un ejemplar inexistente `(1, 99)` → **1452** (la FK compuesta comprueba la pareja); repetir el alquiler (mismo ejemplar y `fecha_inicio`, aunque sea otro socio) → **1062** `… for key 'alquiler.PRIMARY'`; borrar una película con ejemplares → **1451**.
- **Tipos incompatibles:** declarar `num_ejemplar INT` (con signo) en `alquiler` mientras `ejemplar.num_ejemplar` es `SMALLINT UNSIGNED` da **3780**. Si se intenta con un `MODIFY` sobre una columna ya referenciada, pueden aparecer otros errores (p. ej. 1832 †): pruébalo antes.
- El diagrama EER dibuja la FK compuesta como una sola línea y como identificativa (continua).

| Rúbrica de la entrega del 3.4 (10 puntos) | Puntos |
|---|:-:|
| 3.4.1 a 3.4.3 | 1,5 |
| 3.4.4 a 3.4.8 (resultados y capturas) | 3 |
| 3.4.9 | 1 |
| 3.4.10 a 3.4.12 | 2 |
| 3.4.13 (script, tabla de decisiones y pruebas) | 2,5 |
| 3.4.14 (reto, opcional) | +1 |


---

# 3.5 · CA2.5 · Restricciones

### ✏️ Ejercicio 3.5.a · Verdadero o falso

| | Respuesta | Justificación |
|---|---|---|
| 1 | **Falso** | Devuelve `NULL` (desconocido). Para comparar con un nulo se usa `IS NULL`. |
| 2 | **Falso** | La condición con `NULL` es *desconocida* y el `CHECK` solo rechaza lo **falso**. Hace falta `NOT NULL`. |
| 3 | **Verdadero** | En InnoDB, `NO ACTION` y `RESTRICT` rechazan la operación de forma inmediata. |
| 4 | **Falso** | La clave foránea **falla al crearse**: `SET NULL` escribiría `NULL` en una columna que no lo admite. |
| 5 | **Verdadero** | Y en cascada: si los hijos tienen hijos con `CASCADE`, también se borran. |
| 6 | **Falso** | No se admiten subconsultas ni columnas de otras tablas. |
| 7 | **Falso** | Eso ocurría **antes de MySQL 8.0.16**. En 8.0.16 y posteriores se aplican y producen el error 3819. |
| 8 | **Verdadero** | Omitir la cláusula equivale a `RESTRICT`. |

### ✏️ Ejercicio 3.5.b · Tipo de integridad

| Regla | Tipo | Herramienta |
|---|---|---|
| 1. Un DNI por socio | De entidad | `UNIQUE` (o `PRIMARY KEY`) |
| 2. Director que exista | Referencial | `FOREIGN KEY` (más `NOT NULL`, porque es obligatorio) |
| 3. Nota entre 0 y 10 | De dominio | `CHECK (nota BETWEEN 0 AND 10)` sobre un tipo numérico |
| 4. Máximo 3 películas sin devolver | Definida por el usuario | No cabe en un `CHECK` (hay que contar otras filas): disparador o aplicación |
| 5. Estado 'Nuevo' por defecto | De dominio | `DEFAULT 'Nuevo'` |
| 6. Cada película tiene título | De dominio | `NOT NULL` |

### ✏️ Ejercicio 3.5.c · Elige la acción referencial

| Clave foránea | `ON DELETE` | `ON UPDATE` | Justificación |
|---|---|---|---|
| 1. `linea_pedido` → `pedido` | **CASCADE** | RESTRICT | Las líneas son parte del pedido |
| 2. `pedido` → `cliente` | **RESTRICT** | RESTRICT | Hay que conservar las facturas (mejor aún: **borrado lógico**) |
| 3. `empleado.id_jefe` → `empleado` | **SET NULL** | RESTRICT | Relación opcional; con `CASCADE` desaparecería toda la rama |
| 4. `matricula` → `alumno` | **CASCADE** | RESTRICT | La matrícula carece de sentido sin el alumno (se admite `RESTRICT` si lo justifican por el histórico académico) |
| 5. `producto` → `categoria` | **RESTRICT** | CASCADE o RESTRICT | Una categoría con productos no debe desaparecer |
| 6. `aula` → `colegio` | **CASCADE** | RESTRICT | Entidad débil |
| 7. `cliente.dni` (clave natural) | RESTRICT | **CASCADE** | Si se corrige el DNI, el cambio se propaga |

### ✏️ Ejercicio 3.5.d · Interpreta el mensaje de error

| | Causa | Solución | Sentencia que lo provoca |
|---|---|---|---|
| 1 · **1364** | Se omite una columna `NOT NULL` sin `DEFAULT` | Dar un valor o definir el `DEFAULT` | `INSERT INTO persona (apodo) VALUES ('X');` |
| 2 · **1048** | `NULL` explícito en columna `NOT NULL` | Dar un valor real | `INSERT INTO persona (nombre) VALUES (NULL);` |
| 3 · **3819** | Una fila incumple el `CHECK` nombrado | Corregir el dato; el mensaje da la regla | `INSERT INTO producto (nombre, precio) VALUES ('X', -1);` |
| 4 · **1451** | Se borra un padre con hijos y acción `RESTRICT` (o una cascada choca con un `RESTRICT` inferior) | Retirar antes los hijos o replantear la acción | `DELETE FROM director WHERE nombre = 'Steven Spielberg';` |
| 5 · **1452** | Se inserta un hijo cuyo padre no existe | Crear antes el padre | `INSERT INTO ejemplar (id_peli, numero) VALUES (99, 1);` |
| 6 · **1138** | Se hace `NOT NULL` una columna que ya contiene `NULL` | Rellenar los nulos y repetir | `ALTER TABLE persona MODIFY apodo VARCHAR(30) NOT NULL;` |

### ✏️ Ejercicio 3.5.e · Casos de soporte

| | Causa | Solución |
|---|---|---|
| 1 | `ON DELETE CASCADE` en una relación con historial | `RESTRICT` o **borrado lógico**; recuperar desde la copia de seguridad |
| 2 | `precio` admite `NULL` y el `CHECK` deja pasar los `NULL` | `NOT NULL` en la columna |
| 3 | La cascada `pelicula → ejemplar` choca con `alquila → ejemplar` (`RESTRICT`): se deshace todo el `DELETE` | Es el comportamiento deseado para conservar el historial; dar de baja con borrado lógico |
| 4 | `ON DELETE CASCADE` en una relación reflexiva | Cambiar a `SET NULL` (o `RESTRICT`) y documentar la regla |
| 5 | Hay filas existentes que incumplen la regla | Buscarlas (`SELECT … WHERE NOT (nota BETWEEN 0 AND 10)`), corregirlas y repetir; o crear el `CHECK` con `NOT ENFORCED` y activarlo después |
| 6 | **Tienes razón tú.** El tutorial está desfasado | Hasta MySQL 8.0.16 los `CHECK` se aceptaban pero se ignoraban |

### ✏️ Ejercicio 3.5.f · Un diseño con fallos

| Nº | Problema | ¿Error? | Corrección |
|:-:|---|:-:|---|
| 1 | `cliente.nombre` admite `NULL` | No | `NOT NULL` |
| 2 | `CHECK (email LIKE '%@%')` débil y sin nombre; email no `UNIQUE` | No | Nombrar la regla, mejorar la condición y añadir `UNIQUE` |
| 3 | `precio` admite `NULL`; el `CHECK` lo deja pasar; `> 0` impide productos gratuitos | No | `NOT NULL` y `>= 0` |
| 4 | `stock … DEFAULT -1` sin `CHECK` | No | `DEFAULT 0` y `CHECK (stock >= 0)` |
| 5 | `alta DATE … DEFAULT NOW()` | **Sí** (1067) | `DEFAULT (CURRENT_DATE)` |
| 6 | `CHECK (fecha_pedido <= NOW())`: función no determinista | **Sí** | Quitarlo (aplicación o disparador); documentarlo |
| 7 | `CHECK (fecha_entrega > fecha_pedido)` no admite entrega el mismo día | No | `>=` |
| 8 | `ON DELETE SET NULL` sobre `id_cliente`, que es `NOT NULL` | **Sí** (1830 †) | `RESTRICT`: hay que conservar el historial |
| 9 | `CHECK` con **subconsulta** en `linea_pedido` | **Sí** | Quitarlo; control de stock en un disparador o la aplicación; añadir `CHECK (cantidad > 0)` |
| 10 | `ON DELETE CASCADE` hacia `producto`: borrar un producto elimina líneas de pedidos antiguos | No | `RESTRICT` (o borrado lógico) |
| 11 | Ninguna restricción tiene nombre | No | `chk_…` |

```sql
CREATE TABLE cliente (
  id_cliente  INT UNSIGNED NOT NULL AUTO_INCREMENT,
  nombre      VARCHAR(80)  NOT NULL,
  email       VARCHAR(100) NULL,
  PRIMARY KEY (id_cliente),
  UNIQUE KEY uq_cliente_email (email),
  CONSTRAINT chk_cliente_email CHECK (email IS NULL OR email REGEXP '^[^@]+@[^@]+$')
);

CREATE TABLE producto (
  id_producto  INT UNSIGNED NOT NULL AUTO_INCREMENT,
  nombre       VARCHAR(80)  NOT NULL,
  precio       DECIMAL(8,2) NOT NULL,
  stock        SMALLINT     NOT NULL DEFAULT 0,
  alta         DATE         NOT NULL DEFAULT (CURRENT_DATE),
  PRIMARY KEY (id_producto),
  CONSTRAINT chk_producto_precio CHECK (precio >= 0),
  CONSTRAINT chk_producto_stock  CHECK (stock >= 0)
);

CREATE TABLE pedido (
  id_pedido      INT UNSIGNED NOT NULL AUTO_INCREMENT,
  id_cliente     INT UNSIGNED NOT NULL,
  fecha_pedido   DATE         NOT NULL,
  fecha_entrega  DATE,
  PRIMARY KEY (id_pedido),
  CONSTRAINT chk_pedido_fechas CHECK (fecha_entrega IS NULL OR fecha_entrega >= fecha_pedido),
  CONSTRAINT fk_pedido_cliente FOREIGN KEY (id_cliente)
    REFERENCES cliente (id_cliente) ON DELETE RESTRICT
);

CREATE TABLE linea_pedido (
  id_pedido    INT UNSIGNED      NOT NULL,
  id_producto  INT UNSIGNED      NOT NULL,
  cantidad     SMALLINT UNSIGNED NOT NULL,
  PRIMARY KEY (id_pedido, id_producto),
  CONSTRAINT chk_linea_cantidad CHECK (cantidad > 0),
  CONSTRAINT fk_linea_pedido FOREIGN KEY (id_pedido)
    REFERENCES pedido (id_pedido) ON DELETE CASCADE,
  CONSTRAINT fk_linea_producto FOREIGN KEY (id_producto)
    REFERENCES producto (id_producto) ON DELETE RESTRICT
);
```

Nota completa con **8 problemas**. Los que **dan error** (5, 6, 8 y 9) los detecta cualquiera que ejecute el script; los que **no** (3, 4, 10) distinguen un buen diseño. Mejora opcional: `linea_pedido` debería guardar el **precio de venta** de cada línea.

### ✏️ Ejercicio 3.5.g · Lo que el diseño no puede expresar

| Regla | ¿`CHECK`? | Razón |
|---|:-:|---|
| 1. Aforo entre 1 y 100 | ✅ | `CHECK (aforo BETWEEN 1 AND 100)` |
| 2. No reservar una clase llena | ❌ | Hay que **contar** reservas de otras filas: disparador o aplicación |
| 3. Email con `@` | ✅ | `CHECK (email IS NULL OR email LIKE '%@%')` |
| 4. Máximo 5 reservas por semana | ❌ | Contar filas en un periodo |
| 5. Reserva no anterior a hoy | ❌ | Depende de la fecha actual (`CURDATE()` no es determinista) |
| 6. Fin posterior al inicio | ✅ | `CHECK (hora_fin > hora_inicio)` |
| 7. Un monitor no imparte dos clases a la vez | ❌ (en parte) | `UNIQUE (id_monitor, dia_semana, hora)` evita la **misma hora de inicio**, pero los solapamientos de duración exigen comparar rangos con otras filas |

**Ejemplo de supuesto semántico (regla 2):** «Una clase no admite más reservas que su aforo. El modelo relacional no puede contar reservas existentes; la regla se verificará en la aplicación (con la transacción bloqueando la clase) y, como segunda barrera, en un disparador `BEFORE INSERT` sobre `reserva`.» Se valora que indiquen **dónde** debe comprobarse.

### ✏️ Práctica 3.5.a · `NULL` y `NOT NULL`

| Consulta | Resultado |
|---|---|
| `WHERE apodo = NULL` | **0 filas** |
| `WHERE apodo IS NULL` | **2 filas** (Beto y Carla) |
| `WHERE apodo <> 'Anita'` | **0 filas** |
| `COUNT(*), COUNT(apodo)` | **3** y **1** |
| `NULL = NULL` / `NULL IS NULL` / `1 + NULL` / `NULL AND FALSE` / `NULL OR TRUE` | `NULL` / `1` / `NULL` / `0` / `1` |

Errores: `INSERT (apodo) …` → **1364**; `INSERT (nombre) VALUES (NULL)` → **1048**; `UPDATE … SET nombre = NULL` → **1048**.

**Pregunta 4:** `NULL <> 'Anita'` es *desconocido* y `WHERE` solo devuelve las filas verdaderas. Se escribe `WHERE apodo <> 'Anita' OR apodo IS NULL;` (o `WHERE NOT (apodo <=> 'Anita')`).

### ✏️ Práctica 3.5.b · `DEFAULT`

| Paso | Resultado |
|---|---|
| a | `estado = 'abierto'`, `prioridad = 3`, `creado_en` = ahora, `fecha_alta` = hoy, `fecha_limite = NULL` |
| b | `estado = 'cerrado'`, `prioridad = 1`; el resto, por defecto |
| c | `estado = 'abierto'` (la palabra `DEFAULT` pide el valor por defecto) |
| d | ❌ **1048**: `DEFAULT` solo se aplica cuando la columna se **omite**; un `NULL` escrito es un valor y `estado` es `NOT NULL` |

Paso 4: `ALTER TABLE restricciones.ticket ALTER COLUMN estado SET DEFAULT 'pendiente';` (las filas existentes no cambian). Paso 5: `ALTER TABLE … ADD COLUMN revisado DATE DEFAULT CURRENT_TIMESTAMP;` → **1067**; correcto: `DEFAULT (CURRENT_DATE)`.

### ✏️ Práctica 3.5.c · `CHECK`

*(Con `nombre = 'Producto'` en las pruebas del paso 2, para que el `CHECK` del paso 5 solo falle por `'TV'`.)*

| Nº | Resultado | Restricción |
|:-:|---|---|
| 1 | ✅ | |
| 2 | ❌ **3819** | `chk_producto_precio` |
| 3 | ✅ | `NULL >= 0` es desconocido |
| 4 | ❌ **3819** | `chk_producto_oferta` |
| 5 | ✅ | |
| 6 | ✅ | `5 < NULL` es desconocido: queda una oferta **sin precio** |
| 7 | ❌ **3819** | `producto_chk_1` |

- Paso 3: el `UPDATE … SET precio = -5` también da **3819** (el `CHECK` actúa en `INSERT` y `UPDATE`).
- Paso 4: el `CHECK` sin nombre recibe **`producto_chk_1`** (patrón `tabla_chk_n`).
- Paso 5: con `'TV'` en la tabla, el `ALTER` falla (**3819**); se corrige con `UPDATE … WHERE id = …` y se repite. Alternativa: crear la regla `NOT ENFORCED`, corregir los datos y activarla con `ALTER TABLE … ALTER CHECK chk_producto_nombre ENFORCED;`.
- Paso 6: `chk_x1` (subconsulta) y `chk_x2` (`RAND()`) fallan con un error de expresión no permitida (códigos próximos a 3814 †); `DROP CHECK chk_producto_nombre` elimina la restricción.
- Paso 7: los `NULL` hacen la condición *desconocida* y el `CHECK` solo rechaza lo *falso*. Se evita con **`NOT NULL`** en `precio`.

### ✏️ Práctica 3.5.d · Las acciones referenciales

| Paso | Resultado |
|---|---|
| **a** · Borrar a Carla | ✅ `pedido_restrict` sin cambios; en `pedido_cascade` **desaparece** su pedido; en `pedido_setnull` queda con `id_cliente = NULL` |
| **b** · Borrar a Ana | ❌ **1451**. **No cambia nada** en ninguna tabla |
| **c** · Retirar pedidos y volver a borrar | ✅ En `pedido_cascade` **se borran** los pedidos 1 y 2; en `pedido_setnull` quedan con `NULL` |
| **d** · Cambiar la clave de Beto | ✅ En `pedido_restrict`, su pedido pasa a `id_cliente = 100` por **`ON UPDATE CASCADE`** |

En (b) no se borró nada porque el `DELETE` es **atómico**: `pedido_restrict` tiene hijos de Ana con `RESTRICT`, así que se rechaza la operación completa y se deshace lo propagado a las otras tablas.

Paso 4: crear una FK `ON DELETE SET NULL` sobre una columna `NOT NULL` da **1830 †** (*Column … cannot be NOT NULL: needed in a foreign key constraint … SET NULL*): es contradictorio, porque la acción pretende escribir `NULL` donde está prohibido.

### ✏️ Práctica 3.5.e · Restricciones de dominio en el videoclub

```sql
USE bbdd_videoclub;

ALTER TABLE actor
  ADD CONSTRAINT chk_actor_sexo CHECK (sexo IN ('M','F'));

ALTER TABLE alquila
  ADD CONSTRAINT chk_alquila_fechas
  CHECK (fecha_devolucion IS NULL OR fecha_devolucion >= fecha_alquiler);

ALTER TABLE pelicula
  ADD CONSTRAINT chk_pelicula_fecha_estreno CHECK (fecha_estreno REGEXP '^[0-9]{4}$');

ALTER TABLE ejemplar ALTER COLUMN estado SET DEFAULT 'Nuevo';
ALTER TABLE alquila  ALTER COLUMN fecha_alquiler SET DEFAULT (CURRENT_DATE);
ALTER TABLE actua    ALTER COLUMN prota SET DEFAULT 0;
```

| Prueba | Resultado |
|---|---|
| `INSERT INTO actor VALUES ('Actor X','España','X');` | ❌ **3819** `chk_actor_sexo` |
| `INSERT INTO alquila VALUES ('11111111A',1,1,'2026-11-10','2026-11-05');` | ❌ **3819** `chk_alquila_fechas` |
| `INSERT INTO pelicula (id,titulo,productora,director,fecha_estreno) VALUES (20,'T','P','Steven Spielberg','75');` | ❌ **3819** `chk_pelicula_fecha_estreno` |
| `INSERT INTO ejemplar (id_peli, numero) VALUES (2, 2);` | ✅ `estado = 'Nuevo'` |
| `INSERT INTO alquila (dni, id_peli, numero) VALUES ('11111111A', 2, 2);` | ✅ `fecha_alquiler` = hoy |
| `INSERT INTO actua (actor, id_peli) VALUES ('Nicole Kidman', 3);` | ✅ `prota = 0` |

`DEFAULT 'M'` para `sexo` **inventaría un dato** que nadie ha indicado: es preferible que sea obligatorio sin `DEFAULT` y que falle.

### ✏️ Práctica 3.5.f · Acciones referenciales en el videoclub

```sql
USE bbdd_videoclub;

ALTER TABLE pelicula DROP FOREIGN KEY fk_pelicula_director;
ALTER TABLE pelicula ADD CONSTRAINT fk_pelicula_director
  FOREIGN KEY (director) REFERENCES director (nombre)
  ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE ejemplar DROP FOREIGN KEY fk_ejemplar_pelicula;
ALTER TABLE ejemplar ADD CONSTRAINT fk_ejemplar_pelicula
  FOREIGN KEY (id_peli) REFERENCES pelicula (id)
  ON DELETE CASCADE ON UPDATE CASCADE;

ALTER TABLE actua DROP FOREIGN KEY fk_actua_actor;
ALTER TABLE actua ADD CONSTRAINT fk_actua_actor
  FOREIGN KEY (actor) REFERENCES actor (nombre)
  ON DELETE CASCADE ON UPDATE CASCADE;

ALTER TABLE actua DROP FOREIGN KEY fk_actua_pelicula;
ALTER TABLE actua ADD CONSTRAINT fk_actua_pelicula
  FOREIGN KEY (id_peli) REFERENCES pelicula (id)
  ON DELETE CASCADE ON UPDATE CASCADE;

ALTER TABLE alquila DROP FOREIGN KEY fk_alquila_socio;
ALTER TABLE alquila ADD CONSTRAINT fk_alquila_socio
  FOREIGN KEY (dni) REFERENCES socio (dni)
  ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE alquila DROP FOREIGN KEY fk_alquila_ejemplar;
ALTER TABLE alquila ADD CONSTRAINT fk_alquila_ejemplar
  FOREIGN KEY (id_peli, numero) REFERENCES ejemplar (id_peli, numero)
  ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE socio DROP FOREIGN KEY fk_socio_avalador;
ALTER TABLE socio ADD CONSTRAINT fk_socio_avalador
  FOREIGN KEY (avalador) REFERENCES socio (dni)
  ON DELETE SET NULL ON UPDATE CASCADE;
```

*(Datos de la práctica 3.3.a más los de prueba del enunciado.)*

| Paso | Resultado |
|---|---|
| **a** · Borrar el director de la película de prueba | ❌ **1451** (`RESTRICT`) |
| **b** · Borrar la película de prueba | ✅ Se borra la película y, **en cascada**, sus dos ejemplares y su fila de `actua` |
| **c** · Borrar una película con ejemplares alquilados | ❌ **1451**; se deshace todo |
| **d** · Corregir el nombre de un director | ✅ El nombre cambia y las películas se actualizan por `ON UPDATE CASCADE` |
| **e** · Baja de un socio que avala a otros y no tiene alquileres | ✅ Ana desaparece y **`avalador` pasa a `NULL`** para Beto y Carla |
| **f** · Baja de un socio con alquileres | ❌ **1451** |

- **Paso 5:** el mensaje menciona **`alquila`** y la restricción `fk_alquila_ejemplar`: el `DELETE` sobre `pelicula` cascadea a `ejemplar`, y esos ejemplares están referenciados por `alquila` con `RESTRICT`. Es una **dependencia indirecta**: la restricción de un nivel inferior bloquea la cadena completa.
- **Paso 7:** `ALTER TABLE socio ADD CONSTRAINT chk_socio_avalador CHECK (avalador <> dni);` falla (error de columna usada en una acción referencial; probablemente **3823 †**): la documentación **prohíbe combinar** acciones `ON DELETE`/`ON UPDATE` con un `CHECK` sobre la misma columna. Se admiten las dos opciones justificadas; la recomendada es **conservar `SET NULL`** y documentar «nadie se avala a sí mismo» como supuesto semántico (disparador o aplicación). 📝 Prueba en tu servidor si el conflicto desaparece con `RESTRICT` o `NO ACTION` explícitos: la documentación no lo distingue.

### ✏️ Práctica 3.5.g · Gimnasio: restricciones

```sql
USE gimnasio;

ALTER TABLE clase ADD CONSTRAINT chk_clase_aforo CHECK (aforo BETWEEN 1 AND 100);
ALTER TABLE clase ADD CONSTRAINT chk_clase_dia   CHECK (dia_semana BETWEEN 1 AND 7);
ALTER TABLE clase ADD CONSTRAINT chk_clase_hora  CHECK (hora BETWEEN '06:00:00' AND '22:00:00');
ALTER TABLE socio ALTER COLUMN fecha_alta SET DEFAULT (CURRENT_DATE);
ALTER TABLE socio ADD CONSTRAINT chk_socio_email CHECK (email IS NULL OR email LIKE '%@%');

-- Regla 6: un monitor con clases no se puede dar de baja
ALTER TABLE clase DROP FOREIGN KEY fk_clase_monitor;
ALTER TABLE clase ADD CONSTRAINT fk_clase_monitor
  FOREIGN KEY (id_monitor) REFERENCES monitor (id_monitor)
  ON DELETE RESTRICT ON UPDATE RESTRICT;

-- Regla 7: baja de un socio = se borran sus reservas
ALTER TABLE reserva DROP FOREIGN KEY fk_reserva_socio;
ALTER TABLE reserva ADD CONSTRAINT fk_reserva_socio
  FOREIGN KEY (id_socio) REFERENCES socio (id_socio)
  ON DELETE CASCADE ON UPDATE RESTRICT;

-- Regla 8 (ver tabla)
ALTER TABLE reserva DROP FOREIGN KEY fk_reserva_clase;
ALTER TABLE reserva ADD CONSTRAINT fk_reserva_clase
  FOREIGN KEY (id_clase) REFERENCES clase (id_clase)
  ON DELETE RESTRICT ON UPDATE RESTRICT;

ALTER TABLE clase ADD COLUMN activa BOOLEAN NOT NULL DEFAULT TRUE;
```

| Regla | Acción | Justificación |
|---|---|---|
| 6 · Baja del monitor | `RESTRICT` | No se deja clases sin monitor ni se borran por arrastre; antes se reasignan sus clases |
| 7 · Baja del socio | `CASCADE` | Las reservas carecen de sentido sin el socio (si se necesitan estadísticas, borrado lógico) |
| 8 · Eliminar una clase | `RESTRICT` **+ borrado lógico** (`activa`) | **Lo que pide la regla no puede hacerse con `ON DELETE`**: `id_clase` forma parte de la PK de `reserva`, así que no admite `SET NULL`, y `CASCADE` destruiría el historial. Se retira la clase con `activa = FALSE` |

Pruebas: aforo 0 o 101 → **3819** `chk_clase_aforo`; `dia_semana = 8` → **3819**; hora `'05:00:00'` → **3819**; email sin `@` → **3819**; borrar monitor con clases → **1451**; borrar socio con reservas → ✅ (se borran también); borrar clase con reservas → **1451**.

### ✏️ Práctica 3.5.h · Proyecto: el videoclub con todas sus restricciones

- **Comprobaciones:** en `TABLE_CONSTRAINTS`, 7 `PRIMARY KEY`, 7 `FOREIGN KEY` y al menos **5 `CHECK`** (los 3 de la práctica 3.5.e y 2 propios).
- **`CHECK` propios:** `CHECK (telefono IS NULL OR telefono REGEXP '^[0-9]{9}$')`; `CHECK (estado IN ('Nuevo','Bueno','Deteriorado'))`.

| Supuesto semántico | ¿Por qué no se implanta? | Dónde comprobarlo |
|---|---|---|
| Nadie se avala a sí mismo | Conflicto `CHECK` / `SET NULL` | Disparador o aplicación |
| Máximo de películas sin devolver | Hay que **contar** alquileres de otras filas | Aplicación o disparador |
| Un ejemplar no se alquila si no se ha devuelto | Compara con otras filas (solape de fechas) | Disparador |
| La fecha de alquiler no puede ser futura | `NOW()`/`CURDATE()` no son deterministas | Aplicación |
| El avalador debe llevar cierto tiempo como socio | Necesita otra tabla y una fecha de alta | Disparador o aplicación |

| Rúbrica 3.5.h (10 puntos) | Puntos |
|---|:-:|
| Script reejecutable y orden correcto | 1,5 |
| Acciones referenciales justificadas | 2 |
| `CHECK` y `DEFAULT` con sentido | 2 |
| Comprobaciones con `information_schema` | 1 |
| Batería de pruebas (error por restricción y por acción) | 2 |
| Supuestos semánticos (≥ 3) | 1 |
| Diagrama EER actualizado | 0,5 |

| Rúbrica de la entrega del 3.5 (10 puntos) | Puntos |
|---|:-:|
| Ejercicios 3.5.a a 3.5.g | 3 |
| Prácticas 3.5.a a 3.5.d | 2,5 |
| Prácticas 3.5.e y 3.5.f | 2 |
| Práctica 3.5.g | 1 |
| Práctica 3.5.h | 1,5 |


---

# 3.6 · CA2.6 · Vistas

*Todas las vistas son de una sola tabla. Datos de partida: `videoclub_datos_3_6.sql` (director 5 · pelicula 6 · ejemplar 8 · actor 7 · actua 8 · socio 5 · alquila 8).*

### ✏️ Ejercicio 3.6.a · Verdadero o falso

| | Respuesta | Justificación |
|---|---|---|
| 1 | **Falso** | Guarda **la consulta**, no los datos. |
| 2 | **Verdadero** | Cada consulta a la vista ejecuta su `SELECT` sobre el estado actual. |
| 3 | **Falso** | Comparten espacio de nombres: error 1050. |
| 4 | **Verdadero** | Error 1369 si la fila no cumple el `WHERE` de la vista. |
| 5 | **Falso** | El `*` se **expande al crear** la vista. |
| 6 | **Falso** | Solo elimina la definición; los datos de la tabla quedan intactos. |
| 7 | **Verdadero** | Aunque conviene no anidar muchos niveles. |
| 8 | **Falso** | Si la consulta que usa la vista impone su propio orden, el de la vista se ignora. |
| 9 | **Falso** | Si el usuario tiene `SELECT` sobre la **tabla**, puede leerla directamente. |
| 10 | **Falso** | Por defecto se ejecuta con los privilegios de **su creador** (`SQL SECURITY DEFINER`). |

### ✏️ Ejercicio 3.6.b · ¿Vista, tabla o consulta suelta?

| | Elección | Razón |
|---|---|---|
| 1 | **Consulta suelta** | No se reutiliza |
| 2 | **Vista** | La definición vive en un único sitio |
| 3 | **Tabla** (copia) | Una vista refleja siempre el estado **actual**: no congela nada |
| 4 | **Vista** + privilegios (3.7) | Muestra solo las columnas permitidas |
| 5 | **No resuelve el problema** | Una vista no es materializada: la solución está en los **índices** (3.4) o en reescribir la consulta |
| 6 | **Vista de compatibilidad** | `CREATE VIEW actores AS SELECT nombre, nacionalidad, sexo FROM actor;` |

### ✏️ Ejercicio 3.6.c · ¿Qué ve el usuario?

| Vista | Columnas | Filas |
|---|---|---|
| `v1` | `id_peli`, `numero` | **(2, 1)** y **(4, 1)** |
| `v2` | `ejemplar`, `estado` | **(2, Deteriorado)** y **(1, Bueno)** |
| `v3` | `id_peli`, `numero` | **(1, 1)**, **(1, 2)** y **(3, 1)** |
| `v4` | `id_peli`, `numero` | **(1, 2)** y **(4, 2)** |

- **Falta en `v3`:** la fila **(4, 2)**: su `estado` es `NULL` y `NULL <> 'Nuevo'` es *desconocido*. Se incluiría con `WHERE estado <> 'Nuevo' OR estado IS NULL`.
- **Efecto del `UPDATE`:** `v1` **gana** la fila (3, 1) (quedan 3 filas) y `v3` la **pierde** (quedan 2). La vista refleja el estado actual sin intervención.
- **Columna nueva:** ninguna de las dos formas mostraría `ubicacion`: con `SELECT *` el `*` se expande al crear la vista, y la otra lista las columnas por nombre. Conclusión: **evitar `SELECT *`**.

### ✏️ Ejercicio 3.6.d · ¿Es actualizable?

| Nº | `UPDATE` | `INSERT` | `DELETE` | Justificación |
|:-:|:-:|:-:|:-:|---|
| 1 | ✅ | ✅ | ✅ | Una tabla y columnas simples; incluye las obligatorias |
| 2 | ✅ | ❌ | ✅ (†) | `INSERT` falla: faltan `id`, `productora` y `director`, obligatorias sin valor por defecto (1423 †). *Safe Updates* exigiría filtrar por una clave que la vista no incluye |
| 3 | ✅ | ✅ | ✅ | `dni` es la clave y las demás columnas admiten `NULL` |
| 4 | ✅ | ❌ | ✅ | `INSERT` falla por `productora` y `director`. `WITH CHECK OPTION` solo actúa si la fila deja de cumplir `nacionalidad = 'España'` |
| 5 | ✅ | ❌ | ✅ (†) | `INSERT` falla: falta `id_peli` (parte de la clave) |

Que una vista sea «actualizable» no significa que **toda** operación funcione: hay que incluir las columnas obligatorias sin valor por defecto.

### ✏️ Ejercicio 3.6.e · Casos de soporte

| | Causa | Solución |
|---|---|---|
| 1 | La vista guarda los **nombres** de columna; al renombrar una queda inválida | `CREATE OR REPLACE VIEW`; antes de renombrar, buscar las vistas afectadas |
| 2 | Dos columnas con el mismo nombre en la `SELECT` | Alias distintos (`nacionalidad AS nacionalidad_director`) |
| 3 | La vista no tiene `WITH CHECK OPTION` | Añadirlo |
| 4 | El `SELECT *` se expandió al crear la vista | Recrearla y evitar `*` |
| 5 | Tiene permiso directo sobre `socio` | Retirarlo y conceder solo sobre la vista (3.7) |
| 6 | El orden de una vista no se garantiza | Ordenar siempre en la consulta final |
| 7 | Vistas y tablas comparten espacio de nombres | Prefijo `v_` |
| 8 | La vista no incluye columnas obligatorias | Incluirlas o insertar en la tabla |

### ✏️ Ejercicio 3.6.f · Vistas como capa de seguridad

| Perfil | Vista(s) | Columnas y filas | Escritura |
|---|---|---|:-:|
| **Recepción** | `v_alquileres_sin_devolver`, `v_socio_basico` | Alquileres sin devolver; socios (`dni`, `nombre`). **Sin dirección ni teléfono** | Solo lectura |
| **Dirección** | `v_catalogo` | Todas las películas | ❌ |
| **Proveedor externo** | `v_catalogo`, `v_ejemplares_buen_estado` | Películas y estado de ejemplares, sin datos de socios | ❌ |
| **Auditoría** | `v_historial_alquileres` | Todas las filas de `alquila` | ❌ |

1. Si recepción tiene `SELECT` sobre `socio`, puede consultar la **tabla** y ver dirección y teléfono: la vista no es barrera.
2. En el 3.7, conceder `SELECT` **solo sobre las vistas** y no sobre las tablas.
3. `alquila` contiene `dni`, un dato personal (RGPD/LOPDGDD). Dos decisiones razonables: dárselo a auditoría justificándolo por **minimización** (solo a quien lo necesita, con trazabilidad), u **ocultarlo** si solo interesan fechas y títulos (opción más prudente).

### ✏️ Ejercicio 3.6.g · Un script de vistas con fallos

| Nº | Problema |
|:-:|---|
| 1 | `peliculas` no lleva el prefijo `v_` |
| 2 | `SELECT *` en `peliculas` |
| 3 | `ORDER BY` dentro de la vista |
| 4 | `v_alquileres` es un nombre ambiguo (son los **pendientes**) |
| 5 | `v_peliculas_espanolas` se usará para altas pero **no tiene `WITH CHECK OPTION`** |
| 6 | La misma vista **no incluye las columnas obligatorias** (`productora`, `director`): el `INSERT` falla (1423 †) |
| 7 | `v_directores`: alias duplicado `nombre` (**1060**) |
| 8 | `v_ejemplares_disponibles` usa `SELECT *` |
| 9 | Su nombre promete «disponibles», pero solo conoce el **estado físico**, no si está alquilado: se renombra `v_ejemplares_buen_estado` |
| 10 | `OR` entre estados: más claro con `IN ('Nuevo','Bueno')` |
| 11 | `v_socio_publico` incluye `telefono`, contra su propósito |

```sql
CREATE VIEW v_catalogo AS
SELECT id, titulo, fecha_estreno AS anio, productora, director
FROM pelicula;

CREATE VIEW v_alquileres_sin_devolver AS
SELECT dni, id_peli, numero AS ejemplar, fecha_alquiler
FROM alquila
WHERE fecha_devolucion IS NULL;

CREATE VIEW v_peliculas_espanolas AS
SELECT id, titulo, productora, nacionalidad, fecha_estreno AS anio, director
FROM pelicula
WHERE nacionalidad = 'España'
WITH CHECK OPTION;

CREATE VIEW v_directores AS
SELECT nombre, nacionalidad AS nacionalidad_director
FROM director;

CREATE VIEW v_ejemplares_buen_estado AS
SELECT id_peli, numero, estado
FROM ejemplar
WHERE estado IN ('Nuevo', 'Bueno');

CREATE VIEW v_socio_publico AS
SELECT dni, nombre
FROM socio;
```

Nota completa con **8 problemas**. El nº 9 distingue un buen diseño: el **nombre** de una vista es un contrato con quien la usa.

### ✏️ Práctica 3.6.a · Datos de partida y primeras consultas

```sql
SELECT * FROM pelicula WHERE nacionalidad = 'España';                    -- 1) 4 filas
SELECT * FROM pelicula WHERE fecha_estreno >= '2000';                    -- 2) 4 filas
SELECT * FROM alquila WHERE fecha_devolucion IS NULL;                    -- 3) 5 filas
SELECT * FROM socio WHERE avalador IS NULL;                              -- 4) 1 fila (Ana)
SELECT * FROM ejemplar WHERE estado IN ('Nuevo', 'Bueno');               -- 5) 7 filas
SELECT * FROM actor WHERE nacionalidad = 'España';                       -- 6) 4 filas
SELECT titulo FROM pelicula
ORDER BY fecha_estreno DESC, titulo LIMIT 3;                             -- 7) 3 filas
SELECT * FROM alquila WHERE dni = '22222222B';                           -- 8) 2 filas
```

Consulta 7: *El laberinto del fauno*, *Volver*, *Mar adentro* (2006, 2006 y 2004; en el empate desempata el título).

### ✏️ Práctica 3.6.b · Crear las vistas básicas

```sql
CREATE VIEW v_catalogo AS
SELECT id, titulo, fecha_estreno AS anio, productora, director FROM pelicula;

CREATE VIEW v_peliculas_espanolas AS
SELECT id, titulo, fecha_estreno AS anio, director
FROM pelicula WHERE nacionalidad = 'España';

CREATE VIEW v_peliculas_recientes AS
SELECT id, titulo, fecha_estreno AS anio
FROM pelicula WHERE fecha_estreno >= '2000'
ORDER BY fecha_estreno DESC;

CREATE VIEW v_alquileres_sin_devolver AS
SELECT dni, id_peli, numero AS ejemplar, fecha_alquiler
FROM alquila WHERE fecha_devolucion IS NULL;

CREATE VIEW v_ejemplares_buen_estado AS
SELECT id_peli, numero, estado
FROM ejemplar WHERE estado IN ('Nuevo', 'Bueno');

CREATE VIEW v_actores_espanoles AS
SELECT nombre, sexo FROM actor WHERE nacionalidad = 'España';
```

| Vista | Filas esperadas |
|---|:-:|
| `v_catalogo` | 6 |
| `v_peliculas_espanolas` | 4 |
| `v_peliculas_recientes` | 4 |
| `v_alquileres_sin_devolver` | 5 |
| `v_ejemplares_buen_estado` | 7 |
| `v_actores_espanoles` | 4 |

`SHOW CREATE VIEW`: el servidor **reescribe** la definición (nombres calificados, comillas inversas, `ALGORITHM=UNDEFINED`, `DEFINER=` y `SQL SECURITY DEFINER`); no guarda tu texto original.

**Reto:** `CREATE VIEW v_peliculas_espanolas_recientes AS SELECT id, titulo, anio FROM v_peliculas_espanolas WHERE anio >= '2005';` → **2 filas** (*El laberinto del fauno* y *Volver*).

### ✏️ Práctica 3.6.c · Una vista que se rompe

| Paso | Resultado |
|---|---|
| 1 | Ambas devuelven las mismas 6 filas |
| 2 | `v_copia_estrella` **no** muestra `sinopsis`: el `*` se expandió al crear la vista |
| 3 | Ambas fallan con **1356** (referencian `fecha_estreno`, que ya no existe) |
| 4 | `CHECK TABLE v_copia;` devuelve `Msg_type = Error` con el mensaje del 1356 |
| 5 | Reparación: ver abajo |
| 6 | `DROP TABLE` funciona (MySQL permite eliminar una tabla con vistas dependientes); las vistas siguen existiendo y fallan con **1356** |
| 7 | `DROP VIEW v_copia, v_copia_estrella;` |

```sql
CREATE OR REPLACE VIEW v_copia AS
SELECT id, titulo, anio AS fecha_estreno FROM pelicula_copia;

-- Paso 8: dependencias antes de renombrar
SELECT TABLE_NAME FROM information_schema.VIEWS
WHERE TABLE_SCHEMA = 'bbdd_videoclub' AND VIEW_DEFINITION LIKE '%fecha_estreno%';
```

### ✏️ Práctica 3.6.d · Vistas actualizables y `WITH CHECK OPTION`

| Paso | Resultado |
|---|---|
| 2 | El `UPDATE` funciona: en la tabla `estado = 'Bueno'` y el ejemplar **desaparece de la vista** |
| 3 | El `INSERT` de `(4, 2, 'Bueno')` funciona: la fila está en `ejemplar` pero no se ve en la vista |

Paso 4 (`CREATE OR REPLACE VIEW v_ejemplares_nuevos … WITH CHECK OPTION`):

| Sentencia | Resultado |
|---|---|
| `UPDATE … SET estado = 'Bueno' WHERE id_peli = 2 AND numero = 1;` | ❌ **1369** |
| `INSERT … VALUES (4, 2, 'Bueno');` | ❌ **1369** |
| `INSERT … VALUES (4, 2, 'Nuevo');` | ✅ |
| `DELETE FROM v_ejemplares_nuevos WHERE id_peli = 4 AND numero = 2;` | ✅ (el `CHECK OPTION` solo controla `INSERT` y `UPDATE`) |

**Paso 5 (a través de `v_catalogo`):** el `UPDATE` de `titulo` funciona (y se restaura); el `INSERT` con `anio` funciona (la vista es solo un renombrado: MySQL traduce la escritura a `fecha_estreno`) porque incluye todas las columnas obligatorias de `pelicula`; el `DELETE` de la fila 7 funciona.

**Paso 6:** el `INSERT` en `v_peliculas_espanolas` falla con **1423 †** porque la vista no incluye `productora`, obligatoria y sin valor por defecto; `v_catalogo` sí la incluye.

**Paso 7 · `information_schema.VIEWS`:** `v_ejemplares_nuevos` → `IS_UPDATABLE = YES`, `CHECK_OPTION = CASCADED`; el resto de vistas de una tabla → `YES` / `NONE`. `IS_UPDATABLE = YES` no significa que toda operación funcione (cruzar con el ejercicio 3.6.d).

### ✏️ Práctica 3.6.e · Vistas de seguridad

```sql
CREATE VIEW v_socio_basico AS
SELECT dni, nombre FROM socio;

CREATE VIEW v_socio_contacto AS
SELECT dni, nombre, telefono FROM socio;

CREATE SQL SECURITY INVOKER VIEW v_socio_basico_invoker AS
SELECT dni, nombre FROM socio;
```

`information_schema.VIEWS`: `v_socio_basico` y `v_socio_contacto` → `SECURITY_TYPE = DEFINER`; `v_socio_basico_invoker` → **INVOKER**. (Con `LIKE 'v_socio%'` el `_` es un comodín de un carácter: funciona, pero para ser estricto `LIKE 'v\_socio%'`.)

- **Columnas ocultas de `v_socio_basico`:** `direccion`, `telefono` y `avalador`.
- **`DEFINER` frente a `INVOKER`:** con `DEFINER` (por defecto) la vista se ejecuta con los privilegios de **su creador** y el usuario ve datos de una tabla a la que no tiene acceso directo; con `INVOKER`, con los de **quien la consulta**.
- Si recepción tiene `SELECT` sobre `socio`, la vista no sirve de barrera: en el 3.7 se concede permiso solo sobre las vistas.
- **Filas frente a columnas:** ocultar filas protege información que no corresponde al usuario (p. ej. el historial cerrado); ocultar columnas, los atributos sensibles.

### ✏️ Práctica 3.6.f · Metadatos de las vistas

```sql
SHOW FULL TABLES IN bbdd_videoclub WHERE Table_type = 'VIEW';                      -- 1

SELECT TABLE_NAME, IS_UPDATABLE, CHECK_OPTION                                      -- 2
FROM information_schema.VIEWS WHERE TABLE_SCHEMA = 'bbdd_videoclub';

SELECT TABLE_NAME FROM information_schema.VIEWS                                    -- 3
WHERE TABLE_SCHEMA = 'bbdd_videoclub' AND VIEW_DEFINITION LIKE '%socio%';

SELECT TABLE_NAME FROM information_schema.VIEWS                                    -- 4
WHERE TABLE_SCHEMA = 'bbdd_videoclub' AND VIEW_DEFINITION LIKE '%fecha_estreno%';

-- 5) SHOW CREATE VIEW v_alquileres_sin_devolver;

SELECT COUNT(*) FROM information_schema.TABLES                                     -- 6
WHERE TABLE_SCHEMA = 'bbdd_videoclub' AND TABLE_TYPE = 'BASE TABLE';
SELECT COUNT(*) FROM information_schema.TABLES
WHERE TABLE_SCHEMA = 'bbdd_videoclub' AND TABLE_TYPE = 'VIEW';

SELECT TABLE_NAME FROM information_schema.VIEWS                                    -- 7
WHERE TABLE_SCHEMA = 'bbdd_videoclub' AND VIEW_DEFINITION LIKE '%telefono%';
```

| Pregunta | Respuesta esperable |
|---|---|
| 3 | `v_socio_basico`, `v_socio_contacto` y `v_socio_basico_invoker` |
| 4 | `v_catalogo`, `v_peliculas_espanolas` y `v_peliculas_recientes`. **No** aparece `v_peliculas_espanolas_recientes` (se define sobre otra vista y usa `anio`) |
| 6 | Tablas: **7** (más `pelicula_copia` si no se eliminó); vistas: las creadas |
| 7 | `v_socio_contacto` |

La búsqueda por texto detecta dependencias **directas**, no las indirectas (vista sobre vista): por eso conviene no anidar demasiado.

### ✏️ Práctica 3.6.g · Gimnasio: crea sus vistas

```sql
CREATE VIEW v_horario_clases AS
SELECT nombre, dia_semana, hora, aforo FROM clase;

CREATE VIEW v_clases_grandes AS
SELECT id_clase, nombre, dia_semana, hora, aforo, id_monitor
FROM clase
WHERE aforo >= 20
WITH CHECK OPTION;

CREATE VIEW v_socio_basico AS
SELECT dni, nombre FROM socio;

CREATE VIEW v_socios_con_email AS
SELECT id_socio, nombre, email FROM socio WHERE email IS NOT NULL;

CREATE VIEW v_reservas_sin_asistencia AS
SELECT id_socio, id_clase, fecha FROM reserva WHERE asistio = FALSE;
```

*(La vista `v_clases_grandes` debe incluir `id_monitor`, columna obligatoria de `clase`; si el enunciado la excluye, el `INSERT` falla siempre con 1423 † aunque el aforo sea 25.)*

Las cinco son `IS_UPDATABLE = YES`. En `v_clases_grandes`: con aforo **10** → ❌ **1369**; con aforo **25** → ✅ (con un monitor existente y un día y hora que no choquen con la `UNIQUE` del 3.4). Hay dos filtros distintos: primero se comprueba que el `INSERT` aporte las **columnas obligatorias**, y solo entonces se aplica el `CHECK OPTION`.

**Pregunta 4:** `v_socio_basico` oculta `email` y `fecha_alta`, así que sirve para un proveedor externo; para que sea una barrera real, el proveedor no debe tener permiso sobre `socio` (3.7). El DNI ya es un dato personal: conviene valorar si lo necesita.

### ✏️ Práctica 3.6.h · Proyecto: la capa de consulta del videoclub

```sql
CREATE VIEW v_ejemplares_deteriorados AS
SELECT id_peli, numero FROM ejemplar WHERE estado = 'Deteriorado';

CREATE VIEW v_alquileres_noviembre AS
SELECT dni, id_peli, numero AS ejemplar, fecha_alquiler, fecha_devolucion
FROM alquila
WHERE fecha_alquiler BETWEEN '2026-11-01' AND '2026-11-30';

CREATE VIEW v_peliculas_spielberg AS
SELECT id, titulo, fecha_estreno AS anio FROM pelicula WHERE director = 'Steven Spielberg';

CREATE VIEW v_actrices AS
SELECT nombre, nacionalidad FROM actor WHERE sexo = 'F';
```

Con los datos de partida: `v_ejemplares_deteriorados` **1 fila**; `v_alquileres_noviembre` **6 filas**; `v_peliculas_spielberg` **2**; `v_actrices` **4**.

**Errores a propósito:** **1060** (`SELECT nombre, nacionalidad AS nombre FROM director`); **1356** (renombrar una columna en una **copia** de la tabla); **1369** (`INSERT`/`UPDATE` fuera del `WHERE` de `v_ejemplares_nuevos`).

| Rúbrica 3.6.h (10 puntos) | Puntos |
|---|:-:|
| Script reejecutable y vistas obligatorias correctas | 3 |
| Tres vistas propias útiles, con `INVOKER` y vista sobre vista | 2 |
| Tabla de documentación completa | 1,5 |
| Pruebas y los tres errores con captura | 1,5 |
| Diagrama EER con vistas | 0,5 |
| Reflexión sobre cambios del esquema que rompen vistas | 1 |

| Rúbrica de la entrega del 3.6 (10 puntos) | Puntos |
|---|:-:|
| Ejercicios 3.6.a a 3.6.g | 3 |
| Prácticas 3.6.a y 3.6.b | 1,5 |
| Prácticas 3.6.c y 3.6.d | 2 |
| Prácticas 3.6.e y 3.6.f | 1 |
| Práctica 3.6.g | 0,5 |
| Práctica 3.6.h | 2 |


---

# 3.7 · CA2.7 · Usuarios y privilegios

📝 **Nota general:** los cambios de privilegios se aplican en la **siguiente petición** (tablas y columnas), el **siguiente `USE`** (base de datos) o la **siguiente conexión** (globales, contraseña y **roles**). El privilegio `REFERENCES` aparece en la lista oficial, pero no se ha comprobado qué efecto real tiene: no se usa en los ejercicios.

### ✏️ Ejercicio 3.7.a · Verdadero o falso

| | Respuesta | Justificación |
|---|---|---|
| 1 | **Falso** | Una cuenta es **usuario + host**. |
| 2 | **Verdadero** | Son dos cuentas distintas. |
| 3 | **Falso** | `USAGE` significa **ningún privilegio**: solo poder conectar. |
| 4 | **Verdadero** | Si tiene `SELECT` sobre la tabla, puede saltarse la vista. |
| 5 | **Falso** | Hay que **activarlo** (`SET DEFAULT ROLE` o `SET ROLE`) y reconectar. |
| 6 | **Verdadero, con matiz** | Da todos los privilegios, pero **sin `GRANT OPTION`** (se añade con `WITH GRANT OPTION`). |
| 7 | **Falso** | `REVOKE` retira privilegios; la cuenta sigue existiendo. La elimina `DROP USER`. |
| 8 | **Falso** | No hace falta reiniciar: se aplican en la siguiente petición, `USE` o conexión, según el nivel. |
| 9 | **Falso** | Por defecto existe solo `'root'@'localhost'`. |
| 10 | **Falso** | El **1045** es de **identidad** (autenticación); el **1142**, de **permisos** (autorización). |

### ✏️ Ejercicio 3.7.b · ¿Qué cuenta utiliza MySQL?

| | Cuenta | Contraseña |
|---|---|:-:|
| a) Desde el propio servidor | nº 1 `'ana'@'localhost'` | **A** |
| b) Desde `192.168.1.50` | nº 2 `'ana'@'192.168.1.50'` | **B** |
| c) Desde `192.168.1.77` | nº 3 `'ana'@'192.168.1.%'` | **C** |
| d) Desde `10.0.0.7` | nº 4 `'ana'@'%'` | **D** |

MySQL elige la cuenta cuyo **host es más específico** (los literales antes que los patrones). En (a), una conexión TCP a `127.0.0.1` suele asociarse con `localhost` †; si no coincide, hay que crear también `'ana'@'127.0.0.1'`.

2. Si se elimina la nº 2, la conexión desde `.50` pasa a la nº 3 y hace falta la contraseña **C**; con la **B**, error 1045.
3. **ERROR 1045**: MySQL elige la cuenta más específica (nº 2, contraseña B) y **no prueba las demás**.
4. `'%'` admite conexiones de **cualquier equipo**: con una contraseña débil es una puerta abierta.

### ✏️ Ejercicio 3.7.c · Escribe el `GRANT`

```sql
-- 1) Aplicación web
CREATE USER 'web'@'localhost' IDENTIFIED BY 'Web#2026';
GRANT SELECT ON bbdd_videoclub.v_catalogo TO 'web'@'localhost';

-- 2) Copias de seguridad
CREATE USER 'copias'@'localhost' IDENTIFIED BY 'Copias#2026';
GRANT SELECT, SHOW VIEW ON bbdd_videoclub.* TO 'copias'@'localhost';

-- 3) Becario
CREATE USER 'becario'@'localhost' IDENTIFIED BY 'Becario#2026';
GRANT SELECT, INSERT, UPDATE (estado) ON bbdd_videoclub.ejemplar TO 'becario'@'localhost';

-- 4) Analista
CREATE USER 'analista'@'localhost' IDENTIFIED BY 'Analista#2026';
GRANT SELECT (titulo, fecha_estreno) ON bbdd_videoclub.pelicula TO 'analista'@'localhost';

-- 5) Desarrollador
CREATE USER 'desarrollo'@'localhost' IDENTIFIED BY 'Desarrollo#2026';
GRANT CREATE, ALTER, DROP, INDEX, INSERT ON bbdd_videoclub.* TO 'desarrollo'@'localhost';

-- 6) Administrador de la base de datos
CREATE USER 'admin_videoclub'@'localhost' IDENTIFIED BY 'Admin#2026';
GRANT ALL PRIVILEGES ON bbdd_videoclub.* TO 'admin_videoclub'@'localhost' WITH GRANT OPTION;
```

- **Nº 2:** `SELECT` y `SHOW VIEW` bastan para el enunciado; `mysqldump` suele necesitar además `LOCK TABLES`, `TRIGGER`, `EVENT` y, en 8.x, `PROCESS` (o `--no-tablespaces`) †.
- **Nº 3:** `UPDATE (estado)` limita la modificación a esa columna; el `SELECT` es necesario para que el `WHERE` pueda leer.
- **Nº 4:** con `SELECT * FROM pelicula` el analista recibe el **1143**.
- **Nº 5:** según la documentación, `ALTER TABLE` exige también `CREATE` e `INSERT`; lo esencial es que sea `ON bbdd_videoclub.*` y **no** `ON *.*`.
- **Nº 6:** `ALL PRIVILEGES` **no** incluye `GRANT OPTION`.
- **Error frecuente:** `ALL PRIVILEGES ON *.*` «por simplificar»: se descuenta.

### ✏️ Ejercicio 3.7.d · Interpreta `SHOW GRANTS`

| Nº | Resultado | Justificación |
|:-:|:-:|---|
| 1 | ✅ | `SELECT` sobre `pelicula` |
| 2 | ❌ **1142** | Sin `UPDATE` |
| 3 | ✅ | `INSERT` sobre `alquila`; las claves foráneas se comprueban internamente: no requieren permiso sobre las tablas padre |
| 4 | ❌ **1142** | Sin `DELETE` sobre `alquila` |
| 5 | ✅ | `SELECT` sobre esas dos columnas |
| 6 | ❌ **1143** | El `*` incluye columnas sin permiso |
| 7 | ❌ **1142 / 1143 †** | Tiene `DELETE` sobre `ejemplar`, pero el `WHERE` lee `id_peli` y `numero` y **no tiene `SELECT`** |
| 8 | ❌ **1142** | Sin `CREATE` |
| 9 | ✅ | `USE` funciona si hay algún privilegio sobre la base de datos o sus objetos |

La trampa es el nº 7: un `DELETE` o un `UPDATE` con `WHERE` necesita **`SELECT` sobre las columnas filtradas**.

### ✏️ Ejercicio 3.7.e · Descifra el error

| Nº | Fase | Causa probable | Solución |
|:-:|---|---|---|
| 1 | Identidad | Usuario, host o contraseña incorrectos | Revisar los tres; comprobar la cuenta para ese host |
| 2 | Identidad / red | Ninguna cuenta admite el host `192.168.1.30` | Crear la cuenta para esa IP |
| 3 | Permisos (base de datos) | Sin ningún privilegio sobre `bbdd_videoclub` | Conceder privilegios sobre la base o sus objetos |
| 4 | Permisos (tabla) | Falta `SELECT` sobre `socio` | Conceder el privilegio **o** usar una vista |
| 5 | Permisos (columna) | Falta `SELECT` sobre `dni` (suele pasar con `SELECT *`) | Nombrar solo las columnas permitidas |
| 6 | Permisos (administrativo) | La cuenta no tiene `CREATE USER` | Ejecutar con una cuenta administradora |
| 7 | Ejecución | La cuenta ya existe | `CREATE USER IF NOT EXISTS` o `ALTER USER` |
| 8 | Ejecución | La vista depende de una cuenta (`DEFINER`) eliminada | Recrearla con un `DEFINER` válido |
| 9 | Red / cortafuegos | **Tiempo agotado**: el cortafuegos descarta el paquete o no hay ruta | Abrir el puerto 3306 en el servidor; revisar la red |
| 10 | Red / servicio | **Conexión rechazada**: nada escucha en ese puerto | Arrancar el servicio; revisar `bind-address` |

### ✏️ Ejercicio 3.7.f · Casos de soporte

| Nº | Causa | Solución |
|:-:|---|---|
| 1 | El rol no está activo | `SET DEFAULT ROLE …` (o `SET ROLE`) y reconectar |
| 2 | Tiene permiso directo sobre `socio` (o un `SELECT` global) | Revisar `SHOW GRANTS`, retirarlo y dejarlo solo sobre la vista |
| 3 | Las vistas tenían como `DEFINER` a la cuenta eliminada | Recrearlas con un `DEFINER` estable (cuenta de servicio) |
| 4 | La aplicación usa `root`: ante un fallo, el daño es total | Cuenta con **mínimo privilegio**; cambiar la contraseña de `root`; restaurar la tabla desde la copia |
| 5 | No hay ninguna cuenta para el host del compañero | Crear `'usuario'@'IP'` (el mensaje da la IP exacta) y abrir el cortafuegos |
| 6 | Cuenta olvidada con exceso de privilegios y host abierto | `DROP USER` o reducirla; **revisión periódica** de cuentas |
| 7 | El script no es reejecutable | `DROP USER IF EXISTS` antes, o `CREATE USER IF NOT EXISTS` |
| 8 | Los privilegios de **base de datos** se aplican tras el siguiente `USE` | `USE bbdd_videoclub;` o reconectar |

### ✏️ Ejercicio 3.7.g · Permisos de una tienda online

| Perfil | Objetos y privilegios |
|---|---|
| **Aplicación web** | `producto`: `SELECT`. `pedido` y `linea_pedido`: `SELECT`, `INSERT`. `cliente`: solo lo que necesite. Sin `DELETE` |
| **Soporte** | `v_cliente_soporte` (id, nombre, email; sin dirección ni pago) y `v_pedido_soporte`: `SELECT` |
| **Marketing** | `v_producto_publico` y `v_ventas_resumen` (sin datos personales): `SELECT` |
| **Contabilidad** | `v_pedido_importes` (id, fecha, importes; sin datos de contacto): `SELECT` |
| **Administrador** | `ALL PRIVILEGES ON tienda.*` (y `GRANT OPTION` solo si procede) |

**Tres privilegios que no se darían** (cualquiera justificado): `ALL PRIVILEGES ON *.*` o `SUPER` (control total); `GRANT OPTION` (reparte permisos sin control); `FILE` (leer y escribir ficheros del servidor); `DROP`/`ALTER` sobre las tablas (solo el administrador); `DELETE` sobre `pedido` y `linea_pedido` (se conserva el historial).

**Minimización (RGPD):** p. ej., contabilidad solo ve importes y fechas, sin nombre ni contacto, porque no los necesita para su función; soporte ve nombre y email pero no el historial de pago.

### ✏️ Ejercicio 3.7.h · Un plan de conexión remota con fallos

| Nº | Problema | Riesgo |
|:-:|---|---|
| 1 | Puerto 3306 abierto a todo Internet | Exposición directa a ataques de fuerza bruta y vulnerabilidades |
| 2 | Cuenta `'profesor'@'%'` | Cualquier equipo puede intentar entrar |
| 3 | Una cuenta **compartida** | No se sabe quién hace qué ni se puede revocar a uno solo |
| 4 | Contraseña `1234` | Se adivina en segundos |
| 5 | `ALL PRIVILEGES ON *.* WITH GRANT OPTION` | Control total y capacidad de repartir permisos |
| 6 | La aplicación se conecta con `root` | Un fallo o ataque compromete todo el servidor |
| 7 | Conexiones **sin cifrar** | Contraseñas y datos legibles en la red |
| 8 | Contraseña de `root` en un **repositorio público** | Fuga de credenciales |
| 9 | Nadie revisa las cuentas | Cuentas olvidadas y ataques sin detectar |

**Plan correcto:** cuentas individuales por profesor (`'prof_ana'@'<red del centro>'`) o un **rol** `rol_profesor`; mínimo privilegio sobre **vistas** de lectura; cuenta de aplicación propia (`app_gestion`) con host limitado; cortafuegos limitado a la red interna (MySQL **no** expuesto a Internet); **conexión cifrada obligatoria** (`ALTER USER … REQUIRE SSL;`); credenciales fuera del código; contraseñas fuertes y únicas; revisión periódica de cuentas y registro de accesos.

**Alternativas a abrir MySQL a Internet:** una **VPN** del centro, un **túnel SSH** (`ssh -L 3306:localhost:3306 usuario@servidor`) o una **aplicación web intermedia**.

### ✏️ Práctica 3.7.a · Primer acceso con una cuenta nueva

| Paso | Resultado |
|---|---|
| 1 | `SHOW GRANTS` muestra solo `GRANT USAGE ON *.*` |
| 2 | `SELECT USER(), CURRENT_USER();` → `recepcion@localhost` (o `127.0.0.1`) y `recepcion@localhost`. `SHOW DATABASES` → solo `information_schema` (y `performance_schema`). `USE bbdd_videoclub;` → ❌ **1044**. `SELECT * FROM bbdd_videoclub.socio;` → ❌ **1142** |
| 3a | Contraseña equivocada: ❌ **1045** `Access denied for user 'recepcion'@'localhost' (using password: YES)` |
| 3b | Usuario inexistente: ❌ **1045** `… for user 'fantasma'@'localhost' (using password: YES)` |
| 5 | Tras `ALTER USER … IDENTIFIED BY 'Recepcion#2027'`, la contraseña antigua da **1045** |

**Paso 4:** los dos mensajes son **idénticos en forma**: MySQL **no revela** si el usuario existe o si falló la contraseña. Un servidor seguro no debe distinguirlos, porque un atacante descubriría qué usuarios son válidos.

**Paso 6:** conexión con contraseña o usuario incorrectos → fase de **conexión** (autenticación, 1045); `USE` y `SELECT … socio` → fase de **ejecución** (autorización: 1044 y 1142).

### ✏️ Práctica 3.7.b · Recepción: vistas sin permiso sobre la tabla

```sql
GRANT SELECT ON bbdd_videoclub.v_socio_basico            TO 'recepcion'@'localhost';
GRANT SELECT ON bbdd_videoclub.v_alquileres_sin_devolver TO 'recepcion'@'localhost';
GRANT SELECT ON bbdd_videoclub.v_catalogo                TO 'recepcion'@'localhost';
SHOW GRANTS FOR 'recepcion'@'localhost';
```

| Nº | Sentencia | Resultado |
|:-:|---|---|
| 1 | `USE bbdd_videoclub;` | ✅ |
| 2 | `SHOW TABLES;` | ✅ Solo las **3 vistas** |
| 3 | `SELECT * FROM v_socio_basico;` | ✅ 5 filas |
| 4 | `SELECT * FROM v_alquileres_sin_devolver;` | ✅ 5 filas |
| 5 | `SELECT direccion FROM v_socio_basico;` | ❌ **1054** (la vista no la tiene) |
| 6 | `SELECT * FROM socio;` | ❌ **1142** |
| 7 | `SELECT * FROM pelicula;` | ❌ **1142** |
| 8 | `INSERT INTO v_socio_basico …` | ❌ **1142** |
| 9 | `UPDATE v_catalogo SET titulo = 'X' WHERE id = 1;` | ❌ **1142** |
| 10 | `CREATE TABLE prueba (x INT);` | ❌ **1142** |

- **Paso 3 (romper la barrera):** con `SELECT ON bbdd_videoclub.socio`, la sentencia 6 **funciona** y devuelve `direccion`, `telefono` y `avalador`: las vistas no protegen si el usuario tiene permiso sobre la tabla.
- **Paso 4:** tras el `REVOKE`, la sentencia 6 vuelve a fallar; **no hace falta reconectar** para un privilegio de tabla.
- **Paso 5:** `SHOW TABLES` ya no lista `v_catalogo` y `SELECT * FROM v_catalogo` da **1142**.

### ✏️ Práctica 3.7.c · Privilegios de columna: auditoría

| Sentencia (con `auditoria`) | Resultado |
|---|---|
| `SELECT id_peli, fecha_alquiler FROM alquila;` | ✅ |
| `SELECT dni FROM alquila;` | ❌ **1143** |
| `SELECT * FROM alquila;` | ❌ **1143** (el `*` incluye `dni`) |
| `SELECT COUNT(*) FROM alquila;` | ✅ † |
| `SELECT * FROM alquila WHERE fecha_devolucion IS NULL;` | ❌ **1143** |

`COLUMN_PRIVILEGES` muestra **cuatro filas** (una por columna) con `SELECT` para `'auditoria'@'localhost'`. Con la vista `v_historial_alquileres` y `auditoria2`: `SELECT *` ✅ funciona (sin `dni`); `SELECT dni` → ❌ **1054**.

| | `auditoria` (columnas) | `auditoria2` (vista) |
|---|---|---|
| `SELECT *` | ❌ 1143 | ✅ funciona |
| Puede ver el `dni` | No | No |
| Objeto extra que mantener | No | Sí |
| Nombres nuevos para las columnas | No | Sí |

Para un perfil de lectura permanente, la **vista**: el usuario no recibe errores con `SELECT *`, se pueden renombrar columnas y filtrar filas, y el modelo de seguridad queda documentado en un objeto. El privilegio de columna es bueno para soluciones puntuales sin mantenimiento.

### ✏️ Práctica 3.7.d · Perfil de gestor

| Nº | Resultado | Motivo |
|:-:|---|---|
| 1 | ✅ | `SELECT` sobre `pelicula` |
| 2 | ❌ **1142** | Sin permiso sobre `socio` |
| 3 | ✅ | `SELECT` sobre `v_socio_basico` |
| 4 | ✅ | `INSERT` sobre `alquila` |
| 5 | ✅ 1 fila | `UPDATE` con `WHERE` sobre la clave primaria |
| 6 | ❌ **1142** | Sin `DELETE` |
| 7 | ❌ **1142** | Sin `INSERT` sobre `pelicula` |
| 8 | ❌ **1142** | Sin `ALTER` |
| 9 | ❌ **1142** | Sin `DROP` |
| 10 | ❌ **1227** | Sin `CREATE USER` |
| 11 | ❌ **1142** | Sin permiso sobre `director` |

Limpieza: `DELETE FROM bbdd_videoclub.alquila WHERE dni = '11111111A' AND id_peli = 2 AND numero = 1 AND fecha_alquiler = '2026-11-20';`

- Puede insertar sin permiso sobre `socio`: las **claves foráneas se comprueban internamente**.
- Sin `DELETE`: un alquiler **no se borra**, se **cierra** rellenando `fecha_devolucion` con un `UPDATE`; conservar el historial es una regla de negocio y protege de borrados accidentales.
- El paso 8 necesitaría `ALTER` (y, según la documentación, `CREATE` e `INSERT`): no se le concedería.

### ✏️ Práctica 3.7.e · Roles

| Paso | Resultado |
|---|---|
| 3 | `CURRENT_ROLE()` → `NONE`; `SELECT * FROM v_catalogo` → ❌ **1142**: el rol está concedido pero **no activo** |
| 4 | Tras `SET DEFAULT ROLE ALL …` y reconectar: `CURRENT_ROLE()` → los roles de `ana`; la consulta ✅ |
| 5 | `SHOW GRANTS FOR ana` muestra `USAGE` y la concesión de los roles; con `USING`, además los privilegios de los roles |
| 6 | `beto` lo obtiene **sin tocar su cuenta** (tras reconectar): se gestiona en un solo sitio |
| 7 | Tras `REVOKE 'rol_operaciones' FROM 'ana'@'localhost'` y reconectar, `ana` ya no escribe en `alquila` |

Limpieza: `DROP ROLE 'rol_consulta', 'rol_operaciones'; DROP USER 'ana'@'localhost', 'beto'@'localhost';`

### ✏️ Práctica 3.7.f · Cuentas y vistas con `DEFINER`

**Parte A**

| Paso | Resultado |
|---|---|
| 2 | Cuenta bloqueada: ❌ **3118 †** *Account is locked* |
| 3 | Con `PASSWORD EXPIRE` conecta, pero las consultas dan ❌ **1820 †**; se resuelve con `ALTER USER USER() IDENTIFIED BY '…';` |
| 4 | `RENAME USER` **conserva** los privilegios |
| 5 | Con `'1'`: si hay política de contraseñas, ❌ **1819 †**; si no, se acepta |
| 6 | Tras `DROP USER`: conectar da **1045** y `SHOW GRANTS FOR …` da **1141 †** |

**Parte B**

| Paso | Resultado |
|---|---|
| 2 | `creador` crea la vista (necesita `CREATE VIEW` y `SELECT`) |
| 3 | El `DEFINER` es `creador@localhost`; la consulta funciona |
| 4 | Tras `DROP USER 'creador'@'localhost'`, `SELECT * FROM v_prueba` → ❌ **1449** *The user specified as a definer does not exist* |
| 5 | `CREATE OR REPLACE DEFINER = 'root'@'localhost' SQL SECURITY DEFINER VIEW … ;` |

**Paso 6:** conviene una **cuenta de servicio estable** (p. ej. `admin_videoclub`), no la cuenta de una persona que puede marcharse o cambiar de puesto.

### ✏️ Práctica 3.7.g · Matriz de permisos

| Cuenta | `pelicula` | `alquila` | `socio` | `v_catalogo` | `v_socio_basico` | `v_alquileres_sin_devolver` |
|---|:-:|:-:|:-:|:-:|:-:|:-:|
| `recepcion` | — | — | — | SELECT | SELECT | SELECT |
| `gestor` | SELECT | SELECT, INSERT, UPDATE | — | — | SELECT | — |
| `proveedor` | — | — | — | SELECT | — | — |
| `auditoria` | — | SELECT (4 columnas) | — | — | — | — |
| `admin_videoclub` | ALL | ALL | ALL | ALL | ALL | ALL |

Auditoría de la matriz: debe aparecer como **fallo** cualquier `SELECT ON socio` que quede a `recepcion` de la práctica 3.7.b; **ninguna** cuenta con host `'%'`; escriben en `alquila`: `gestor` y `admin_videoclub`; ven `dni`: `gestor`, `recepcion` y `admin_videoclub` (`auditoria`, no); no deberían existir las cuentas de prueba (`temporal2`, `creador`, `ana`, `beto`).

```sql
DROP USER IF EXISTS 'recepcion'@'localhost', 'gestor'@'localhost', 'proveedor'@'localhost',
                    'auditoria'@'localhost', 'auditoria2'@'localhost',
                    'admin_videoclub'@'localhost', 'temporal2'@'localhost',
                    'creador'@'localhost', 'ana'@'localhost', 'beto'@'localhost';
```

### ✏️ Práctica 3.7.h · Conexión en red, en parejas

**Fase 1**

| Paso | Resultado |
|:-:|---|
| 1 | `bind_address` → `*` † (acepta conexiones de red) |
| 4 | `TcpTestSucceeded : True` |
| 5 | Entra con `companero` |
| 6 | `USER()` → `companero@<equipo de B>`; `CURRENT_USER()` → `companero@<IP de B>`; `@@hostname` → el **servidor (A)**; `Ssl_cipher` no vacío † |
| 7 | ✅ |
| 8 | ❌ **1142** en las dos |
| 9 | `PROCESSLIST` muestra una fila con `User = companero` y `Host = <IP de B>:<puerto>` |

**Fase 2 · Fallos provocados**

| Nº | Qué observa B | Capa |
|:-:|---|---|
| 1 | **2003 (10060)** † tiempo agotado | Red / cortafuegos |
| 2 | **1130** si ninguna cuenta admite ese host; **1045** si existen otras con host abierto | Identidad (host) |
| 3 | **1045** *(using password: YES)* | Identidad (contraseña) |
| 4 | **3118 †** *Account is locked* | Identidad (cuenta bloqueada) |
| 5 | Conecta; la consulta da **1142** | Permisos |

**Reflexión:** (1) `root` solo existe como `'root'@'localhost'` y compartirlo por red sería un riesgo grave. (2) Con IP cambiante: reservar una IP fija por DHCP o crear la cuenta para el **rango** (`'companero'@'192.168.1.%'`) manteniendo la regla del cortafuegos limitada a esa red. (3) Con una **vista** solo se comparten las columnas y filas necesarias (minimización).

### ✏️ Práctica 3.7.i · Gimnasio: permisos por perfil

```sql
DROP USER IF EXISTS 'admin_gym'@'localhost', 'recepcion_gym'@'localhost', 'monitor_gym'@'localhost';

CREATE USER 'admin_gym'@'localhost'     IDENTIFIED BY 'AdminGym#2026';
CREATE USER 'recepcion_gym'@'localhost' IDENTIFIED BY 'RecepGym#2026';
CREATE USER 'monitor_gym'@'localhost'   IDENTIFIED BY 'MonitorGym#2026';

GRANT ALL PRIVILEGES ON gimnasio.* TO 'admin_gym'@'localhost';

GRANT SELECT, INSERT, UPDATE ON gimnasio.reserva        TO 'recepcion_gym'@'localhost';
GRANT SELECT                 ON gimnasio.clase          TO 'recepcion_gym'@'localhost';
GRANT SELECT                 ON gimnasio.v_socio_basico TO 'recepcion_gym'@'localhost';

GRANT SELECT ON gimnasio.v_horario_clases TO 'monitor_gym'@'localhost';
GRANT SELECT (id_socio, id_clase, fecha, asistio), UPDATE (asistio)
  ON gimnasio.reserva TO 'monitor_gym'@'localhost';
```

| Cuenta | Éxito | Error |
|---|---|---|
| `admin_gym` | Cualquier operación en `gimnasio` | `CREATE USER` → 1227 |
| `recepcion_gym` | `INSERT` de una reserva | `SELECT * FROM socio` → 1142; `DROP TABLE reserva` → 1142 |
| `monitor_gym` | `UPDATE reserva SET asistio = 1 WHERE id_socio = … AND id_clase = … AND fecha = …;` | `UPDATE reserva SET fecha = …` → **1143**; `SELECT * FROM socio` → 1142 |

**Pregunta 5:** el `WHERE` **lee** `id_socio`, `id_clase` y `fecha`; por eso el monitor necesita `SELECT` sobre esas columnas. Sin él, el `UPDATE` falla con **1143**.

### ✏️ Práctica 3.7.j · Proyecto: seguridad del videoclub

```sql
DROP USER IF EXISTS 'admin_videoclub'@'localhost', 'gestor'@'localhost', 'recepcion'@'localhost',
                    'proveedor'@'localhost', 'auditoria'@'localhost';
DROP ROLE IF EXISTS 'rol_consulta', 'rol_operaciones';

CREATE ROLE 'rol_consulta', 'rol_operaciones';

GRANT SELECT ON bbdd_videoclub.v_catalogo               TO 'rol_consulta';
GRANT SELECT ON bbdd_videoclub.v_ejemplares_buen_estado TO 'rol_consulta';

GRANT SELECT, INSERT, UPDATE ON bbdd_videoclub.alquila  TO 'rol_operaciones';
GRANT SELECT ON bbdd_videoclub.pelicula                 TO 'rol_operaciones';
GRANT SELECT ON bbdd_videoclub.ejemplar                 TO 'rol_operaciones';
GRANT SELECT ON bbdd_videoclub.v_socio_basico           TO 'rol_operaciones';

CREATE USER 'admin_videoclub'@'localhost' IDENTIFIED BY 'Admin#2026';
CREATE USER 'gestor'@'localhost'          IDENTIFIED BY 'Gestor#2026';
CREATE USER 'recepcion'@'localhost'       IDENTIFIED BY 'Recepcion#2026';
CREATE USER 'proveedor'@'localhost'       IDENTIFIED BY 'Proveedor#2026';
CREATE USER 'auditoria'@'localhost'       IDENTIFIED BY 'Auditoria#2026';

GRANT ALL PRIVILEGES ON bbdd_videoclub.* TO 'admin_videoclub'@'localhost';

GRANT 'rol_consulta'    TO 'recepcion'@'localhost', 'proveedor'@'localhost', 'gestor'@'localhost';
GRANT 'rol_operaciones' TO 'gestor'@'localhost';

GRANT SELECT ON bbdd_videoclub.v_socio_basico            TO 'recepcion'@'localhost';
GRANT SELECT ON bbdd_videoclub.v_alquileres_sin_devolver TO 'recepcion'@'localhost';
GRANT SELECT ON bbdd_videoclub.v_historial_alquileres    TO 'auditoria'@'localhost';

SET DEFAULT ROLE ALL TO 'recepcion'@'localhost', 'proveedor'@'localhost', 'gestor'@'localhost';
```

| Perfil | Privilegios | Justificación |
|---|---|---|
| `admin_videoclub` | `ALL` sobre `bbdd_videoclub.*` | Gestión completa, sin salir del esquema |
| `gestor` | Roles de operaciones y consulta | Registra y cierra alquileres, sin `DELETE` ni DDL |
| `recepcion` | Catálogo, socios (nombre y DNI) y alquileres pendientes | Atiende a clientes, sin datos de contacto |
| `proveedor` | Catálogo y ejemplares | Es externo |
| `auditoria` | `v_historial_alquileres` | Fechas y ejemplares sin identificar al socio |

| Rúbrica 3.7.j (10 puntos) | Puntos |
|---|:-:|
| Script reejecutable (limpieza y orden correcto) | 1,5 |
| Cuentas con host `'localhost'` y mínimo privilegio | 2 |
| **Vistas** en los perfiles de lectura y **ningún permiso** sobre `socio` para ellos | 1,5 |
| Dos roles con `SET DEFAULT ROLE` | 1 |
| Matriz y justificación | 1,5 |
| Pruebas (permitida y prohibida por perfil) con `SHOW GRANTS` | 1,5 |
| Minimización y reflexión | 1 |
| *(Opcional)* prueba por red | +0,5 |

| Rúbrica de la entrega del 3.7 (10 puntos) | Puntos |
|---|:-:|
| Ejercicios 3.7.a a 3.7.h | 3 |
| Prácticas 3.7.a y 3.7.b | 1,5 |
| Prácticas 3.7.c y 3.7.d | 1,5 |
| Prácticas 3.7.e y 3.7.f | 1 |
| Práctica 3.7.g | 0,5 |
| Práctica 3.7.h (red) | 1 |
| Práctica 3.7.i (gimnasio) | 0,5 |
| Práctica 3.7.j (proyecto) | 1 |


---

# 3.8 · CA2.8 · Asistentes, herramientas gráficas y lenguajes

*Rutas de MySQL 8.0. En PowerShell: `$bin = "C:\Program Files\MySQL\MySQL Server 8.0\bin"`.*

### ✏️ Ejercicio 3.8.a · Verdadero o falso

| | Respuesta | Justificación |
|---|---|---|
| 1 | **Falso** | El DDL provoca una **confirmación implícita**: no se deshace. |
| 2 | **Verdadero** | `GRANT` es DCL; `CREATE VIEW`, DDL. |
| 3 | **Falso** | Usa una **instantánea consistente** y **no bloquea** a los usuarios (en InnoDB). |
| 4 | **Falso** | Las cuentas y privilegios viven en el esquema `mysql`. |
| 5 | **Falso** | Windows PowerShell 5.1 escribe en **UTF-16** y MySQL no lo lee bien. |
| 6 | **Falso** | Hasta que se restaura y se comprueba, no se sabe si sirve. |
| 7 | **Falso** | Hace lo contrario: crea el **diagrama** a partir de la base de datos. |
| 8 | **Verdadero** | Si en el modelo no está, propone `DROP`; hay que **ignorarlo** o actualizar el modelo. |
| 9 | **Verdadero, con matiz** | Para la **estructura**; los `INSERT` repetidos darían 1062 si no se vacía antes (`00_reset.sql`). |
| 10 | **Falso** | La contraseña queda visible en el script, el historial y la lista de procesos. |

### ✏️ Ejercicio 3.8.b · Clasifica la sentencia

| Nº | Familia | ¿Se deshace con `ROLLBACK`? |
|:-:|:-:|---|
| 1 | DDL | ❌ Confirmación implícita |
| 2 | DML | ✅ |
| 3 | DCL | ❌ |
| 4 | DQL | No hay nada que deshacer |
| 5 | DML | ✅ |
| 6 | DDL | ❌ |
| 7 | DML | ✅ |
| 8 | DCL | ❌ (gestión de cuentas; confirmación implícita) |
| 9 | TCL | No aplica: `COMMIT` **confirma** y ya no se puede deshacer |
| 10 | DDL | ❌ (`TRUNCATE` se comporta como DDL) |
| 11 | DDL | ❌ |
| 12 | DCL | ❌ |

📝 Algunas fuentes clasifican `CREATE USER` dentro del DDL; en este módulo se trata como **DCL** (3.7).

### ✏️ Ejercicio 3.8.c · ¿Qué herramienta uso?

| | Herramienta | Razón |
|---|---|---|
| 1 | **Script automatizado** | Tarea periódica que no depende de nadie |
| 2 | **Asistente gráfico** | Una vez: exportar desde el *Result Grid* a CSV |
| 3 | **Asistente** (*Reverse Engineer*) + `information_schema` | Documenta lo existente |
| 4 | **Script** (`.sql`) | Repetible en cualquier servidor |
| 5 | **Editor SQL** | Se prueba primero con un `SELECT` y una transacción con `ROLLBACK` |
| 6 | **Terminal** | No hay entorno gráfico |
| 7 | **Script** (`LOAD DATA`) | Se repite cada mes |
| 8 | **Asistente** (diagrama EER) | La ventaja es visual |

### ✏️ Ejercicio 3.8.d · Lee el comando

| Fragmento | Qué hace |
|---|---|
| `& "$bin\mysqldump.exe"` | Ejecuta el programa de copia |
| `--login-path=copias` | Toma usuario y contraseña del *login path* |
| `--single-transaction` | Copia consistente sin bloquear |
| `--routines --events` | Incluye procedimientos, funciones y eventos |
| `--no-tablespaces` | Evita pedir el privilegio `PROCESS` |
| `--default-character-set=utf8mb4` | Conserva tildes y caracteres especiales |
| `--result-file=…` | Escribe el fichero en la ruta indicada, con la codificación correcta |
| `bbdd_videoclub socio alquila` | Copia **solo esas dos tablas** (estructura y datos) |

Resultado: un `.sql` con las dos tablas, **sin** `CREATE DATABASE` ni `USE`. †

| Nº | Fallo | Consecuencia | Corrección |
|:-:|---|---|---|
| 1 | Redirección `>` en PowerShell 5.1 | Fichero en **UTF-16**; no se restaura | `--result-file=` |
| 2 | `-pSecreto123` en la línea | La contraseña queda en el script, el historial y la lista de procesos | `--login-path` |
| 3 | `<` en PowerShell | Error de sintaxis: no existe | `-e "source …"` o `cmd /c "… < …"` |
| 4 | Restaurar en una base de pruebas una copia hecha con `--databases` y `--add-drop-database` | **Sobrescribe producción** (`DROP DATABASE`, `CREATE DATABASE`, `USE bbdd_videoclub`) | Copia **sin** `--databases` |
| 5 | Falta `--no-tablespaces` | Error de privilegio `PROCESS` | Añadirla (conceder `PROCESS` no se recomienda) |

### ✏️ Ejercicio 3.8.e · Casos de soporte

| Nº | Causa | Solución |
|:-:|---|---|
| 1 | `<` no existe en PowerShell | `mysql … -e "source C:/ruta/fichero.sql"` |
| 2 | Se creó con `>` en PowerShell 5.1 (UTF-16) | Regenerarlo con `--result-file=`; o convertirlo a UTF-8 |
| 3 | La copia tenía `USE`/`DROP DATABASE` y se restauró sobre producción | Copia **sin** `--databases`; probar en otra base; **copia previa** antes de cualquier prueba |
| 4 | Las cuentas no van en la copia de la base de datos | Mantener `03_seguridad.sql` en el repositorio |
| 5 | No hay **monitorización** | Registro (`copia.log`), código de salida, **alerta** si falla, revisión semanal, prueba mensual de restauración |
| 6 | El fichero está fuera de `secure_file_priv` | Usar esa carpeta (`SHOW VARIABLES LIKE 'secure_file_priv';`) |
| 7 | UTF-8 interpretado con otra codificación | Indicar **UTF-8** en el asistente, o `LOAD DATA … CHARACTER SET utf8mb4` |
| 8 | La tabla `alquila` no está en el **modelo** | **Ignorar** la diferencia o añadir la tabla al modelo; nunca aplicarla sin revisar |
| 9 | La base de datos ya existe | Opción de borrado previo **(con cuidado)** o esquema distinto |
| 10 | Cambio directo en producción: el **modelo se desincronizó** | *Synchronize Model* (de la base al modelo) y un procedimiento: los cambios, como scripts versionados |

### ✏️ Ejercicio 3.8.f · Política de copias (respuesta modelo)

| Aspecto | Propuesta |
|---|---|
| **Cuándo** | Completa **cada noche** a las 22:30 (fuera del horario de uso) |
| **Qué** | Base de datos (con rutinas y eventos), **script de seguridad** de cuentas y **scripts** del proyecto |
| **Dónde (3-2-1)** | **1** en el disco del servidor; **2** en un NAS o disco externo; **3** fuera del centro (nube cifrada o copia rotada) |
| **Retención** | 7 diarias, 4 semanales y 12 mensuales |
| **Quién y cómo se comprueba** | Tarea **automática**; **log** y **aviso** si falla; revisión semanal por una persona asignada |
| **Prueba de restauración** | **Cada mes**, en una base de pruebas; y un simulacro completo anual |
| **RPO** | **Hasta 24 h** con una copia nocturna (si es excesivo: copia a mediodía ≈ 12 h, o registros binarios para minutos) |
| **RTO** | Tiempo de reacción más carga de 2 GB (decenas de minutos †): **1 a 2 h** estimadas |
| **Si fuera 100 veces mayor** | La copia lógica tardaría horas: copias **físicas** o **instantáneas** y registros binarios; copiar desde una **réplica** |

📝 Se valora que se **razonen** el RPO y el RTO, no que coincidan con esta propuesta.

### ✏️ Ejercicio 3.8.g · ¿Reverse, Forward o Synchronize?

| | Operación | Razón |
|:-:|---|---|
| 1 | **Reverse Engineer** | Del servidor al diagrama |
| 2 | **Forward Engineer** | Del diagrama al servidor |
| 3 | **Synchronize Model** (modelo → base) | Genera un `ALTER`; *Forward* **borraría** el esquema con sus datos |
| 4 | **Synchronize Model** (base → modelo) o nuevo *Reverse Engineer* | Actualiza el diagrama |
| 5 | *Forward Engineer SQL CREATE Script* (*File → Export*) | Genera el script sin conectar |
| 6 | **Comparar** con *Synchronize With Any Source* o *Generate Catalog Diff Report* † | Compara dos orígenes |

### ✏️ Ejercicio 3.8.h · Ordena un cambio de diseño en producción

**Orden recomendado: F → E → H → C → G → A → D → B**

| Paso | Justificación |
|:-:|---|
| **F** Escribir el `ALTER` como script | Revisable, repetible y versionable |
| **E** Copia de seguridad | Red de seguridad y fuente para probar |
| **H** Restaurar en pruebas | Se ensaya con datos reales sin tocar producción (y se prueba la copia) |
| C Probar el cambio en pruebas | |
| G Avisar a los usuarios | Elegir una ventana de bajo uso |
| A Ejecutar en producción | |
| D Comprobar | Recuentos y consultas clave |
| **B** Actualizar diagrama y documentación | **Al final**: si se hace antes, describiría un cambio que quizá falló |

Variantes válidas: **E** antes que **F**, o repetir una copia justo antes de **A**. Se descuenta ejecutar **A** antes de **E** o de **C**.

### ✏️ Práctica 3.8.a · La cuenta y las credenciales

| Paso | Resultado |
|---|---|
| 1 | `SHOW GRANTS` muestra `USAGE` y `SELECT, SHOW VIEW, TRIGGER, EVENT, LOCK TABLES ON bbdd_videoclub.*` |
| 3 | `CURRENT_USER()` → `copias@localhost`; `COUNT(*)` de `socio` → **5**; el `DELETE` → ❌ **1142** |

📝 El *login path* usa `127.0.0.1` y la cuenta es `'copias'@'localhost'`: si el servidor no los equipara (error 1045), crear también `'copias'@'127.0.0.1'` con la misma contraseña, o usar `--host=localhost` (3.7.2).

- `print --all` muestra la contraseña **enmascarada** (`*****`).
- Se guarda en `%APPDATA%\MySQL\.mylogin.cnf`: **ofuscada, no cifrada de forma segura** (quien acceda a esa sesión puede recuperarla †).
- Ventaja sobre `-pContraseña`: no aparece en la línea de comandos, el historial, la lista de procesos ni los scripts que se comparten.
- El `DELETE` falla por una **protección**: la cuenta de copias solo lee.

### ✏️ Práctica 3.8.b · Hacer copias con `mysqldump`

**Tamaños:** `completa.sql` > `datos.sql` > `estructura.sql`; `alquila.sql` es la más pequeña (unos pocos KB con los datos de partida).

| Elemento de `completa.sql` | Qué debe encontrarse |
|---|---|
| Cabecera | `MySQL dump 10.13 Distrib 8.0.46` y `Server version 8.0.46` |
| `SET FOREIGN_KEY_CHECKS=0` | Desactiva la comprobación **durante la carga** para crear y rellenar tablas en cualquier orden; se **restaura al final** |
| `DROP TABLE IF EXISTS` | Antes de cada `CREATE`: la restauración **sustituye** las tablas existentes |
| `CREATE TABLE alquila` | Con PK, índices y claves foráneas |
| `INSERT INTO socio` | Una sola sentencia con **todas las filas** (`INSERT` extendido) |
| Vistas | `CREATE … VIEW` con `DEFINER=` y `SQL SECURITY DEFINER` † |
| `CREATE DATABASE` / `USE` | **No** hay (no se usó `--databases`) |
| Última línea | `-- Dump completed on …`: **confirma que terminó**; si falta, el fichero está truncado |

`(Select-String … "^CREATE TABLE").Count` → **7** (más las tablas de prueba que queden); `"^INSERT INTO"` → **7**.

**Paso 4:** con `--databases` aparecen `CREATE DATABASE … IF NOT EXISTS \`bbdd_videoclub\`` y `USE \`bbdd_videoclub\`;`. Peligro: al restaurarla, el `USE` y los `DROP TABLE IF EXISTS` actúan sobre **producción**.

**Paso 5 · La trampa:** en Windows PowerShell 5.1 `mala.sql` ocupa aproximadamente **el doble** (UTF-16 LE); en PowerShell 7 es UTF-8. Intentar restaurarla en 5.1 da error †.

**Paso 6:** `--where="avalador IS NULL"` → **1 fila** (Ana Ruiz).

### ✏️ Práctica 3.8.c · Restaurar y comprobar la copia

| | Origen | Restaurada |
|---|:-:|:-:|
| Filas de `alquila` | 8 | 8 |
| Filas de `socio` | 5 | 5 |
| Filas de `pelicula` | 6 | 6 |
| `CHECKSUM` (las tres tablas) | un valor por tabla | **el mismo** † |

Demuestra que la copia es **íntegra**, pero no que la aplicación funcione con ella.

- **Vistas restauradas:** deben leer de **las tablas de la base de pruebas**; si apuntaran a `bbdd_videoclub`, leerían datos de producción (se comprueba con `SHOW CREATE VIEW`).
- **Paso 5:** `DROP TABLE alquila` funciona (nada la referencia); se restaura con `mysql.exe -u root -p bbdd_videoclub_test -e "source C:/copias/alquila.sql"` y vuelve a tener **8 filas**.
- **Paso 6 (redactado):** `DROP TABLE socio` en la base de pruebas → ❌ **3730**. Al restaurar **toda** `completa.sql`, funciona aunque las tablas ya existan: `DROP TABLE IF EXISTS` y `FOREIGN_KEY_CHECKS=0` de la cabecera.
- **Paso 8:** una copia no restaurada puede estar vacía, truncada, corrupta o con mala codificación. Otras comprobaciones: **tiempo de restauración** (el RTO real), mensajes de error, fecha y tamaño del fichero, línea `Dump completed`, restauración en otra máquina, consultas de la aplicación sobre la base restaurada y retención.

### ✏️ Práctica 3.8.d · Copias con el asistente de Workbench

| Paso | Resultado esperable |
|---|---|
| 1 | Un `.sql` único |
| 2 | El registro muestra la llamada a `mysqldump.exe` con opciones como `--routines`, `--events`, `--host`, `--port`, `--user`, `--protocol=tcp` y la marca de «Create Dump in a Single Transaction» (`--single-transaction`). † Muchas versiones usan `--default-character-set=utf8` (utf8mb3) |
| 3 | **Un fichero por tabla** más rutinas, eventos y disparadores si se marcan. Ventaja: restaurar una sola tabla sin tocar un fichero enorme |
| 4 | El fichero **no** contiene `INSERT` |
| 5 | La importación crea tablas y filas en `bbdd_videoclub_wb` |
| 6 | En una carpeta de ficheros por tabla **no** debe aparecer `USE bbdd_videoclub;`. Con *Include Create Schema* en un fichero único, **sí**: es el peligro de restaurar sobre producción † |
| 7 | Recuentos iguales a los del origen (8, 5, 6…) |

El **asistente** vale para algo **puntual y visual**; el **script**, para lo **periódico, repetible y desatendido**. El asistente no se puede programar ni versionar y exige una persona delante.

### ✏️ Práctica 3.8.e · Exportar e importar datos

*(Paso 1 corregido: `SELECT id, titulo, productora, nacionalidad, fecha_estreno AS anio, director FROM pelicula ORDER BY titulo;`, para que el asistente de importación pueda cargar la columna obligatoria `productora`.)*

| Paso | Resultado esperable |
|---|---|
| 1 | CSV con **coma** y **cabecera**; JSON como lista de objetos. En Excel en español el CSV con `,` puede salir en **una sola columna** y las tildes rotas si no se importa como UTF-8 |
| 2 | El *Table Data Export Wizard* permite elegir **columnas**, tipo de fichero y **separadores** (aquí `;`) |
| 3 | La **segunda** ejecución da ❌ **1086** *File already exists*. Requisitos de `INTO OUTFILE`: carpeta autorizada (`secure_file_priv`), fichero **inexistente** y privilegio `FILE` |
| 4 | El asistente carga **6 filas** (asignando `anio` → `fecha_estreno`); sin `productora` falla (**1364**) |
| 5 | **4 filas** (las películas españolas); `\N` se carga como `NULL` |
| 6 | Con servidor y ficheros en UTF-8 los acentos salen bien; si salen `Ã³`, se corrige con `CHARACTER SET utf8mb4` o eligiendo **UTF-8** en el asistente |

**Paso 8:** en una **tabla temporal** se puede revisar (duplicados, nulos, formatos, claves foráneas) y repetir sin consecuencias; si se carga directamente en la definitiva y hay un fallo, hay que deshacerlo a mano.

### ✏️ Práctica 3.8.f · *Reverse Engineer* y documentación

| Paso | Resultado esperable |
|---|---|
| 3 | **`alquila`**: PK (`dni`, `id_peli`, `numero`, `fecha_alquiler`); FK `dni` → `socio` y (`id_peli`, `numero`) → `ejemplar`. **Identificativas** (línea continua): `ejemplar`–`pelicula`, `alquila`–`socio`, `alquila`–`ejemplar` y las dos de `actua`. **No identificativas:** `pelicula`–`director` y `socio`–`socio` (reflexiva). Las **vistas** aparecen como objetos, sin líneas de relación † |
| 4 | Cuatro CSV con columnas, claves foráneas, acciones y `CHECK` |
| 5 | `mysqldump --no-data` añade cabecera, `SET …`, `DROP TABLE IF EXISTS` y comentarios `/*!40101 … */`; la definición de la tabla es la que muestra `SHOW CREATE TABLE` |

**Paso 7 · Lo que no aparece en el diagrama:** cuentas y privilegios, el código de las vistas, las reglas `CHECK` (según versión †), los valores por defecto, los supuestos semánticos, los datos y la configuración del servidor.

### ✏️ Práctica 3.8.g · *Forward Engineer*: del diagrama a la base de datos

Estructura esperable del script exportado † (los nombres exactos varían):

```sql
SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0;
SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0;
SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='…';

CREATE SCHEMA IF NOT EXISTS `academia` DEFAULT CHARACTER SET utf8mb4 ;
USE `academia` ;

CREATE TABLE IF NOT EXISTS `academia`.`profesor` ( … );
CREATE TABLE IF NOT EXISTS `academia`.`curso` ( …
  INDEX `fk_curso_profesor_idx` (`id_profesor` ASC) VISIBLE,
  CONSTRAINT `fk_curso_profesor`
    FOREIGN KEY (`id_profesor`) REFERENCES `academia`.`profesor` (`id_profesor`)
    ON DELETE NO ACTION ON UPDATE NO ACTION);
CREATE TABLE IF NOT EXISTS `academia`.`alumno` ( … );
CREATE TABLE IF NOT EXISTS `academia`.`matricula` ( … );

SET SQL_MODE=@OLD_SQL_MODE;
SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS;
SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS;
```

| Punto | Respuesta |
|---|---|
| `SET UNIQUE_CHECKS`, `FOREIGN_KEY_CHECKS`, `SQL_MODE` | Desactivan **temporalmente** las comprobaciones para crear objetos en cualquier orden y las **restauran** al final |
| `CREATE SCHEMA` | Debe llevar **`utf8mb4`**; si no se cambió en el modelo, saldrá el valor por defecto (posiblemente `utf8mb3`) |
| Índices | Uno por cada clave foránea (`fk_…_idx`) y los de `UNIQUE` |
| Claves foráneas | Con nombre generado y `ON DELETE NO ACTION ON UPDATE NO ACTION` |
| Tabla n:m | Workbench la crea con un nombre tipo `alumno_has_curso` y columnas con prefijo de tabla; hay que **renombrarlas** y **añadir** `fecha_matricula` † |

**Paso 7:** al marcar el borrado previo aparece `DROP SCHEMA IF EXISTS \`academia\`;` al principio: **elimina los datos**, por eso se revisa antes de ejecutar.

**Paso 8 · Script de refuerzo** (los nombres de las FK dependen de lo generado):

```sql
USE academia;

ALTER TABLE curso ADD CONSTRAINT chk_curso_precio CHECK (precio >= 0);
ALTER TABLE curso ADD CONSTRAINT chk_curso_nivel
  CHECK (nivel IN ('A1','A2','B1','B2','C1','C2'));

ALTER TABLE matricula DROP FOREIGN KEY fk_matricula_alumno;
ALTER TABLE matricula ADD CONSTRAINT fk_matricula_alumno
  FOREIGN KEY (id_alumno) REFERENCES alumno (id_alumno)
  ON DELETE CASCADE ON UPDATE RESTRICT;

ALTER TABLE matricula DROP FOREIGN KEY fk_matricula_curso;
ALTER TABLE matricula ADD CONSTRAINT fk_matricula_curso
  FOREIGN KEY (id_curso) REFERENCES curso (id_curso)
  ON DELETE RESTRICT ON UPDATE RESTRICT;
```

**Paso 9:** *ventajas del diagrama:* visual, comprensible para un cliente, genera el SQL sin errores de sintaxis, documentación y nombres coherentes. *Inconvenientes:* no cubre todo (`CHECK`, privilegios), nombres generados por la herramienta, riesgo de desincronizar **modelo y base** y dependencia de la versión. **El script es la fuente de verdad** en un proyecto serio.

### ✏️ Práctica 3.8.h · *Synchronize Model*

Script de cambios esperable † (la forma exacta la decide Workbench):

```sql
ALTER TABLE `academia`.`alumno`
ADD COLUMN `telefono` VARCHAR(15) NULL AFTER `email`,
ADD INDEX `idx_alumno_nombre` (`nombre` ASC) VISIBLE;

ALTER TABLE `academia`.`curso`
CHANGE COLUMN `precio` `precio` DECIMAL(10,2) NOT NULL,
ADD COLUMN `activo` TINYINT NOT NULL DEFAULT 1 AFTER `id_profesor`;
```

| Paso | Resultado esperable |
|---|---|
| 3 | `DESCRIBE` muestra las columnas y el tipo nuevos |
| 4 | Al sincronizar **base → modelo**, aparece `fecha_baja` en el diagrama |
| 5 | Workbench propone `DROP TABLE academia.matricula`. **Ignorar** la diferencia conserva la tabla; si se aplicara, se perderían las matrículas |
| 6 | El script se guarda con *Save to File…* de la pantalla de revisión (o con *File → Export → Forward Engineer SQL ALTER Script…*, que requiere un origen con el que comparar †) |

- **Riesgo del `ALTER` automático:** puede **perder datos** (`DROP COLUMN`, reducir un tipo), bloquear tablas grandes y aplicarse sin que nadie lo haya leído.
- **Antes:** copia de seguridad, prueba en una base de pruebas y script revisado.
- **Ventaja del script versionado:** se **revisa**, se **repite** en todos los entornos, queda en el **historial** y se puede preparar su reverso.

### ✏️ Práctica 3.8.i · Script de copia automático

Huecos del script: `--login-path=copias`; `exit 1`; `AddDays(-7)`.

Mejora recomendada (si la copia falla, borrar el fichero parcial):

```powershell
if ($LASTEXITCODE -ne 0) {
    Add-Content $log "$(Get-Date -Format s) ERROR  código $LASTEXITCODE"
    if (Test-Path $fichero) { Remove-Item $fichero }
    exit 1
}
```

| Paso | Resultado esperable |
|---|---|
| 2 | Fichero `bbdd_videoclub_AAAAMMDD_HHmm.sql` y una línea `OK` en `copia.log` |
| 3 | Con un *login path* inexistente `mysqldump` no encuentra credenciales y falla (**1045**): el log registra `ERROR` con un código distinto de 0 y el script termina con `exit 1` |
| 4 | El fichero de 2020 **se elimina**; los recientes, no |
| 5 | `schtasks /Query … /V /FO LIST` muestra el estado y el **último resultado** (`0` si fue bien); los nombres de campo salen en español en Windows en español † |
| 6 | Recuentos de la restauración iguales a los del origen |

⚠️ Por defecto la tarea solo se ejecuta **con la sesión del usuario iniciada**; para ejecutarla sin sesión hay que indicar usuario y contraseña (`/RU`, `/RP`). El *login path* pertenece **al usuario que lo creó**: la tarea debe ejecutarse con ese mismo usuario.

**Paso 9:** **RPO** de **24 h** (una copia nocturna). Para cumplir **3-2-1** faltan un **segundo soporte** y una copia **fuera del equipo**. Para enterarse de un fallo: **alerta** al fallar, revisión periódica del log, comprobar fecha y tamaño de la última copia y **simulacro de restauración** mensual.

### ✏️ Práctica 3.8.j · Proyecto integrador del RA2

**Matriz CA → evidencia** (formato esperable):

| CA | Evidencia |
|---|---|
| **CA2.1** Formato de almacenamiento | `01_estructura.sql`: `ENGINE = InnoDB`, `utf8mb4`; `SHOW TABLE STATUS`; tamaño del `.ibd` |
| **CA2.2** Tablas y relaciones | `01_estructura.sql` (tablas y FK); diagrama EER |
| **CA2.3** Tipos de datos | Tabla de decisiones con justificación en `documentacion.md` |
| **CA2.4** Claves | PK, `UNIQUE` e índices del script; `SHOW INDEX` |
| **CA2.5** Restricciones | `NOT NULL`, `DEFAULT`, `CHECK`, `ON DELETE`/`ON UPDATE`; pruebas de error |
| **CA2.6** Vistas | `02_vistas.sql`; `information_schema.VIEWS` |
| **CA2.7** Usuarios y privilegios | `03_seguridad.sql`; matriz de permisos; `SHOW GRANTS` |
| **CA2.8** Asistentes y lenguajes | `modelo.mwb`, diagrama, `copia.ps1`, prueba de restauración; uso de DDL, DCL, DML y DQL |

| Criterio de calidad | Qué se mira |
|---|---|
| **Reproducibilidad** | `00_reset.sql` + `01` a `04` funcionan sin errores en un servidor limpio |
| **Coherencia** | Los nombres, tipos y reglas del diagrama coinciden con los del script |
| **Mínimo privilegio** | Ningún perfil de lectura tiene permiso sobre las tablas; ninguna cuenta con `*.*` ni host `'%'` |
| **Pruebas** | Una permitida y una prohibida por perfil, y los errores provocados con su código |
| **Copia** | `copia.ps1` sin contraseña en claro, con registro y retención, y **restauración probada** |
| **Documentación** | Matriz de permisos, política de copias con RPO y RTO y **supuestos semánticos** no implantados |
| **Prueba cruzada** | El compañero reproduce el proyecto sin ayuda y la lista de fallos se ha corregido |

**Errores habituales:** vistas con `JOIN` (no es el objetivo), `ON DELETE CASCADE` en tablas con historial, copias con `--databases` restauradas sobre producción, contraseñas en el script, falta de `DROP … IF EXISTS`, un perfil de lectura con acceso a `socio` y diagrama sin actualizar.

| Rúbrica 3.8.j (10 puntos) | Puntos |
|---|:-:|
| `01_estructura.sql`: tipos, claves, relaciones y restricciones (CA2.1 a CA2.5) | 2,5 |
| `02_vistas.sql`: cuatro vistas de una tabla (con `CHECK OPTION`, `INVOKER` y vista sobre vista) | 1 |
| `03_seguridad.sql`: perfiles, rol y cuenta de copias con mínimo privilegio | 1,5 |
| `04_datos.sql` y `00_reset.sql` reejecutables | 0,5 |
| `copia.ps1` y **restauración probada** | 1,5 |
| Modelo (`.mwb`), diagrama y ficha técnica con **supuestos semánticos** | 1 |
| `pruebas.md` con errores provocados y verificación de permisos | 1 |
| `matriz_CA.md` completa y **prueba cruzada** | 1 |

| Rúbrica de la entrega del 3.8 (10 puntos) | Puntos |
|---|:-:|
| Ejercicios 3.8.a a 3.8.h | 2,5 |
| Prácticas 3.8.a a 3.8.c (credenciales, copias y restauración) | 2 |
| Prácticas 3.8.d y 3.8.e (asistente, exportar e importar) | 1 |
| Prácticas 3.8.f a 3.8.h (*Reverse*, *Forward*, *Synchronize*) | 1,5 |
| Práctica 3.8.i (copia programada) | 1 |
| Práctica 3.8.j (proyecto integrador) | 2 |

---

# Anexo · Códigos de error de la unidad

| Código | Mensaje (resumido) | Dónde aparece |
|:-:|---|---|
| **1044** | Access denied … to database | 3.7: sin privilegios sobre la base de datos |
| **1045** | Access denied for user (using password…) | 3.7: identidad (usuario, host o contraseña) |
| **1046** | No database selected | 3.0.12: falta `USE` |
| **1048** | Column cannot be null | 3.5: `NULL` en columna `NOT NULL` |
| **1050** | Table already exists | 3.3, 3.6: tabla o vista con ese nombre |
| **1054** | Unknown column | 3.0.12, 3.7: texto sin comillas o columna inexistente |
| **1060** | Duplicate column name | 3.6: alias repetidos en una vista |
| **1061** | Duplicate key name | 3.4: índice con nombre repetido |
| **1062** | Duplicate entry | 3.2 a 3.4: PK o `UNIQUE` repetida |
| **1064** | Syntax error | Todo el módulo |
| **1068** | Multiple primary key defined | 3.4 |
| **1075** | Only one auto column and it must be a key | 3.4 |
| **1091** | Can't DROP; check that column/key exists | 3.4 |
| **1130** | Host not allowed to connect | 3.7: no hay cuenta para ese host |
| **1136** | Column count doesn't match value count | 3.0.12 |
| **1138** | Invalid use of NULL value | 3.5: `NOT NULL` sobre columna con nulos |
| **1142** | Command denied … for table | 3.7: falta privilegio de tabla o vista |
| **1143** | Command denied … for column | 3.7: falta privilegio de columna |
| **1146** | Table doesn't exist | 3.0.12 |
| **1175** | Safe update mode | 3.0.12, 3.4: `UPDATE`/`DELETE` sin clave |
| **1227** | Access denied; you need the … privilege | 3.7 |
| **1264** | Out of range value | 3.2 |
| **1290** | Server is running with `--secure-file-priv` | 3.1, 3.8: fichero fuera de la carpeta autorizada |
| **1292** | Incorrect date value | 3.2 |
| **1356** | View references invalid table(s) or column(s) | 3.6 |
| **1364** | Field doesn't have a default value | 3.5 |
| **1366** | Incorrect integer value | 3.2 |
| **1369** | CHECK OPTION failed | 3.6 |
| **1396** | Operation CREATE USER failed | 3.7 |
| **1406** | Data too long for column | 3.2 |
| **1423 †** | Field of view underlying table doesn't have a default value | 3.6 |
| **1449** | The user specified as a definer does not exist | 3.6, 3.7 |
| **1451** | Cannot delete or update a parent row | 3.3, 3.5 |
| **1452** | Cannot add or update a child row | 3.3, 3.5 |
| **1553** | Cannot drop index: needed in a foreign key constraint | 3.4 |
| **1701** | Cannot truncate a table referenced in a foreign key | 3.3 |
| **1819 †** | Password does not satisfy the policy | 3.7 |
| **1822** | Failed to add FK: missing index | 3.3, 3.4 |
| **1824** | Failed to open the referenced table | 3.3 |
| **1830 †** | Column cannot be NOT NULL: needed in FK `SET NULL` | 3.5 |
| **2003** | Can't connect to MySQL server (10060 tiempo agotado / 10061 rechazada) | 3.7 |
| **3118 †** | Account is locked | 3.7 |
| **3730** | Cannot drop table referenced by a foreign key | 3.3, 3.8 |
| **3780** | Referencing and referenced columns are incompatible | 3.3 |
| **3819** | Check constraint is violated | 3.5 |
| **3823 †** | Column cannot be used in a CHECK: needed in a FK referential action | 3.5 |
| **6125** | Failed to add FK: missing unique key (MySQL 8.4) | 3.3 |

*Fin del solucionario.*
