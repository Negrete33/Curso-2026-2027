-- Ejercicio 1 Ordenes
CREATE DATABASE ej1_ordenes CHARACTER SET utf8mb4;
USE ej1_ordenes;

CREATE TABLE Clientes (
    id_cliente INT,
    nom_cliente VARCHAR(50),
    estado VARCHAR(30),
    CONSTRAINT pk_clientes PRIMARY KEY (id_cliente)
);

CREATE TABLE Ordenes (
    id_orden INT,
    fecha DATE,
    id_cliente INT,
    CONSTRAINT pk_ordenes PRIMARY KEY (id_orden),
    CONSTRAINT fk_ordenes_clientes FOREIGN KEY (id_cliente) REFERENCES Clientes(id_cliente)
);

CREATE TABLE Articulos (
    num_art INT,
    nom_art VARCHAR(50),
    precio DECIMAL(8,2),
    CONSTRAINT pk_articulos PRIMARY KEY (num_art),
    CONSTRAINT ck_articulos_precio CHECK (precio > 0)
);

CREATE TABLE Orden_Articulo (
    id_orden INT,
    num_art INT,
    cant INT,
    CONSTRAINT pk_orden_articulo PRIMARY KEY (id_orden, num_art),
    CONSTRAINT ck_orden_articulo_cant CHECK (cant > 0),
    CONSTRAINT fk_orden_articulo_ordenes FOREIGN KEY (id_orden) REFERENCES Ordenes(id_orden),
    CONSTRAINT fk_orden_articulo_articulos FOREIGN KEY (num_art) REFERENCES Articulos(num_art)
);


-- Ejercicio 2 Vino
CREATE DATABASE ej2_vino CHARACTER SET utf8mb4;
USE ej2_vino;

CREATE TABLE Catador (
    dni_catador VARCHAR(9),
    nombre VARCHAR(50),
    experiencia VARCHAR(100),
    dni_conyuge VARCHAR(9),
    fecha_nacimiento DATE,
    CONSTRAINT pk_catador PRIMARY KEY (dni_catador)
);

CREATE TABLE Vino (
    nom_vino VARCHAR(50),
    anyada YEAR,
    precio DECIMAL(8,2),
    bodega VARCHAR(50),
    tipo_vino ENUM('tinto','blanco','rosado','espumoso'),
    CONSTRAINT pk_vino PRIMARY KEY (nom_vino)
);

CREATE TABLE Cata (
    dni_catador VARCHAR(9),
    nom_vino VARCHAR(50),
    nota_aromas INT,
    nota_sabor INT,
    CONSTRAINT pk_cata PRIMARY KEY (dni_catador, nom_vino),
    CONSTRAINT ck_cata_nota_aromas CHECK (nota_aromas >= 0 AND nota_aromas <= 10),
    CONSTRAINT ck_cata_nota_sabor CHECK (nota_sabor >= 0 AND nota_sabor <= 10),
    CONSTRAINT fk_cata_catador FOREIGN KEY (dni_catador) REFERENCES Catador(dni_catador),
    CONSTRAINT fk_cata_vino FOREIGN KEY (nom_vino) REFERENCES Vino(nom_vino)
);

CREATE TABLE Composicion (
    nom_vino VARCHAR(50),
    tipo_uva VARCHAR(30),
    porcentaje INT,
    CONSTRAINT pk_composicion PRIMARY KEY (nom_vino, tipo_uva),
    CONSTRAINT ck_composicion_porcentaje CHECK (porcentaje >= 1 AND porcentaje <= 100),
    CONSTRAINT fk_composicion_vino FOREIGN KEY (nom_vino) REFERENCES Vino(nom_vino)
);

-- Modificaciones
-- a
ALTER TABLE Cata DROP CONSTRAINT ck_cata_nota_aromas;
ALTER TABLE Cata DROP CONSTRAINT ck_cata_nota_sabor;
ALTER TABLE Cata ADD CONSTRAINT ck_cata_nota_aromas CHECK (nota_aromas >= 5 AND nota_aromas <= 10);
ALTER TABLE Cata ADD CONSTRAINT ck_cata_nota_sabor CHECK (nota_sabor >= 5 AND nota_sabor <= 10);

-- b
ALTER TABLE Vino MODIFY anyada DATE;

-- c
ALTER TABLE Catador DROP COLUMN dni_conyuge;


-- Ejercicio 3 Hotel
CREATE DATABASE ej3_hotel CHARACTER SET utf8mb4;
USE ej3_hotel;

