TRUNCATE TABLE Tratamientos, Diagnosticos, Citas, Medicamentos, Habitaciones, Pacientes, Doctores, Especialidades RESTART IDENTITY CASCADE;

INSERT INTO Especialidades (id_especialidad, nombre, descripcion, costo_consulta) VALUES 
(1, 'Cardiologia', 'Tratamiento del corazón y sistema circulatorio', 80.00),
(2, 'Pediatria', 'Atención medica de bebes, niños y adolescentes', 60.00),
(3, 'Dermatologia', 'Diagnostico y tratamiento de enfermedades de la piel', 70.00),
(4, 'Medicina General', 'Atención primaria y general', 40.00);

INSERT INTO Doctores (id_doctor, nombre, apellido, id_especialidad, telefono, email, licencia_medica) VALUES 
(1, 'Roberto', 'Gomez', 1, '0426-5489145', 'roberto.gomez@gmail.com', 'MED-2023-001'),
(2, 'Ana', 'Martinez', 2, '0424-4587891', 'ana.martinez@outlook.com', 'MED-2023-002'),
(3, 'Carlos', 'Ruiz', 3, '0412-5684512', 'carlos.ruiz@hotmail.com', 'MED-2023-003'),
(4, 'Elena', 'Torres', 1, '0412-4872164', 'elena.torres@gmail.com', 'MED-2023-004');

INSERT INTO Pacientes (id_paciente, nombre, apellido, fecha_nacimiento, genero, telefono, email, direccion) VALUES 
(1, 'Juan', 'Perez', '1985-05-15', 'M', '0412-4789636', 'juanperez12@gmail.com', 'Urb. El Trigal Centro, Calle Los Pinos, Valencia'),
(2, 'Maria', 'Lopez', '1990-08-20', 'F', '0414-5896247', 'marialopez86@gmail.com', 'Residencias La Granja, Av. Universidad, Naguanagua'),
(3, 'Luis', 'Diaz', '1975-03-10', 'M', '0412-5241536', 'luisdiaz73@gmail.com', 'Urb. Los Jarales, Av. Don Julio Centeno, San Diego'),
(4, 'Sofia', 'Mora', '2015-12-01', 'F', '0422-3254876', 'sofiamora56@gmail.com', 'Calle Sucre, Casco Historico, Puerto Cabello');

INSERT INTO Habitaciones (id_habitacion, numero_habitacion, tipo, precio_dia, estado, piso) VALUES 
(1, 101, 'Individual', 150.00, 'Disponible', 1),
(2, 102, 'Doble', 200.00, 'Ocupada', 1),
(3, 201, 'Suite', 350.00, 'Disponible', 2),
(4, 202, 'Individual', 150.00, 'Mantenimiento', 2);

INSERT INTO Medicamentos (id_medicamento, nombre, descripcion, stock_actual, stock_minimo, precio_unitario, fecha_vencimiento) VALUES 
(1, 'Paracetamol 500mg', 'Analgesico y antipiretico', 5, 20, 2.50, '2026-12-31'),
(2, 'Amoxicilina 500mg', 'Antibiotico de amplio espectro', 50, 15, 8.00, '2025-06-30'),
(3, 'Ibuprofeno 400mg', 'Antiinflamatorio no esteroideo', 8, 30, 3.00, '2026-05-20'),
(4, 'Loratadina 10mg', 'Antihistaminico', 100, 20, 1.50, '2027-01-01');

INSERT INTO Citas (id_cita, id_paciente, id_doctor, id_habitacion, fecha_hora, estado, motivo) VALUES 
(1, 1, 1, 2, CURRENT_DATE - INTERVAL '2 days' + INTERVAL '09:00', 'Completada', 'Dolor de pecho leve'),
(2, 1, 1, 1, CURRENT_DATE - INTERVAL '10 days' + INTERVAL '10:30', 'Completada', 'Revision resultados'),
(3, 1, 2, 3, CURRENT_DATE - INTERVAL '15 days' + INTERVAL '14:00', 'Completada', 'Consulta general'),
(4, 1, 3, 4, CURRENT_DATE - INTERVAL '20 days' + INTERVAL '11:15', 'Programada', 'Chequeo dermatologico'),
(5, 2, 2, 1, CURRENT_DATE - INTERVAL '5 days' + INTERVAL '08:45', 'Completada', 'Fiebre alta niño'),
(6, 3, 3, 3, CURRENT_DATE + INTERVAL '1 day' + INTERVAL '16:00', 'Programada', 'Manchas en piel');

INSERT INTO Diagnosticos (id_diagnostico, id_cita, descripcion, severidad) VALUES 
(1, 1, 'Posible angina de pecho estable', 'Media'),
(2, 5, 'Infeccion viral estacional', 'Baja'),
(3, 2, 'Presion arterial normal (Revision)', 'Baja'), 
(4, 3, 'Alergia estacional leve', 'Baja'),
(5, 4, 'Dermatitis de contacto', 'Media');

INSERT INTO Tratamientos (id_tratamiento, id_diagnostico, id_medicamento, indicaciones, duracion_dias) VALUES 
(1, 1, 1, 'Tomar una pastilla cada 8 horas si hay dolor', 7),
(2, 2, 2, 'Completar el ciclo de antibioticos por 7 dias', 7),
(3, 3, 1, 'Mantener dieta baja en sal, no requiere med', 1),
(4, 4, 4, 'Tomar una diaria por las noches', 10),
(5, 5, 4, 'Aplicar compresas frias y tomar antihistaminico', 5);