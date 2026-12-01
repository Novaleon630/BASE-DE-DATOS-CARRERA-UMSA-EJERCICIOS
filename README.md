# 🗄️ Prácticas de Consultas SQL - Nivel 1 (`BDCARRERA`)

Repositorio dedicado exclusivamente a la resolución de ejercicios prácticos de **SQL** utilizando **Oracle Database Express Edition**[cite: 2]. El objetivo de este proyecto es dominar la extracción, filtrado y análisis de datos relacionales en un entorno académico[cite: 2].

---

## 🏗️ Modelo de Base de Datos

Las consultas están desarrolladas sobre el esquema de usuario **`BDCARRERA`**, compuesto por las siguientes **6 entidades principales**[cite: 2]:

| Tabla | Descripción |
| :--- | :--- |
| **`AULA`** | Registro de espacios físicos, capacidad y ubicación de las aulas[cite: 2]. |
| **`DOCENTE`** | Información de los profesores asignados a las distintas asignaturas[cite: 2]. |
| **`ESTUDIANTE`** | Datos personales y académicos de los alumnos registrados[cite: 2]. |
| **`MATERIA`** | Catálogo de asignaturas, siglas y carga horaria de la carrera[cite: 2]. |
| **`PARALELO`** | Grupos o secciones abiertas por materia, docente y aula asignada[cite: 2]. |
| **`INSCRITO`** | Tabla intermedia que gestiona la matriculación de estudiantes en cada paralelo[cite: 2]. |

---

## 🧠 Conceptos y Técnicas Aplicadas

En el archivo [`ejercicios_nivel1.sql`](./ejercicios_nivel1.sql) se ponen en práctica distintas cláusulas y operadores fundamentales de SQL[cite: 1]:

* **Consultas de Selección y Filtrado:** Uso de `SELECT`, `DISTINCT`, operadores relacionales/lógicos (`WHERE`, `AND`, `OR`, `IN`, `BETWEEN`, `LIKE`) y ordenamiento (`ORDER BY`).
* **Producto Cartesiano y Combinación de Tablas:** Cruce de información entre múltiples entidades mediante producto cartesiano tradicional (`FROM tabla1, tabla2 WHERE...`) y composiciones (`INNER JOIN`, `LEFT JOIN`).
* **Funciones de Agrupación y Agregación:** Resumen estadístico de registros utilizando `COUNT()`, `SUM()`, `AVG()`, `MAX()` y `MIN()`.
* **Agrupamiento Avanzado:** Segmentación de resultados con `GROUP BY` y filtrado de grupos mediante `HAVING`.
* **Funciones de Fila Única:** Manipulación de cadenas de texto, fechas y manejo de valores nulos (`NVL`, `UPPER`, `LOWER`, etc.).

---

## 🛠️ Entorno de Desarrollo

* **Motor de Base de Datos:** Oracle Database Express Edition (XE)[cite: 2]
* **Esquema:** `BDCARRERA`[cite: 2]
* **Lenguaje:** SQL (Oracle Dialect)

---

## 📂 Estructura del Repositorio

```text
├── ejercicios_nivel1.sql   # Script con las consultas resueltas y comentadas[cite: 1]
└── README.md               # Documentación del repositorio