CREATE TABLE Tipo_Habitacion (
    cod_tipo INT,
    desc_tipo VARCHAR(100),
    precio_noche DECIMAL(8,2),
    CONSTRAINT pk_tipo_habitacion PRIMARY KEY (cod_tipo),
    CONSTRAINT ck_tipo_habitacion_precio_noche CHECK (precio_noche > 0)
);

CREATE TABLE Habitacion (
    num_hab INT,
    planta INT,
    cod_tipo INT NOT NULL,
    CONSTRAINT pk_habitacion PRIMARY KEY (num_hab),
    CONSTRAINT fk_habitacion_tipo_habitacion FOREIGN KEY (cod_tipo) REFERENCES Tipo_Habitacion(cod_tipo)
);

CREATE TABLE Huesped (
    dni VARCHAR(20),
    nombre VARCHAR(30),
    apellidos VARCHAR(60),
    nacionalidad VARCHAR(30),
    CONSTRAINT pk_huesped PRIMARY KEY (dni)
);

CREATE TABLE Idioma_Huesped (
    dni VARCHAR(20),
    idioma VARCHAR(30),
    CONSTRAINT pk_idioma_huesped PRIMARY KEY (dni, idioma),
    CONSTRAINT fk_idioma_huesped_huesped FOREIGN KEY (dni) REFERENCES Huesped(dni)
);

CREATE TABLE Agencia (
    cod_agencia INT,
    nom_agencia VARCHAR(50),
    comision DECIMAL(5,2),
    CONSTRAINT pk_agencia PRIMARY KEY (cod_agencia),
    CONSTRAINT ck_agencia_comision CHECK (comision >= 0 AND comision <= 100)
);

CREATE TABLE Reserva (
    dni VARCHAR(20),
    num_hab INT,
    fecha_entrada DATE,
    fecha_salida DATE,
    cod_agencia INT,
    CONSTRAINT pk_reserva PRIMARY KEY (dni, num_hab, fecha_entrada),
    CONSTRAINT ck_reserva_fecha_salida CHECK (fecha_salida > fecha_entrada),
    CONSTRAINT fk_reserva_huesped FOREIGN KEY (dni) REFERENCES Huesped(dni),
    CONSTRAINT fk_reserva_habitacion FOREIGN KEY (num_hab) REFERENCES Habitacion(num_hab),
    CONSTRAINT fk_reserva_agencia FOREIGN KEY (cod_agencia) REFERENCES Agencia(cod_agencia)
);

-- Modificaciones
-- a
ALTER TABLE Reserva DROP CONSTRAINT fk_reserva_agencia;
ALTER TABLE Reserva DROP COLUMN cod_agencia;
DROP TABLE Agencia;

-- b
ALTER TABLE Huesped ADD email VARCHAR(100);
ALTER TABLE Huesped ADD CONSTRAINT un_huesped_email UNIQUE (email);

-- c
ALTER TABLE Reserva DROP CONSTRAINT ck_reserva_fecha_salida;
ALTER TABLE Reserva ADD CONSTRAINT ck_reserva_fecha_salida CHECK (fecha_salida >= fecha_entrada);


-- Ejercicio 4 Transportes
CREATE DATABASE ej4_transportes CHARACTER SET utf8mb4;
USE ej4_transportes;

CREATE TABLE Camionero (
    dni VARCHAR(9),
    nombre VARCHAR(50),
    telefono VARCHAR(9),
    direccion VARCHAR(100),
    salario DECIMAL(8,2),
    poblacion VARCHAR(50),
    CONSTRAINT pk_camionero PRIMARY KEY (dni),
    CONSTRAINT ck_camionero_salario CHECK (salario > 0)
);

CREATE TABLE Provincia (
    codigo INT,
    nombre VARCHAR(30),
    CONSTRAINT pk_provincia PRIMARY KEY (codigo)
);

CREATE TABLE Paquete (
    codigo INT,
    descripcion VARCHAR(100),
    destinatario VARCHAR(50),
    direccion_destinatario VARCHAR(100),
    camionero VARCHAR(9) NOT NULL,
    provincia INT NOT NULL,
    CONSTRAINT pk_paquete PRIMARY KEY (codigo),
    CONSTRAINT fk_paquete_camionero FOREIGN KEY (camionero) REFERENCES Camionero(dni),
    CONSTRAINT fk_paquete_provincia FOREIGN KEY (provincia) REFERENCES Provincia(codigo)
);

