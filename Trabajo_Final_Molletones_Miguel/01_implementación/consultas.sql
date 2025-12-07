SELECT 
    p.nombre, 
    p.apellido, 
    COUNT(c.id_cita) as cantidad_citas
FROM Pacientes p
JOIN Citas c ON p.id_paciente = c.id_paciente
WHERE c.fecha_hora >= CURRENT_DATE - INTERVAL '1 month'
GROUP BY p.id_paciente, p.nombre, p.apellido
HAVING COUNT(c.id_cita) > 3;

SELECT 
    d.nombre AS doctor_nombre, 
    d.apellido AS doctor_apellido, 
    e.nombre AS especialidad, 
    COUNT(c.id_cita) as total_citas
FROM Doctores d
JOIN Especialidades e ON d.id_especialidad = e.id_especialidad
LEFT JOIN Citas c ON d.id_doctor = c.id_doctor
GROUP BY d.id_doctor, d.nombre, d.apellido, e.nombre
ORDER BY total_citas DESC;

SELECT 
    nombre, 
    stock_actual, 
    stock_minimo, 
    (stock_minimo - stock_actual) as cantidad_a_comprar
FROM Medicamentos
WHERE stock_actual < stock_minimo;

SELECT 
    tipo, 
    COUNT(*) as habitaciones_disponibles
FROM Habitaciones
WHERE estado = 'Disponible'
GROUP BY tipo;

SELECT 
    c.fecha_hora,
    d.nombre || ' ' || d.apellido as doctor_atiende,
    c.motivo,
    diag.descripcion as diagnostico,
    diag.severidad,
    t.indicaciones as tratamiento,
    m.nombre as medicamento_recetado
FROM Citas c
JOIN Doctores d ON c.id_doctor = d.id_doctor
LEFT JOIN Diagnosticos diag ON c.id_cita = diag.id_cita
LEFT JOIN Tratamientos t ON diag.id_diagnostico = t.id_diagnostico
LEFT JOIN Medicamentos m ON t.id_medicamento = m.id_medicamento
WHERE c.id_paciente = 1
ORDER BY c.fecha_hora DESC;