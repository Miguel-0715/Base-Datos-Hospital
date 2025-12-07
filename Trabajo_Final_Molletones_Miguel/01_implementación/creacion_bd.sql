CREATE TABLE Especialidades (
    id_especialidad SERIAL PRIMARY KEY,
    nombre VARCHAR(50) NOT NULL,
    descripcion TEXT,
    costo_consulta DECIMAL(10, 2) DEFAULT 50.00,
    CONSTRAINT check_esp_nombre CHECK (LENGTH(nombre) >= 3),
    CONSTRAINT check_esp_costo CHECK (costo_consulta > 0),
    CONSTRAINT check_esp_desc CHECK (descripcion IS NULL OR LENGTH(descripcion) > 10)
);

CREATE TABLE Doctores (
    id_doctor SERIAL PRIMARY KEY,
    nombre VARCHAR(50) NOT NULL,
    apellido VARCHAR(50) NOT NULL,
    id_especialidad INT NOT NULL,
    telefono VARCHAR(20),
    email VARCHAR(100) UNIQUE,
    licencia_medica VARCHAR(20) UNIQUE NOT NULL,
    estado VARCHAR(20) DEFAULT 'Activo',
    FOREIGN KEY (id_especialidad) REFERENCES Especialidades(id_especialidad) ON DELETE RESTRICT ON UPDATE CASCADE,
    CONSTRAINT check_doc_estado CHECK (estado IN ('Activo', 'Inactivo', 'Vacaciones')),
    CONSTRAINT check_doc_email CHECK (email LIKE '%@%'),
    CONSTRAINT check_doc_licencia CHECK (LENGTH(licencia_medica) >= 5)
);

CREATE TABLE Pacientes (
    id_paciente SERIAL PRIMARY KEY,
    nombre VARCHAR(50) NOT NULL,
    apellido VARCHAR(50) NOT NULL,
    fecha_nacimiento DATE NOT NULL,
    genero CHAR(1),
    telefono VARCHAR(20),
    email VARCHAR(100),
    direccion TEXT,
    CONSTRAINT check_genero CHECK (genero IN ('M', 'F')), 
    CONSTRAINT check_nacimiento CHECK (fecha_nacimiento <= CURRENT_DATE),
    CONSTRAINT check_telefono CHECK (LENGTH(telefono) >= 7)
);

CREATE TABLE Habitaciones (
    id_habitacion SERIAL PRIMARY KEY,
    numero_habitacion INT UNIQUE NOT NULL,
    tipo VARCHAR(20) NOT NULL,
    precio_dia DECIMAL(10, 2) NOT NULL,
    estado VARCHAR(20) DEFAULT 'Disponible',
    piso INT NOT NULL,
    CONSTRAINT check_hab_tipo CHECK (tipo IN ('Individual', 'Doble', 'Suite')),
    CONSTRAINT check_hab_precio CHECK (precio_dia > 0),
    CONSTRAINT check_hab_estado CHECK (estado IN ('Disponible', 'Ocupada', 'Mantenimiento', 'Limpieza'))
);

CREATE TABLE Citas (
    id_cita SERIAL PRIMARY KEY,
    id_paciente INT NOT NULL,
    id_doctor INT NOT NULL,
    id_habitacion INT,
    fecha_hora TIMESTAMP NOT NULL,
    estado VARCHAR(20) DEFAULT 'Programada',
    motivo TEXT NOT NULL,
    FOREIGN KEY (id_paciente) REFERENCES Pacientes(id_paciente) ON DELETE CASCADE ON UPDATE CASCADE,
    FOREIGN KEY (id_doctor) REFERENCES Doctores(id_doctor) ON DELETE RESTRICT ON UPDATE CASCADE,
    FOREIGN KEY (id_habitacion) REFERENCES Habitaciones(id_habitacion) ON DELETE SET NULL ON UPDATE CASCADE,
    CONSTRAINT check_cita_estado CHECK (estado IN ('Programada', 'Completada', 'Cancelada', 'No Asistio')),
    CONSTRAINT check_cita_motivo CHECK (LENGTH(motivo) >= 5),
    CONSTRAINT check_cita_fecha CHECK (fecha_hora > '2020-01-01 00:00:00')
);

CREATE TABLE Diagnosticos (
    id_diagnostico SERIAL PRIMARY KEY,
    id_cita INT NOT NULL,
    descripcion TEXT NOT NULL,
    severidad VARCHAR(20) NOT NULL,
    fecha_diagnostico DATE DEFAULT CURRENT_DATE,
    FOREIGN KEY (id_cita) REFERENCES Citas(id_cita) ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT check_diag_severidad CHECK (severidad IN ('Baja', 'Media', 'Alta', 'Critica')),
    CONSTRAINT check_diag_desc CHECK (LENGTH(descripcion) >= 10),
    CONSTRAINT check_diag_fecha CHECK (fecha_diagnostico <= CURRENT_DATE)
);

CREATE TABLE Medicamentos (
    id_medicamento SERIAL PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    descripcion TEXT,
    stock_actual INT NOT NULL DEFAULT 0,
    stock_minimo INT NOT NULL DEFAULT 10,
    precio_unitario DECIMAL(10, 2) NOT NULL,
    fecha_vencimiento DATE NOT NULL,
    CONSTRAINT check_med_stock CHECK (stock_actual >= 0),
    CONSTRAINT check_med_precio CHECK (precio_unitario > 0),
    CONSTRAINT check_med_vencimiento CHECK (fecha_vencimiento > '2020-01-01')
);

CREATE TABLE Tratamientos (
    id_tratamiento SERIAL PRIMARY KEY,
    id_diagnostico INT NOT NULL,
    id_medicamento INT,
    indicaciones TEXT NOT NULL,
    duracion_dias INT NOT NULL,
    fecha_inicio DATE DEFAULT CURRENT_DATE,
    FOREIGN KEY (id_diagnostico) REFERENCES Diagnosticos(id_diagnostico) ON DELETE CASCADE,
    FOREIGN KEY (id_medicamento) REFERENCES Medicamentos(id_medicamento) ON DELETE SET NULL,
    CONSTRAINT check_trat_duracion CHECK (duracion_dias > 0),
    CONSTRAINT check_trat_indicaciones CHECK (LENGTH(indicaciones) >= 5),
    CONSTRAINT check_trat_fecha CHECK (fecha_inicio <= CURRENT_DATE + INTERVAL '1 day')
);