USE `medicode`;

-- =====================================================
-- 1. LIMPIEZA SEGURA (Apagando llaves foráneas)
-- =====================================================
SET FOREIGN_KEY_CHECKS = 0;
TRUNCATE TABLE pharmacy_transactions;
TRUNCATE TABLE warehouse;
TRUNCATE TABLE medicine;
TRUNCATE TABLE receptionist;
TRUNCATE TABLE doctor;
TRUNCATE TABLE office;
TRUNCATE TABLE specialty;
TRUNCATE TABLE user;
TRUNCATE TABLE rol;
SET FOREIGN_KEY_CHECKS = 1;


-- =====================================================
-- 2. INSERCIÓN DE CATÁLOGOS BASE
-- =====================================================
INSERT INTO rol (id_rol, name) VALUES 
(1, 'Doctor'), 
(2, 'Recepcionista'), 
(3, 'Administrador');

INSERT INTO specialty (id_specialty, specialty_name, description) VALUES 
(1, 'Medicina General', 'Atención médica primaria'),
(2, 'Pediatría', 'Atención médica infantil'),
(3, 'Cardiología', 'Cardiovascular y presión arterial'),
(4, 'Dermatología', 'Atención de la piel');

INSERT INTO office (id_office, office_name) VALUES 
(1, 'Consultorio 101'),
(2, 'Consultorio 102'),
(3, 'Consultorio 201'),
(4, 'Consultorio 202'),
(5, 'Consultorio 301');


-- =====================================================
-- 3. INSERCIÓN DE USUARIOS (Doctores: 1-5 | Recepcionistas: 6-10)
-- =====================================================
INSERT INTO user (id_user, name, first_name, last_name, mail, password, phone, rol) VALUES 
-- 5 Doctores
(1, 'Angel', 'Deidad', 'Williams', 'angel.deidad@medicode.com', 'pass', '5551234567', 1),
(2, 'Carlos', 'Pérez', 'López', 'carlos.doc@medicode.com', 'pass', '5554443322', 1),
(3, 'Laura', 'García', 'Ruiz', 'laura.doc@medicode.com', 'pass', '5557778899', 1),
(4, 'Jorge', 'Martínez', 'Soto', 'jorge.doc@medicode.com', 'pass', '5552221133', 1),
(5, 'Ana', 'Torres', 'Vazquez', 'ana.doc@medicode.com', 'pass', '5559998877', 1),

-- 5 Recepcionistas
(6, 'María', 'Gómez', 'Rojas', 'maria.rec@medicode.com', 'pass', '5559876543', 2),
(7, 'Sofía', 'López', 'Hernández', 'sofia.rec@medicode.com', 'pass', '5552223344', 2),
(8, 'Luis', 'Ramírez', 'Cruz', 'luis.rec@medicode.com', 'pass', '5553334455', 2),
(9, 'Carmen', 'Torres', 'Vázquez', 'carmen.rec@medicode.com', 'pass', '5554445566', 2),
(10, 'Valeria', 'Díaz', 'Morales', 'valeria.rec@medicode.com', 'pass', '5558889901', 2);


-- =====================================================
-- 4. INSERCIÓN DE PERFILES (Doctores y Recepcionistas)
-- =====================================================
INSERT INTO doctor (user_id, professional_id, specialty, office_id, hire_date, schedule, status) VALUES 
(1, 'CED-1234567', 1, 1, '2026-01-15', 'Matutino', 'Activo'),
(2, 'CED-7654321', 2, 2, '2026-03-10', 'Vespertino', 'Activo'),
(3, 'CED-4567890', 3, 3, '2026-04-01', 'Matutino', 'Activo'),
(4, 'CED-3216549', 4, 4, '2026-04-15', 'Vespertino', 'Activo'),
(5, 'CED-9871234', 1, 5, '2026-05-01', 'Matutino', 'Activo');

INSERT INTO receptionist (user_id, hire_date, shift, status) VALUES 
(6, '2026-02-01', 'Matutino', 'Activo'),
(7, '2026-03-01', 'Matutino', 'Activo'),
(8, '2026-03-10', 'Vespertino', 'Activo'),
(9, '2026-03-20', 'Matutino', 'Vacaciones'),
(10, '2026-05-12', 'Matutino', 'Activo');


