-- ============================================================
-- CREACIÓN DE ROLES DE BASE DE DATOS
-- ============================================================
-- Administrador del sistema (DBA del proyecto)
CREATE ROLE ROL_ADMIN_CLINICA;

-- Recepcionista / Personal administrativo
CREATE ROLE ROL_RECEPCION;

-- Odontólogo / Personal médico
CREATE ROLE ROL_ODONTOLOGO;

-- Encargado de farmacia / inventario
CREATE ROLE ROL_FARMACIA;

-- Auditor (solo lectura)
CREATE ROLE ROL_AUDITOR;

-- ============================================================
-- ROL_ADMIN_CLINICA: DBA del proyecto, control total
-- ============================================================

-- --- Tablas de seguridad y configuración ---
GRANT ALL PRIVILEGES ON CLINIC_CONFIG     TO ROL_ADMIN_CLINICA;
GRANT ALL PRIVILEGES ON ROLE              TO ROL_ADMIN_CLINICA;
GRANT ALL PRIVILEGES ON PERMISSION        TO ROL_ADMIN_CLINICA;
GRANT ALL PRIVILEGES ON ROLE_PERMISSION   TO ROL_ADMIN_CLINICA;
GRANT ALL PRIVILEGES ON APP_USER          TO ROL_ADMIN_CLINICA;

-- --- Catálogos clínicos ---
GRANT ALL PRIVILEGES ON SPECIALTY         TO ROL_ADMIN_CLINICA;
GRANT ALL PRIVILEGES ON DOCTOR            TO ROL_ADMIN_CLINICA;
GRANT ALL PRIVILEGES ON PATIENT           TO ROL_ADMIN_CLINICA;
GRANT ALL PRIVILEGES ON TREATMENT         TO ROL_ADMIN_CLINICA;

-- --- Operación clínica ---
GRANT ALL PRIVILEGES ON APPOINTMENT        TO ROL_ADMIN_CLINICA;
GRANT ALL PRIVILEGES ON ODONTOGRAM         TO ROL_ADMIN_CLINICA;
GRANT ALL PRIVILEGES ON ODONTOGRAM_DETAIL  TO ROL_ADMIN_CLINICA;
GRANT ALL PRIVILEGES ON PRESCRIPTION       TO ROL_ADMIN_CLINICA;
GRANT ALL PRIVILEGES ON PRESCRIPTION_DETAIL TO ROL_ADMIN_CLINICA;
GRANT ALL PRIVILEGES ON CERTIFICATE        TO ROL_ADMIN_CLINICA;

-- --- Inventario ---
GRANT ALL PRIVILEGES ON PHARMACY_PRODUCT   TO ROL_ADMIN_CLINICA;

-- --- Facturación y finanzas ---
GRANT ALL PRIVILEGES ON INVOICE               TO ROL_ADMIN_CLINICA;
GRANT ALL PRIVILEGES ON INVOICE_ITEM          TO ROL_ADMIN_CLINICA;
GRANT ALL PRIVILEGES ON FINANCIAL_TRANSACTION TO ROL_ADMIN_CLINICA;

-- --- Vistas de reportes ---
GRANT SELECT ON v_agenda_citas          TO ROL_ADMIN_CLINICA;
GRANT SELECT ON v_expediente_clinico    TO ROL_ADMIN_CLINICA;
GRANT SELECT ON v_inventario_productos  TO ROL_ADMIN_CLINICA;
GRANT SELECT ON v_reporte_financiero    TO ROL_ADMIN_CLINICA;
GRANT SELECT ON v_facturas_detalle      TO ROL_ADMIN_CLINICA;

-- --- Procedimientos almacenados ---
GRANT EXECUTE ON sp_insertar_rol              TO ROL_ADMIN_CLINICA;
GRANT EXECUTE ON sp_insertar_permiso          TO ROL_ADMIN_CLINICA;
GRANT EXECUTE ON sp_asignar_permiso           TO ROL_ADMIN_CLINICA;
GRANT EXECUTE ON sp_insertar_usuario          TO ROL_ADMIN_CLINICA;
GRANT EXECUTE ON sp_insertar_config_clinica   TO ROL_ADMIN_CLINICA;
GRANT EXECUTE ON sp_insertar_medico           TO ROL_ADMIN_CLINICA;
GRANT EXECUTE ON sp_anular_factura            TO ROL_ADMIN_CLINICA;

