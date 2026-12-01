-- ============================================================================
-- PROYECTO INTEGRADOR: ventas_tech_db
-- PRE-ENTREGA MÓDULO 3: Script SQL para esquema normalizado (3NF) y datos iniciales
-- Autor: Yolger Garcia
-- ============================================================================

-- ============================================================================
-- SECCIÓN 0: CREACION DE LA BASE DE DATOS (ventas_tech_db)
-- Se crea la base de datos y tras crease se selecciona usando el USE para 
-- trabajar sobre esta y no otra base de datos
-- ============================================================================

Create database ventas_tech_db;
Use ventas_tech_db;

-- ============================================================================
-- SECCIÓN 1: LIMPIEZA DE TABLAS EXISTENTES (DROP TABLES)
-- Se eliminan en orden inverso a sus dependencias (primero la tabla de hechos
-- con claves foráneas y luego las tablas maestras/dimensiones).
-- ============================================================================

DROP TABLE if EXISTS ventas;
DROP TABLE IF EXISTS productos;
DROP TABLE IF EXISTS clientes;
DROP TABLE IF EXISTS categorias;

-- ============================================================================
-- SECCIÓN 2: CREACION DE LAS TABLAS (CREATE TABLES)
-- Se crean las tablas en order a sus dependencias (primero las tablas 
-- maestras/dimensiones y luego la tabla de hechos con claves foráneas).
-- ============================================================================

Create table Categorias
(id_categoria INT PRIMARY KEY,
Nombre_Categoria Varchar(50) NOT NULL,
Descripcion varchar(200));

Create table Clientes
(id_cliente INT PRIMARY KEY,
nombre Varchar(100) NOT NULL,
email varchar(100) Unique,
ciudad varchar(50),
fecha_registro Date NOT NULL);

Create table Productos
(id_producto INT PRIMARY KEY,
nombre_producto Varchar(100) NOT NULL,
id_categoria INT,
Foreign Key (id_categoria)  references Categorias(id_categoria),
Precio Decimal(10,2) NOT NULL,
Stock INT Default 0,
Activo BIT Default 1);

Create table Ventas
(id_venta INT PRIMARY KEY,
id_cliente INT,
Foreign Key (id_cliente)  references Clientes(id_cliente),
id_producto INT,
Foreign Key (id_producto)  references Productos(id_producto),
Cantidad INT NOT NULL,
Precio_Unitario Decimal(10,2) NOT NULL,
fecha_venta Date NOT NULL);

-- ============================================================================
-- SECCIÓN 3: INGRESAR DATOS A LAS TABLAS (INSERT DATA)
-- Se realiza la insersion de data a las tablas como se indica en el entregable
-- ============================================================================

-- categorias — 4 registros

INSERT INTO categorias (id_categoria, nombre_categoria, descripcion) VALUES
  (1, 'Computación',    'Laptops, PCs y monitores'),
  (2, 'Accesorios',     'Periféricos y complementos'),
  (3, 'Audio',          'Auriculares y parlantes'),
  (4, 'Almacenamiento', 'Discos y memorias');

-- clientes — 5 registros 

INSERT INTO clientes (id_cliente, nombre, email, ciudad, fecha_registro) VALUES
  (1, 'María López',  'maria@mail.com',  'Buenos Aires', '2024-01-05'),
  (2, 'Carlos Ruiz',  'carlos@mail.com', 'Córdoba',      '2024-01-10'),
  (3, 'Ana Gómez',    'ana@mail.com',    'Rosario',      '2024-02-01'),
  (4, 'Pedro Sanz',   'pedro@mail.com',  'Mendoza',      '2024-02-15'),
  (5, 'Laura Torres', 'laura@mail.com',  'Tucumán',      '2024-03-01');

-- productos — 6 registros

INSERT INTO productos (id_producto, nombre_producto, id_categoria, precio, stock, activo) VALUES
  (1, 'Laptop Pro 15',      1, 1200.00, 15, 1),
  (2, 'Mouse Inalámbrico',  2,   28.00, 80, 1),
  (3, 'Monitor 4K 27',      1,  450.00, 12, 1),
  (4, 'Auriculares BT Pro', 3,  120.00, 35, 1),
  (5, 'SSD Externo 1TB',    4,  130.00, 18, 1),
  (6, 'Teclado Mecánico',   2,   95.00, 40, 1);

-- ventas — 10 registros

INSERT INTO ventas (id_venta, id_cliente, id_producto, cantidad, precio_unitario, fecha_venta) VALUES
  ( 1, 1, 1, 2, 1200.00, '2024-03-05'),
  ( 2, 2, 2, 5,   28.00, '2024-03-06'),
  ( 3, 3, 3, 1,  450.00, '2024-03-07'),
  ( 4, 1, 4, 2,  120.00, '2024-03-08'),
  ( 5, 4, 5, 3,  130.00, '2024-03-10'),
  ( 6, 2, 6, 4,   95.00, '2024-03-11'),
  ( 7, 5, 1, 1, 1200.00, '2024-03-12'),
  ( 8, 3, 2, 8,   28.00, '2024-03-13'),
  ( 9, 4, 4, 1,  120.00, '2024-03-14'),
  (10, 5, 3, 2,  450.00, '2024-03-15');

-- ============================================================================
-- SECCIÓN 4: CONFIRMA CON SELECT * FROM RESULTADOS DE DATOS (VALIDACIÓN)
-- Se realiza la validacion de los datos en las tablas confirmandon que datos 
-- tenemos o areasde opotunidad hay en la consulta
-- ============================================================================

SELECT * FROM categorias;   -- esperado: 4 filas
SELECT * FROM clientes;     -- esperado: 5 filas
SELECT * FROM productos;    -- esperado: 6 filas
SELECT * FROM ventas;       -- esperado: 10 filas