CREATE TABLE Modelo_Camion (
    modelo VARCHAR(30),
    tipo VARCHAR(30),
    potencia INT,
    CONSTRAINT pk_modelo_camion PRIMARY KEY (modelo),
    CONSTRAINT ck_modelo_camion_potencia CHECK (potencia > 0)
);

CREATE TABLE Camion (
    matricula VARCHAR(7),
    modelo VARCHAR(30) NOT NULL,
    CONSTRAINT pk_camion PRIMARY KEY (matricula),
    CONSTRAINT fk_camion_modelo_camion FOREIGN KEY (modelo) REFERENCES Modelo_Camion(modelo)
);

CREATE TABLE Conduce (
    camionero VARCHAR(9),
    camion VARCHAR(7),
    fecha DATE,
    CONSTRAINT pk_conduce PRIMARY KEY (camionero, camion, fecha),
    CONSTRAINT fk_conduce_camionero FOREIGN KEY (camionero) REFERENCES Camionero(dni),
    CONSTRAINT fk_conduce_camion FOREIGN KEY (camion) REFERENCES Camion(matricula)
);

-- Modificaciones
-- a
ALTER TABLE Camionero DROP CONSTRAINT ck_camionero_salario;
ALTER TABLE Camionero ADD CONSTRAINT ck_camionero_salario CHECK (salario >= 1000 AND salario <= 5000);

-- b
ALTER TABLE Conduce RENAME TO Conduccion;

-- c
ALTER TABLE Camionero MODIFY telefono VARCHAR(9) NOT NULL;


-- Ejercicio 5 IES
CREATE DATABASE ej5_ies CHARACTER SET utf8mb4;
USE ej5_ies;

CREATE TABLE Profesor (
    dni VARCHAR(9),
    nombre VARCHAR(50),
    direccion VARCHAR(100),
    telefono VARCHAR(9),
    CONSTRAINT pk_profesor PRIMARY KEY (dni)
);

CREATE TABLE Modulo (
    codigo INT,
    nombre VARCHAR(50),
    profesor VARCHAR(9) NOT NULL,
    CONSTRAINT pk_modulo PRIMARY KEY (codigo),
    CONSTRAINT fk_modulo_profesor FOREIGN KEY (profesor) REFERENCES Profesor(dni)
);

CREATE TABLE Curso (
    codigo INT,
    nombre VARCHAR(50),
    delegado INT NOT NULL,
    CONSTRAINT pk_curso PRIMARY KEY (codigo),
    CONSTRAINT un_curso_delegado UNIQUE (delegado)
);

CREATE TABLE Alumno (
    num_expediente INT,
    nombre VARCHAR(30),
    apellidos VARCHAR(60),
    fecha_nacimiento DATE,
    curso INT NOT NULL,
    CONSTRAINT pk_alumno PRIMARY KEY (num_expediente),
    CONSTRAINT fk_alumno_curso FOREIGN KEY (curso) REFERENCES Curso(codigo)
);

ALTER TABLE Curso ADD CONSTRAINT fk_curso_alumno FOREIGN KEY (delegado) REFERENCES Alumno(num_expediente);

CREATE TABLE Matricula (
    modulo INT,
    alumno INT,
    CONSTRAINT pk_matricula PRIMARY KEY (modulo, alumno),
    CONSTRAINT fk_matricula_modulo FOREIGN KEY (modulo) REFERENCES Modulo(codigo),
    CONSTRAINT fk_matricula_alumno FOREIGN KEY (alumno) REFERENCES Alumno(num_expediente)
);

-- Modificaciones
-- a
ALTER TABLE Alumno ADD email VARCHAR(100) NOT NULL;

-- b
ALTER TABLE Curso MODIFY delegado INT NULL;

-- c
DROP TABLE Matricula;


-- Ejercicio 6 Clinica
CREATE DATABASE ej6_clinica CHARACTER SET utf8mb4;
USE ej6_clinica;

CREATE TABLE Poblacion (
    poblacion VARCHAR(50),
    provincia VARCHAR(30),
    CONSTRAINT pk_poblacion PRIMARY KEY (poblacion)
);

CREATE TABLE Codigo_Postal (
    cp VARCHAR(5),
    poblacion VARCHAR(50) NOT NULL,
    CONSTRAINT pk_codigo_postal PRIMARY KEY (cp),
    CONSTRAINT fk_codigo_postal_poblacion FOREIGN KEY (poblacion) REFERENCES Poblacion(poblacion)
);