-- =====================================================
-- 5. MÓDULO DE FARMACIA, ALMACÉN Y BITÁCORA (5 Ejemplos)
-- =====================================================
INSERT INTO medicine (id_medicine, name, presentation, is_controlled, needs_prescription, price, is_active) VALUES 
(1, 'Paracetamol 500mg', 'Tabletas', 0, 0, 45.00, 1),
(2, 'Clonazepam 2mg', 'Tabletas', 1, 1, 180.50, 1),
(3, 'Ibuprofeno 400mg', 'Cápsulas', 0, 0, 65.00, 1),
(4, 'Amoxicilina 500mg', 'Cápsulas', 0, 1, 120.00, 1),
(5, 'Omeprazol 20mg', 'Cápsulas', 0, 0, 55.00, 1);

INSERT INTO warehouse (id_warehouse, medicine_id, quantity, expiration_date, batch, location_rack) VALUES 
(1, 1, 120, '2027-12-31', 'PAR-2026A', 'Rack-A1'),
(2, 2, 25, '2028-06-15', 'CLON-998B', 'Rack-C4'),
(3, 3, 85, '2027-09-20', 'IBU-404C', 'Rack-A2'),
(4, 4, 60, '2027-05-10', 'AMOX-112D', 'Rack-B1'),
(5, 5, 200, '2028-03-30', 'OMEP-551G', 'Rack-A3');

INSERT INTO pharmacy_transactions (warehouse_id, type, quantity, reason) VALUES 
(1, 'Entrada', 120, 'Surtido inicial de lote en almacén general'),
(2, 'Entrada', 25, 'Ingreso autorizado de medicamento controlado con receta'),
(3, 'Venta', 15, 'Venta directa en mostrador a paciente'),
(4, 'Salida', 5, 'Merma por daño en empaque exterior durante traslado'),
(5, 'Ajuste', 10, 'Ajuste de inventario por conteo físico cíclico');


-- =====================================================
-- 6. REPORTES DE VERIFICACIÓN
-- =====================================================

-- Reporte de Doctores
SELECT 
    'DOCTORES' AS tipo,
    u.id_user,
    CONCAT(u.name, ' ', u.first_name, ' ', IFNULL(u.last_name, '')) AS nombre_completo,
    u.phone AS telefono,
    d.professional_id,
    s.specialty_name AS especialidad,
    o.office_name AS consultorio,
    d.hire_date,
    d.schedule,
    d.status
FROM doctor d
INNER JOIN user u ON d.user_id = u.id_user
LEFT JOIN specialty s ON d.specialty = s.id_specialty
LEFT JOIN office o ON d.office_id = o.id_office;

-- Reporte de Recepcionistas
SELECT 
    'RECEPCIONISTAS' AS tipo,
    u.id_user,
    CONCAT(u.name, ' ', u.first_name, ' ', IFNULL(u.last_name, '')) AS nombre_completo,
    u.mail AS correo,
    u.phone AS telefono,
    r.shift AS turno,
    r.hire_date,
    r.status
FROM user u
JOIN receptionist r ON u.id_user = r.user_id;

-- Reporte de Farmacia e Inventario
SELECT 
    'FARMACIA' AS seccion,
    m.name AS medicamento,
    m.presentation AS presentacion,
    IF(m.is_controlled = 1, 'Sí 🔴', 'No 🟢') AS es_controlado,
    IF(m.needs_prescription = 1, 'Sí', 'No') AS requiere_receta,
    w.quantity AS stock_actual,
    w.batch AS lote,
    w.location_rack AS ubicacion_rack,
    w.expiration_date AS caducidad,
    CONCAT('$', FORMAT(m.price, 2)) AS precio_publico
FROM warehouse w
JOIN medicine m ON w.medicine_id = m.id_medicine;

-- Reporte de Consultorios y Ocupación
SELECT 
    'CONSULTORIOS' AS seccion,
    o.id_office,
    o.office_name AS consultorio,
    IFNULL(CONCAT(u.name, ' ', u.first_name, ' ', IFNULL(u.last_name, '')), 'Disponible / Sin asignar') AS doctor_asignado,
    IFNULL(s.specialty_name, 'N/A') AS especialidad_consultorio
FROM office o
LEFT JOIN doctor d ON o.id_office = d.office_id
LEFT JOIN user u ON d.user_id = u.id_user
LEFT JOIN specialty s ON d.specialty = s.id_specialty;

-- Reporte de Bitácora / Transacciones
SELECT 
    'BITACORA' AS seccion,
    pt.id_transaction,
    m.name AS medicamento,
    w.batch AS lote,
    pt.type AS tipo_movimiento,
    pt.quantity AS cantidad,
    pt.transaction_date AS fecha_hora,
    pt.reason AS motivo
FROM pharmacy_transactions pt
JOIN warehouse w ON pt.warehouse_id = w.id_warehouse
JOIN medicine m ON w.medicine_id = m.id_medicine;