-- ============================================================
-- ROL_RECEPCION: alta de pacientes, citas y facturación
-- ============================================================

-- --- Pacientes ---
GRANT SELECT, INSERT, UPDATE ON PATIENT   TO ROL_RECEPCION;

-- --- Citas ---
GRANT SELECT, INSERT, UPDATE ON APPOINTMENT TO ROL_RECEPCION;

-- --- Catálogos de consulta ---
GRANT SELECT ON SPECIALTY   TO ROL_RECEPCION;
GRANT SELECT ON DOCTOR      TO ROL_RECEPCION;
GRANT SELECT ON TREATMENT   TO ROL_RECEPCION;
GRANT SELECT ON PHARMACY_PRODUCT TO ROL_RECEPCION;

-- --- Facturación ---
GRANT SELECT, INSERT ON INVOICE         TO ROL_RECEPCION;
GRANT SELECT, INSERT ON INVOICE_ITEM    TO ROL_RECEPCION;
GRANT SELECT, INSERT ON FINANCIAL_TRANSACTION TO ROL_RECEPCION;

-- --- Vistas ---
GRANT SELECT ON v_agenda_citas          TO ROL_RECEPCION;
GRANT SELECT ON v_facturas_detalle      TO ROL_RECEPCION;

-- --- Procedimientos ---
GRANT EXECUTE ON sp_insertar_paciente       TO ROL_RECEPCION;
GRANT EXECUTE ON sp_crear_cita              TO ROL_RECEPCION;
GRANT EXECUTE ON sp_cambiar_estado_cita     TO ROL_RECEPCION;
GRANT EXECUTE ON sp_crear_factura           TO ROL_RECEPCION;
GRANT EXECUTE ON sp_agregar_item_factura    TO ROL_RECEPCION;
GRANT EXECUTE ON sp_registrar_transaccion   TO ROL_RECEPCION;

-- ============================================================
-- ROL_ODONTOLOGO: atención clínica y expedientes
-- ============================================================

-- --- Consulta de pacientes y catálogos ---
GRANT SELECT ON PATIENT    TO ROL_ODONTOLOGO;
GRANT SELECT ON SPECIALTY  TO ROL_ODONTOLOGO;
GRANT SELECT ON DOCTOR     TO ROL_ODONTOLOGO;
GRANT SELECT ON TREATMENT  TO ROL_ODONTOLOGO;
GRANT SELECT ON PHARMACY_PRODUCT TO ROL_ODONTOLOGO;

-- --- Citas (lectura + actualización de estado) ---
GRANT SELECT, UPDATE ON APPOINTMENT TO ROL_ODONTOLOGO;

-- --- Odontograma ---
GRANT SELECT, INSERT, UPDATE ON ODONTOGRAM         TO ROL_ODONTOLOGO;
GRANT SELECT, INSERT, UPDATE, DELETE ON ODONTOGRAM_DETAIL TO ROL_ODONTOLOGO;

-- --- Recetas ---
GRANT SELECT, INSERT ON PRESCRIPTION        TO ROL_ODONTOLOGO;
GRANT SELECT, INSERT ON PRESCRIPTION_DETAIL TO ROL_ODONTOLOGO;

-- --- Certificados ---
GRANT SELECT, INSERT ON CERTIFICATE TO ROL_ODONTOLOGO;

-- --- Vistas ---
GRANT SELECT ON v_expediente_clinico TO ROL_ODONTOLOGO;
GRANT SELECT ON v_agenda_citas       TO ROL_ODONTOLOGO;