CREATE TABLE Paciente (
    codigo INT,
    nombre VARCHAR(30),
    apellidos VARCHAR(60),
    telefono VARCHAR(9),
    fecha_nacimiento DATE,
    direccion VARCHAR(100),
    cp VARCHAR(5) NOT NULL,
    CONSTRAINT pk_paciente PRIMARY KEY (codigo),
    CONSTRAINT fk_paciente_codigo_postal FOREIGN KEY (cp) REFERENCES Codigo_Postal(cp)
);

CREATE TABLE Medico (
    codigo INT,
    nombre VARCHAR(30),
    apellidos VARCHAR(60),
    telefono VARCHAR(9),
    especialidad VARCHAR(50),
    CONSTRAINT pk_medico PRIMARY KEY (codigo)
);

CREATE TABLE Ingreso (
    paciente INT,
    codigo INT,
    fecha_ingreso DATE,
    num_habitacion INT,
    cama VARCHAR(5),
    medico INT NOT NULL,
    CONSTRAINT pk_ingreso PRIMARY KEY (paciente, codigo),
    CONSTRAINT fk_ingreso_paciente FOREIGN KEY (paciente) REFERENCES Paciente(codigo),
    CONSTRAINT fk_ingreso_medico FOREIGN KEY (medico) REFERENCES Medico(codigo)
);

-- Modificaciones
-- a
ALTER TABLE Codigo_Postal DROP CONSTRAINT fk_codigo_postal_poblacion;
DROP TABLE Poblacion;

-- b
ALTER TABLE Ingreso MODIFY cama ENUM('A','B');

-- c
ALTER TABLE Ingreso MODIFY fecha_ingreso DATETIME;


-- Ejercicio 7 Hijos
CREATE DATABASE ej7_hijos CHARACTER SET utf8mb4;
USE ej7_hijos;

CREATE TABLE Persona (
    dni VARCHAR(9),
    nombre VARCHAR(50),
    direccion VARCHAR(100),
    telefono VARCHAR(9),
    progenitor VARCHAR(9) NOT NULL,
    CONSTRAINT pk_persona PRIMARY KEY (dni),
    CONSTRAINT fk_persona_persona FOREIGN KEY (progenitor) REFERENCES Persona(dni)
);

-- Modificaciones
-- a
ALTER TABLE Persona ADD fecha_nacimiento DATE;
ALTER TABLE Persona ADD CONSTRAINT ck_persona_fecha_nacimiento CHECK (fecha_nacimiento >= '1900-01-01');

-- b
ALTER TABLE Persona DROP CONSTRAINT fk_persona_persona;
ALTER TABLE Persona DROP COLUMN progenitor;


-- Ejercicio 8 Biblioteca
CREATE DATABASE ej8_biblioteca CHARACTER SET utf8mb4;
USE ej8_biblioteca;

CREATE TABLE Autor (
    codigo INT,
    nombre VARCHAR(50),
    CONSTRAINT pk_autor PRIMARY KEY (codigo)
);

CREATE TABLE Libro (
    codigo INT,
    titulo VARCHAR(100),
    isbn VARCHAR(13) NOT NULL,
    editorial VARCHAR(50),
    num_paginas INT,
    CONSTRAINT pk_libro PRIMARY KEY (codigo),
    CONSTRAINT un_libro_isbn UNIQUE (isbn),
    CONSTRAINT ck_libro_num_paginas CHECK (num_paginas > 0)
);

CREATE TABLE Escribe (
    autor INT,
    libro INT,
    CONSTRAINT pk_escribe PRIMARY KEY (autor, libro),
    CONSTRAINT fk_escribe_autor FOREIGN KEY (autor) REFERENCES Autor(codigo),
    CONSTRAINT fk_escribe_libro FOREIGN KEY (libro) REFERENCES Libro(codigo)
);

CREATE TABLE Ejemplar (
    libro INT,
    codigo INT,
    localizacion VARCHAR(50),
    CONSTRAINT pk_ejemplar PRIMARY KEY (libro, codigo),
    CONSTRAINT fk_ejemplar_libro FOREIGN KEY (libro) REFERENCES Libro(codigo)
);

CREATE TABLE Usuario (
    codigo INT,
    nombre VARCHAR(50),
    direccion VARCHAR(100),
    telefono VARCHAR(9),
    CONSTRAINT pk_usuario PRIMARY KEY (codigo)
);

