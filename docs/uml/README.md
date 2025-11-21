# Sistema de Gestión de Libros y Fichas Bibliográficas

## Trabajo Práctico Integrador - Programación 2

### Descripción del Proyecto

Aplicación de consola en Java que permite gestionar Libros y sus Fichas Bibliográficas usando una relación 1:1 unidireccional (un libro puede tener a lo sumo una ficha asociada).

El dominio elegido de la consigna es:

Libro → FichaBibliografica

### Objetivos Académicos

El trabajo integra los siguientes conceptos de la materia:

- **Arquitectura en Capas**
  - `config/` conexión a la base de datos (DatabaseConnection)
  - `entities/` entidades (BaseEntity, Libro, FichaBibliografica)
  - `dao/` interfaces y DAOs JDBC (GenericDao, LibroDao, FichaBibliograficaDao)
  - `service/` reglas de negocio y transacciones (LibroServiceImpl, etc.)
  - `main/` menú de consola (AppMenu, Main)

- **Programación Orientada a Objetos**
  - Clase base abstracta `BaseEntity` con id y eliminado (baja lógica)
  - Libro contiene una referencia a FichaBibliografica
  - Encapsulamiento, getters/setters y toString() legible

- **Persistencia de Datos con JDBC**
  - PreparedStatement en todas las consultas
  - Manejo de claves autogeneradas (AUTO_INCREMENT)
  - Transacciones: setAutoCommit(false), commit(), rollback()

El desarrollo de este sistema permite practicar y consolidar los siguientes conceptos clave:

## Funcionalidades Implementadas

El sistema permite gestionar las siguientes operaciones:

- Gestión de Libros
  - Crear un libro con su ficha bibliográfica en una sola operación transaccional
  - Listar todos los libros activos (no eliminados)
  - Buscar libros por título o autor
  - Actualizar datos de un libro
  - Eliminar un libro con baja lógica (eliminado = TRUE)

- Gestión de Fichas Bibliográficas
  - Crear fichas bibliográficas de forma independiente
  - Listar todas las fichas bibliográficas activas
  - (Opcionalmente ampliable): buscar por ISBN, actualizar o eliminar fichas

- Transacciones
  - La opción “Crear libro + ficha (transaccional)” abre una transacción:
    - Crea primero la ficha bibliográfica
    - Luego crea el libro asociado
    - Si ocurre un error (por ejemplo, ISBN duplicado), se ejecuta rollback()
    - Si todo sale bien, se confirma con commit()

## Características Principales

- Relación 1:1 unidireccional: Libro referencia a FichaBibliografica
- Baja lógica mediante campo eliminado
- CRUD completo de Libros y creación/listado de Fichas
- Búsqueda de libros por título o autor (coincidencias parciales)
- Transacciones JDBC con commit/rollback
- Protección contra SQL injection usando PreparedStatement
- Arquitectura en capas con responsabilidades bien separadas

### Instalación

1. Configurar Base de Datos

Ejecutar este script en MySQL Workbench (o usar el archivo sql/create_db.sql):

Opcional: Ejecutar sql/insert_data.sql para insertar datos de prueba.

2. Configurar credenciales (config.properties)

Ubicado en src/config.properties:

db.url=jdbc:mysql://localhost:3306/dbtpi3?useSSL=false&serverTimezone=UTC
db.user=root
db.password=tu_password

### Ejecución

Opción 1 — Desde archivo .bat (Windows)

El proyecto incluye run.bat, simplemente ejecutar:

run.bat

Opción 2 — Manual con Java

java -cp "bin;lib/mysql-connector-j-9.5.0.jar" tpi.biblioteca.main.Main