-- --- Procedimientos ---
GRANT EXECUTE ON sp_cambiar_estado_cita         TO ROL_ODONTOLOGO;
GRANT EXECUTE ON sp_crear_odontograma           TO ROL_ODONTOLOGO;
GRANT EXECUTE ON sp_agregar_detalle_odontograma TO ROL_ODONTOLOGO;
GRANT EXECUTE ON sp_crear_receta                TO ROL_ODONTOLOGO;
GRANT EXECUTE ON sp_agregar_detalle_receta      TO ROL_ODONTOLOGO;
GRANT EXECUTE ON sp_crear_certificado           TO ROL_ODONTOLOGO;

-- ============================================================
-- ROL_FARMACIA: control de inventario y farmacia
-- ============================================================

-- --- Inventario ---
GRANT SELECT, INSERT, UPDATE ON PHARMACY_PRODUCT TO ROL_FARMACIA;

-- --- Recetas (solo lectura para despacho) ---
GRANT SELECT ON PRESCRIPTION        TO ROL_FARMACIA;
GRANT SELECT ON PRESCRIPTION_DETAIL TO ROL_FARMACIA;

-- --- Catálogos de consulta ---
GRANT SELECT ON TREATMENT TO ROL_FARMACIA;

-- --- Vistas ---
GRANT SELECT ON v_inventario_productos TO ROL_FARMACIA;

-- --- Procedimientos ---
GRANT EXECUTE ON sp_insertar_producto TO ROL_FARMACIA;

-- ============================================================
-- ROL_AUDITOR: solo lectura de datos y reportes
-- ============================================================

-- --- Vistas de reportes ---
GRANT SELECT ON v_agenda_citas          TO ROL_AUDITOR;
GRANT SELECT ON v_expediente_clinico    TO ROL_AUDITOR;
GRANT SELECT ON v_inventario_productos  TO ROL_AUDITOR;
GRANT SELECT ON v_reporte_financiero    TO ROL_AUDITOR;
GRANT SELECT ON v_facturas_detalle      TO ROL_AUDITOR;

-- --- Tablas históricas / de solo lectura ---
GRANT SELECT ON FINANCIAL_TRANSACTION TO ROL_AUDITOR;
GRANT SELECT ON INVOICE               TO ROL_AUDITOR;
GRANT SELECT ON APPOINTMENT           TO ROL_AUDITOR;
GRANT SELECT ON PATIENT               TO ROL_AUDITOR;
GRANT SELECT ON DOCTOR                TO ROL_AUDITOR;
GRANT SELECT ON TREATMENT             TO ROL_AUDITOR;

-- ============================================================
-- VISTA: AGENDA DE CITAS (para recepción y odontólogo)
-- ============================================================
CREATE OR REPLACE VIEW v_agenda_citas AS
SELECT a.id              AS appointment_id,
       a.fecha           AS appointment_date,
       a.hora            AS appointment_time,
       a.estado          AS status,
       a.motivo_consulta AS reason,
       p.ci_documento    AS patient_document,
       p.nombre || ' ' || p.apellido_paterno || ' ' || NVL(p.apellido_materno,' ') AS patient_name,
       d.licencia_matricula AS doctor_license,
       d.nombre || ' ' || d.apellidos AS doctor_name,
       s.nombre_especialidad AS specialty
FROM APPOINTMENT a
JOIN PATIENT p ON p.id = a.patient_id
JOIN DOCTOR  d ON d.id = a.doctor_id
JOIN SPECIALTY s ON s.id = d.specialty_id
WHERE a.deleted_at IS NULL;

-- ============================================================
-- VISTA: EXPEDIENTE CLÍNICO (para odontólogo)
-- ============================================================
CREATE OR REPLACE VIEW v_expediente_clinico AS
SELECT p.id              AS patient_id,
       p.ci_documento    AS document_id,
       p.nombre || ' ' || p.apellido_paterno || ' ' || NVL(p.apellido_materno,' ') AS patient_name,
       p.fecha_nacimiento AS birth_date,
       p.genero          AS gender,
       p.telefono        AS phone,
       p.direccion       AS address,
       p.antecedentes_medicos AS medical_history,
       p.alergias        AS allergies
FROM PATIENT p
WHERE p.deleted_at IS NULL;