CREATE TABLE Presta (
    libro INT,
    ejemplar INT,
    usuario INT,
    fecha_prestamo DATE,
    fecha_devolucion DATE,
    CONSTRAINT pk_presta PRIMARY KEY (libro, ejemplar, usuario, fecha_prestamo),
    CONSTRAINT ck_presta_fecha_devolucion CHECK (fecha_devolucion >= fecha_prestamo),
    CONSTRAINT fk_presta_ejemplar FOREIGN KEY (libro, ejemplar) REFERENCES Ejemplar(libro, codigo),
    CONSTRAINT fk_presta_usuario FOREIGN KEY (usuario) REFERENCES Usuario(codigo)
);

-- Modificaciones
-- a
ALTER TABLE Libro DROP CONSTRAINT ck_libro_num_paginas;
ALTER TABLE Libro ADD CONSTRAINT ck_libro_num_paginas CHECK (num_paginas >= 1 AND num_paginas <= 5000);

-- b
ALTER TABLE Libro DROP COLUMN editorial;

-- c
ALTER TABLE Ejemplar RENAME COLUMN localizacion TO estanteria;


-- Ejercicio 9 RRHH
CREATE DATABASE ej9_rrhh CHARACTER SET utf8mb4;
USE ej9_rrhh;

CREATE TABLE Centro_Trabajo (
    codigo INT,
    nombre VARCHAR(50),
    poblacion VARCHAR(50),
    direccion VARCHAR(100),
    director VARCHAR(9) NOT NULL,
    CONSTRAINT pk_centro_trabajo PRIMARY KEY (codigo)
);

CREATE TABLE Departamento (
    codigo INT,
    nombre VARCHAR(50),
    presupuesto DECIMAL(12,2),
    centro INT NOT NULL,
    CONSTRAINT pk_departamento PRIMARY KEY (codigo),
    CONSTRAINT ck_departamento_presupuesto CHECK (presupuesto > 0),
    CONSTRAINT fk_departamento_centro_trabajo FOREIGN KEY (centro) REFERENCES Centro_Trabajo(codigo)
);

CREATE TABLE Empleado (
    nif VARCHAR(9),
    nombre VARCHAR(50),
    telefono VARCHAR(9),
    fecha_alta DATE,
    salario DECIMAL(8,2),
    departamento INT NOT NULL,
    CONSTRAINT pk_empleado PRIMARY KEY (nif),
    CONSTRAINT ck_empleado_salario CHECK (salario > 0),
    CONSTRAINT fk_empleado_departamento FOREIGN KEY (departamento) REFERENCES Departamento(codigo)
);

ALTER TABLE Centro_Trabajo ADD CONSTRAINT fk_centro_trabajo_empleado FOREIGN KEY (director) REFERENCES Empleado(nif);

CREATE TABLE Hijo (
    empleado VARCHAR(9),
    codigo INT,
    nombre VARCHAR(50),
    fecha_nacimiento DATE,
    CONSTRAINT pk_hijo PRIMARY KEY (empleado, codigo),
    CONSTRAINT fk_hijo_empleado FOREIGN KEY (empleado) REFERENCES Empleado(nif)
);

CREATE TABLE Habilidad (
    codigo INT,
    descripcion VARCHAR(100),
    CONSTRAINT pk_habilidad PRIMARY KEY (codigo)
);

CREATE TABLE Posee (
    empleado VARCHAR(9),
    habilidad INT,
    CONSTRAINT pk_posee PRIMARY KEY (empleado, habilidad),
    CONSTRAINT fk_posee_empleado FOREIGN KEY (empleado) REFERENCES Empleado(nif),
    CONSTRAINT fk_posee_habilidad FOREIGN KEY (habilidad) REFERENCES Habilidad(codigo)
);

-- Modificaciones
-- a
DROP TABLE Posee;
DROP TABLE Habilidad;

-- b
ALTER TABLE Departamento DROP CONSTRAINT ck_departamento_presupuesto;

-- c
ALTER TABLE Empleado ADD email VARCHAR(100);
ALTER TABLE Empleado ADD CONSTRAINT un_empleado_email UNIQUE (email);


-- Ejercicio 10 Agencia de seguros
CREATE DATABASE ej10_agencia_seguros CHARACTER SET utf8mb4;
USE ej10_agencia_seguros;

CREATE TABLE Persona (
    dni VARCHAR(9),
    nombre VARCHAR(30),
    apellidos VARCHAR(60),
    direccion VARCHAR(100),
    poblacion VARCHAR(50),
    telefono VARCHAR(9),
    CONSTRAINT pk_persona PRIMARY KEY (dni)
);

CREATE TABLE Modelo (
    modelo VARCHAR(30),
    marca VARCHAR(20),
    CONSTRAINT pk_modelo PRIMARY KEY (modelo)
);

CREATE TABLE Vehiculo (
    matricula VARCHAR(7),
    modelo VARCHAR(30) NOT NULL,
    CONSTRAINT pk_vehiculo PRIMARY KEY (matricula),
    CONSTRAINT fk_vehiculo_modelo FOREIGN KEY (modelo) REFERENCES Modelo(modelo)
);

CREATE TABLE Posee (
    persona VARCHAR(9),
    vehiculo VARCHAR(7),
    CONSTRAINT pk_posee PRIMARY KEY (persona, vehiculo),
    CONSTRAINT fk_posee_persona FOREIGN KEY (persona) REFERENCES Persona(dni),
    CONSTRAINT fk_posee_vehiculo FOREIGN KEY (vehiculo) REFERENCES Vehiculo(matricula)
);

CREATE TABLE Accidente (
    num_referencia INT,
    fecha DATE,
    hora TIME,
    lugar VARCHAR(100),
    CONSTRAINT pk_accidente PRIMARY KEY (num_referencia)
);

CREATE TABLE Participa (
    persona VARCHAR(9),
    accidente INT,
    CONSTRAINT pk_participa PRIMARY KEY (persona, accidente),
    CONSTRAINT fk_participa_persona FOREIGN KEY (persona) REFERENCES Persona(dni),
    CONSTRAINT fk_participa_accidente FOREIGN KEY (accidente) REFERENCES Accidente(num_referencia)
);

CREATE TABLE Implica (
    vehiculo VARCHAR(7),
    accidente INT,
    CONSTRAINT pk_implica PRIMARY KEY (vehiculo, accidente),
    CONSTRAINT fk_implica_vehiculo FOREIGN KEY (vehiculo) REFERENCES Vehiculo(matricula),
    CONSTRAINT fk_implica_accidente FOREIGN KEY (accidente) REFERENCES Accidente(num_referencia)
);

CREATE TABLE Multa (
    num_referencia INT,
    fecha DATE,
    hora TIME,
    lugar VARCHAR(100),
    importe DECIMAL(8,2),
    persona VARCHAR(9) NOT NULL,
    vehiculo VARCHAR(7) NOT NULL,
    CONSTRAINT pk_multa PRIMARY KEY (num_referencia),
    CONSTRAINT ck_multa_importe CHECK (importe > 0),
    CONSTRAINT fk_multa_persona FOREIGN KEY (persona) REFERENCES Persona(dni),
    CONSTRAINT fk_multa_vehiculo FOREIGN KEY (vehiculo) REFERENCES Vehiculo(matricula)
);


-- Ejercicio 11 Talleres municipales
CREATE DATABASE ej11_talleres CHARACTER SET utf8mb4;
USE ej11_talleres;

CREATE TABLE Monitor (
    dni VARCHAR(9),
    nombre VARCHAR(50),
    telefono VARCHAR(9),
    CONSTRAINT pk_monitor PRIMARY KEY (dni)
);

CREATE TABLE Tematica (
    codigo INT,
    descripcion VARCHAR(100),
    CONSTRAINT pk_tematica PRIMARY KEY (codigo)
);

CREATE TABLE Taller (
    codigo INT,
    nombre VARCHAR(50),
    precio DECIMAL(8,2),
    tematica INT NOT NULL,
    CONSTRAINT pk_taller PRIMARY KEY (codigo),
    CONSTRAINT ck_taller_precio CHECK (precio >= 0),
    CONSTRAINT fk_taller_tematica FOREIGN KEY (tematica) REFERENCES Tematica(codigo)
);

CREATE TABLE Centro_Civico (
    codigo INT,
    nombre VARCHAR(50),
    direccion VARCHAR(100),
    CONSTRAINT pk_centro_civico PRIMARY KEY (codigo)
);