-- ============================================================
-- VISTA: INVENTARIO DE PRODUCTOS (para farmacia)
-- ============================================================
CREATE OR REPLACE VIEW v_inventario_productos AS
SELECT id,
       codigo,
       descripcion,
       stock,
       stock_minimo,
       CASE WHEN stock <= stock_minimo THEN 'REPOSICION' ELSE 'OK' END AS estado_stock,
       fecha_caducidad,
       precio
FROM PHARMACY_PRODUCT
WHERE deleted_at IS NULL;

-- ============================================================
-- VISTA: REPORTE FINANCIERO (para auditor y admin)
-- ============================================================
CREATE OR REPLACE VIEW v_reporte_financiero AS
SELECT TRUNC(fecha) AS dia,
       SUM(CASE WHEN tipo = 'INCOME'  THEN monto ELSE 0 END) AS total_ingresos,
       SUM(CASE WHEN tipo = 'EXPENSE' THEN monto ELSE 0 END) AS total_egresos,
       SUM(CASE WHEN tipo = 'INCOME'  THEN monto ELSE 0 END)
       - SUM(CASE WHEN tipo = 'EXPENSE' THEN monto ELSE 0 END) AS balance
FROM FINANCIAL_TRANSACTION
WHERE deleted_at IS NULL
GROUP BY TRUNC(fecha);

-- ============================================================
-- VISTA: FACTURAS CON DETALLE (para recepción y auditor)
-- ============================================================
CREATE OR REPLACE VIEW v_facturas_detalle AS
SELECT i.id                  AS invoice_id,
       i.numero_factura      AS invoice_number,
       i.fecha               AS issue_date,
       i.subtotal,
       i.impuesto,
       i.total,
       i.estado              AS status,
       p.ci_documento        AS patient_document,
       p.nombre || ' ' || p.apellido_paterno AS patient_name
FROM INVOICE i
JOIN PATIENT p ON p.id = i.patient_id
WHERE i.deleted_at IS NULL;

-- ============================================================
-- USUARIO DE APLICACIÓN (usado por NestJS)
-- ============================================================
CREATE USER DENTAL_APP IDENTIFIED BY "DentalApp2026!";
GRANT CREATE SESSION TO DENTAL_APP;
GRANT ROL_ADMIN_CLINICA TO DENTAL_APP;

-- ============================================================
-- USUARIOS SIMULADOS POR ROL (opcional, para pruebas)
-- ============================================================
CREATE USER JUAN_RECEPCION IDENTIFIED BY "Reception2026!";
GRANT CREATE SESSION TO JUAN_RECEPCION;
GRANT ROL_RECEPCION TO JUAN_RECEPCION;

CREATE USER MARIA_ODONTOLOGO IDENTIFIED BY "Doctor2026!";
GRANT CREATE SESSION TO MARIA_ODONTOLOGO;
GRANT ROL_ODONTOLOGO TO MARIA_ODONTOLOGO;

CREATE USER PEDRO_FARMACIA IDENTIFIED BY "Pharmacy2026!";
GRANT CREATE SESSION TO PEDRO_FARMACIA;
GRANT ROL_FARMACIA TO PEDRO_FARMACIA;

CREATE USER AUDITOR_GENERAL IDENTIFIED BY "Auditor2026!";
GRANT CREATE SESSION TO AUDITOR_GENERAL;
GRANT ROL_AUDITOR TO AUDITOR_GENERAL;

-- ============================================================
-- CONSULTAS DE VERIFICACIÓN
-- ============================================================

-- Privilegios otorgados a cada rol
SELECT granted_role, privilege, table_name
FROM role_tab_privs
WHERE role IN ('ROL_ADMIN_CLINICA', 'ROL_RECEPCION', 'ROL_ODONTOLOGO',
               'ROL_FARMACIA', 'ROL_AUDITOR')
ORDER BY granted_role, table_name, privilege;

-- Roles asignados a usuarios
SELECT grantee, granted_role
FROM dba_role_privs
WHERE granted_role LIKE 'ROL_%'
ORDER BY grantee, granted_role;