CREATE TABLE Imparte (
    monitor VARCHAR(9),
    taller INT,
    centro INT,
    horario VARCHAR(50),
    num_plazas INT,
    CONSTRAINT pk_imparte PRIMARY KEY (monitor, taller, centro),
    CONSTRAINT ck_imparte_num_plazas CHECK (num_plazas > 0),
    CONSTRAINT fk_imparte_monitor FOREIGN KEY (monitor) REFERENCES Monitor(dni),
    CONSTRAINT fk_imparte_taller FOREIGN KEY (taller) REFERENCES Taller(codigo),
    CONSTRAINT fk_imparte_centro_civico FOREIGN KEY (centro) REFERENCES Centro_Civico(codigo)
);

-- Modificaciones
-- a
ALTER TABLE Taller DROP CONSTRAINT ck_taller_precio;
ALTER TABLE Taller ADD CONSTRAINT ck_taller_precio CHECK (precio > 0);

-- b
ALTER TABLE Taller DROP CONSTRAINT fk_taller_tematica;
ALTER TABLE Taller DROP COLUMN tematica;
DROP TABLE Tematica;

-- c
ALTER TABLE Imparte DROP CONSTRAINT ck_imparte_num_plazas;
ALTER TABLE Imparte ADD CONSTRAINT ck_imparte_num_plazas CHECK (num_plazas > 0 AND num_plazas <= 30);


-- Ejercicio 12 Autoescuela
CREATE DATABASE ej12_autoescuela CHARACTER SET utf8mb4;
USE ej12_autoescuela;

CREATE TABLE Alumno (
    dni VARCHAR(9),
    nombre VARCHAR(30),
    apellidos VARCHAR(60),
    telefono VARCHAR(9),
    CONSTRAINT pk_alumno PRIMARY KEY (dni)
);

CREATE TABLE Profesor (
    dni VARCHAR(9),
    nombre VARCHAR(50),
    telefono VARCHAR(9),
    CONSTRAINT pk_profesor PRIMARY KEY (dni)
);

CREATE TABLE Permiso (
    tipo ENUM('AM','A1','A2','A','B','C','D'),
    descripcion VARCHAR(100),
    edad_minima INT,
    CONSTRAINT pk_permiso PRIMARY KEY (tipo),
    CONSTRAINT ck_permiso_edad_minima CHECK (edad_minima >= 15 AND edad_minima <= 24)
);

CREATE TABLE Prepara (
    alumno VARCHAR(9),
    permiso ENUM('AM','A1','A2','A','B','C','D'),
    profesor VARCHAR(9) NOT NULL,
    fecha_inicio DATE,
    CONSTRAINT pk_prepara PRIMARY KEY (alumno, permiso),
    CONSTRAINT fk_prepara_alumno FOREIGN KEY (alumno) REFERENCES Alumno(dni),
    CONSTRAINT fk_prepara_permiso FOREIGN KEY (permiso) REFERENCES Permiso(tipo),
    CONSTRAINT fk_prepara_profesor FOREIGN KEY (profesor) REFERENCES Profesor(dni)
);

CREATE TABLE Modelo (
    modelo VARCHAR(30),
    marca VARCHAR(20),
    CONSTRAINT pk_modelo PRIMARY KEY (modelo)
);

CREATE TABLE Vehiculo (
    matricula VARCHAR(7),
    modelo VARCHAR(30) NOT NULL,
    permiso ENUM('AM','A1','A2','A','B','C','D') NOT NULL,
    CONSTRAINT pk_vehiculo PRIMARY KEY (matricula),
    CONSTRAINT fk_vehiculo_modelo FOREIGN KEY (modelo) REFERENCES Modelo(modelo),
    CONSTRAINT fk_vehiculo_permiso FOREIGN KEY (permiso) REFERENCES Permiso(tipo)
);

-- Modificaciones
-- a
ALTER TABLE Permiso DROP CONSTRAINT ck_permiso_edad_minima;
ALTER TABLE Permiso DROP COLUMN edad_minima;

-- b
ALTER TABLE Vehiculo DROP CONSTRAINT fk_vehiculo_modelo;
DROP TABLE Modelo;

-- c
ALTER TABLE Prepara RENAME COLUMN fecha_inicio TO fecha_matricula;


-- Ejercicio 13 Club deportivo
CREATE DATABASE ej13_club_deportivo CHARACTER SET utf8mb4;
USE ej13_club_deportivo;

CREATE TABLE Socio (
    num_socio INT,
    nombre VARCHAR(30),
    apellidos VARCHAR(60),
    telefono VARCHAR(9),
    CONSTRAINT pk_socio PRIMARY KEY (num_socio)
);

CREATE TABLE Taquilla (
    numero INT,
    vestuario ENUM('masculino','femenino'),
    CONSTRAINT pk_taquilla PRIMARY KEY (numero)
);

CREATE TABLE Temporada (
    codigo VARCHAR(10),
    fecha_inicio DATE,
    fecha_fin DATE,
    CONSTRAINT pk_temporada PRIMARY KEY (codigo),
    CONSTRAINT ck_temporada_fecha_fin CHECK (fecha_fin > fecha_inicio)
);

CREATE TABLE Alquila (
    temporada VARCHAR(10),
    socio INT,
    taquilla INT NOT NULL,
    precio DECIMAL(8,2),
    fecha_pago DATE,
    CONSTRAINT pk_alquila PRIMARY KEY (temporada, socio),
    CONSTRAINT un_alquila_temporada_taquilla UNIQUE (temporada, taquilla),
    CONSTRAINT ck_alquila_precio CHECK (precio > 0),
    CONSTRAINT fk_alquila_temporada FOREIGN KEY (temporada) REFERENCES Temporada(codigo),
    CONSTRAINT fk_alquila_socio FOREIGN KEY (socio) REFERENCES Socio(num_socio),
    CONSTRAINT fk_alquila_taquilla FOREIGN KEY (taquilla) REFERENCES Taquilla(numero)
);

CREATE TABLE Actividad (
    codigo INT,
    nombre VARCHAR(50),
    horario VARCHAR(50),
    CONSTRAINT pk_actividad PRIMARY KEY (codigo)
);

CREATE TABLE Se_Inscribe (
    socio INT,
    actividad INT,
    CONSTRAINT pk_se_inscribe PRIMARY KEY (socio, actividad),
    CONSTRAINT fk_se_inscribe_socio FOREIGN KEY (socio) REFERENCES Socio(num_socio),
    CONSTRAINT fk_se_inscribe_actividad FOREIGN KEY (actividad) REFERENCES Actividad(codigo)
);

-- Modificaciones
-- a
ALTER TABLE Taquilla MODIFY vestuario ENUM('masculino','femenino','mixto');

-- b
ALTER TABLE Alquila DROP COLUMN fecha_pago;

-- c
ALTER TABLE Alquila DROP CONSTRAINT fk_alquila_temporada;
DROP TABLE Temporada;


-- Ejercicio 14 Empresa
-- Modelo relacional:
--
-- Departamento(codigo, nombre, ubicacion)
--     PK(codigo)
--     Vnn(nombre)
--
-- Empleado(dni, nombre, especialidad, fecha_alta, departamento, proyecto)
--     PK(dni)
--     Vnn(departamento)
--     FK(departamento) -> Departamento(codigo)   
--     FK(proyecto) -> Proyecto(codigo)           
--
-- Proyecto(codigo, nombre, fecha_inicio, responsable)
--     PK(codigo)
--     FK(responsable) -> Empleado(dni)           

CREATE DATABASE ej14_empresa CHARACTER SET utf8mb4;
USE ej14_empresa;

CREATE TABLE Departamento (
    codigo VARCHAR(10),
    nombre VARCHAR(50) NOT NULL,
    ubicacion VARCHAR(100),
    CONSTRAINT pk_departamento PRIMARY KEY (codigo)
);

CREATE TABLE Empleado (
    dni VARCHAR(9),
    nombre VARCHAR(50),
    especialidad VARCHAR(50),
    fecha_alta DATE,
    departamento VARCHAR(10) NOT NULL,
    proyecto VARCHAR(10),
    CONSTRAINT pk_empleado PRIMARY KEY (dni),
    CONSTRAINT fk_empleado_departamento FOREIGN KEY (departamento) REFERENCES Departamento(codigo)
        ON DELETE CASCADE ON UPDATE CASCADE
);

CREATE TABLE Proyecto (
    codigo VARCHAR(10),
    nombre VARCHAR(50),
    fecha_inicio DATE,
    responsable VARCHAR(9),
    CONSTRAINT pk_proyecto PRIMARY KEY (codigo),
    CONSTRAINT fk_proyecto_empleado FOREIGN KEY (responsable) REFERENCES Empleado(dni)
        ON DELETE SET NULL ON UPDATE CASCADE
);

ALTER TABLE Empleado ADD CONSTRAINT fk_empleado_proyecto FOREIGN KEY (proyecto) REFERENCES Proyecto(codigo)
    ON DELETE SET NULL ON UPDATE CASCADE;
