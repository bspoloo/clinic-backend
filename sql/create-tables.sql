-- ============================================================
-- CONFIGURACIÓN DE SESIÓN
-- ============================================================
ALTER SESSION SET NLS_DATE_FORMAT = 'YYYY-MM-DD HH24:MI:SS';
ALTER SESSION SET NLS_TIMESTAMP_FORMAT = 'YYYY-MM-DD HH24:MI:SS.FF';

-- ============================================================
-- TABLA: CLINIC_CONFIG
-- PROPÓSITO: Parámetros institucionales, identidad visual y datos fiscales
-- RELACIONES: Ninguna (tabla raíz de configuración)
-- ============================================================
CREATE TABLE CLINIC_CONFIG (
    id              VARCHAR2(36)    NOT NULL,
    razon_social    VARCHAR2(200)   NOT NULL,
    nit             VARCHAR2(20)    NOT NULL,
    logotipo_url    VARCHAR2(500),
    direccion       VARCHAR2(300),
    telefono        VARCHAR2(30),
    email           VARCHAR2(150),
    created_at      TIMESTAMP       DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at      TIMESTAMP       DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted_at      TIMESTAMP,
    CONSTRAINT pk_clinic_config PRIMARY KEY (id),
    CONSTRAINT uq_clinic_config_nit UNIQUE (nit)
);

-- ============================================================
-- TABLA: ROLE
-- PROPÓSITO: Perfiles de acceso al sistema (RBAC)
-- RELACIONES: 1:N con APP_USER, 1:N con ROLE_PERMISSION
-- ============================================================
CREATE TABLE ROLE (
    id              VARCHAR2(36)    NOT NULL,
    nombre_rol      VARCHAR2(80)    NOT NULL,
    descripcion     VARCHAR2(300),
    created_at      TIMESTAMP       DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at      TIMESTAMP       DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted_at      TIMESTAMP,
    CONSTRAINT pk_role PRIMARY KEY (id),
    CONSTRAINT uq_role_nombre UNIQUE (nombre_rol)
);

-- ============================================================
-- TABLA: PERMISSION
-- PROPÓSITO: Catálogo de privilegios y módulos del software
-- RELACIONES: 1:N con ROLE_PERMISSION
-- ============================================================
CREATE TABLE PERMISSION (
    id              VARCHAR2(36)    NOT NULL,
    nombre_permiso  VARCHAR2(120)   NOT NULL,
    modulo          VARCHAR2(80)    NOT NULL,
    created_at      TIMESTAMP       DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at      TIMESTAMP       DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted_at      TIMESTAMP,
    CONSTRAINT pk_permission PRIMARY KEY (id),
    CONSTRAINT uq_permission_nombre UNIQUE (nombre_permiso)
);

-- ============================================================
-- TABLA: ROLE_PERMISSION
-- PROPÓSITO: Asignación N:M de permisos a roles
-- RELACIONES: N:1 con ROLE, N:1 con PERMISSION
-- ============================================================
CREATE TABLE ROLE_PERMISSION (
    id              VARCHAR2(36)    NOT NULL,
    role_id         VARCHAR2(36)    NOT NULL,
    permission_id   VARCHAR2(36)    NOT NULL,
    created_at      TIMESTAMP       DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at      TIMESTAMP       DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted_at      TIMESTAMP,
    CONSTRAINT pk_role_permission PRIMARY KEY (id),
    CONSTRAINT fk_rp_role FOREIGN KEY (role_id) REFERENCES ROLE (id),
    CONSTRAINT fk_rp_permission FOREIGN KEY (permission_id) REFERENCES PERMISSION (id),
    CONSTRAINT uq_rp_role_permission UNIQUE (role_id, permission_id)
);

-- ============================================================
-- TABLA: APP_USER
-- PROPÓSITO: Cuentas de acceso y credenciales de usuarios
-- RELACIONES: N:1 con ROLE
-- ============================================================
CREATE TABLE APP_USER (
    id              VARCHAR2(36)    NOT NULL,
    username        VARCHAR2(60)    NOT NULL,
    password_hash   VARCHAR2(255)   NOT NULL,
    estado          VARCHAR2(15)    DEFAULT 'ACTIVE' NOT NULL,
    role_id         VARCHAR2(36)    NOT NULL,
    created_at      TIMESTAMP       DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at      TIMESTAMP       DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted_at      TIMESTAMP,
    CONSTRAINT pk_app_user PRIMARY KEY (id),
    CONSTRAINT uq_app_user_username UNIQUE (username),
    CONSTRAINT fk_app_user_role FOREIGN KEY (role_id) REFERENCES ROLE (id),
    CONSTRAINT ck_app_user_estado CHECK (estado IN ('ACTIVE', 'INACTIVE'))
);

-- ============================================================
-- TABLA: SPECIALTY
-- PROPÓSITO: Catálogo de especialidades odontológicas
-- RELACIONES: 1:N con DOCTOR
-- ============================================================
CREATE TABLE SPECIALTY (
    id                  VARCHAR2(36)    NOT NULL,
    nombre_especialidad VARCHAR2(120)   NOT NULL,
    descripcion         VARCHAR2(300),
    created_at          TIMESTAMP       DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at          TIMESTAMP       DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted_at          TIMESTAMP,
    CONSTRAINT pk_specialty PRIMARY KEY (id),
    CONSTRAINT uq_specialty_nombre UNIQUE (nombre_especialidad)
);

-- ============================================================
-- TABLA: DOCTOR
-- PROPÓSITO: Datos profesionales del odontólogo
-- RELACIONES: N:1 con SPECIALTY, 1:N con APPOINTMENT
-- ============================================================
CREATE TABLE DOCTOR (
    id                  VARCHAR2(36)    NOT NULL,
    licencia_matricula  VARCHAR2(40)    NOT NULL,
    nombre              VARCHAR2(100)   NOT NULL,
    apellidos           VARCHAR2(150)   NOT NULL,
    telefono            VARCHAR2(30),
    correo              VARCHAR2(150),
    licencia_activa     NUMBER(1)       DEFAULT 1 NOT NULL,
    specialty_id        VARCHAR2(36)    NOT NULL,
    created_at          TIMESTAMP       DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at          TIMESTAMP       DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted_at          TIMESTAMP,
    CONSTRAINT pk_doctor PRIMARY KEY (id),
    CONSTRAINT uq_doctor_licencia UNIQUE (licencia_matricula),
    CONSTRAINT fk_doctor_specialty FOREIGN KEY (specialty_id) REFERENCES SPECIALTY (id),
    CONSTRAINT ck_doctor_licencia_activa CHECK (licencia_activa IN (0, 1))
);

-- ============================================================
-- TABLA: PATIENT
-- PROPÓSITO: Datos demográficos y clínicos del paciente
-- RELACIONES: 1:N con APPOINTMENT, 1:N con ODONTOGRAM, 1:N con INVOICE
-- ============================================================
CREATE TABLE PATIENT (
    id                  VARCHAR2(36)    NOT NULL,
    ci_documento        VARCHAR2(30)    NOT NULL,
    nombre              VARCHAR2(100)   NOT NULL,
    apellido_paterno    VARCHAR2(100)   NOT NULL,
    apellido_materno    VARCHAR2(100),
    fecha_nacimiento    DATE            NOT NULL,
    genero              VARCHAR2(15),
    telefono            VARCHAR2(30),
    direccion           VARCHAR2(300),
    antecedentes_medicos CLOB,
    alergias            CLOB,
    created_at          TIMESTAMP       DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at          TIMESTAMP       DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted_at          TIMESTAMP,
    CONSTRAINT pk_patient PRIMARY KEY (id),
    CONSTRAINT uq_patient_ci UNIQUE (ci_documento)
);

-- ============================================================
-- TABLA: TREATMENT
-- PROPÓSITO: Catálogo de procedimientos odontológicos y precios
-- RELACIONES: 1:N con INVOICE_ITEM
-- ============================================================
CREATE TABLE TREATMENT (
    id              VARCHAR2(36)    NOT NULL,
    codigo          VARCHAR2(30)    NOT NULL,
    nombre          VARCHAR2(200)   NOT NULL,
    descripcion     VARCHAR2(500),
    precio_base     NUMBER(12,2)    NOT NULL,
    created_at      TIMESTAMP       DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at      TIMESTAMP       DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted_at      TIMESTAMP,
    CONSTRAINT pk_treatment PRIMARY KEY (id),
    CONSTRAINT uq_treatment_codigo UNIQUE (codigo),
    CONSTRAINT ck_treatment_precio CHECK (precio_base >= 0)
);

-- ============================================================
-- TABLA: APPOINTMENT
-- PROPÓSITO: Registro de citas médicas programadas
-- RELACIONES: N:1 con DOCTOR, N:1 con PATIENT, 1:N con PRESCRIPTION,
--             1:N con CERTIFICATE, 1:N con INVOICE
-- ============================================================
CREATE TABLE APPOINTMENT (
    id              VARCHAR2(36)    NOT NULL,
    fecha           DATE            NOT NULL,
    hora            VARCHAR2(8)     NOT NULL,
    motivo_consulta VARCHAR2(500),
    estado          VARCHAR2(20)    DEFAULT 'PENDING' NOT NULL,
    doctor_id       VARCHAR2(36)    NOT NULL,
    patient_id      VARCHAR2(36)    NOT NULL,
    created_at      TIMESTAMP       DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at      TIMESTAMP       DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted_at      TIMESTAMP,
    CONSTRAINT pk_appointment PRIMARY KEY (id),
    CONSTRAINT fk_appointment_doctor FOREIGN KEY (doctor_id) REFERENCES DOCTOR (id),
    CONSTRAINT fk_appointment_patient FOREIGN KEY (patient_id) REFERENCES PATIENT (id),
    CONSTRAINT ck_appointment_estado CHECK (estado IN ('PENDING', 'CONFIRMED', 'ATTENDED', 'CANCELLED'))
);

-- ============================================================
-- TABLA: ODONTOGRAM
-- PROPÓSITO: Cabecera del odontograma digital del paciente
-- RELACIONES: N:1 con PATIENT, 1:N con ODONTOGRAM_DETAIL
-- ============================================================
CREATE TABLE ODONTOGRAM (
    id              VARCHAR2(36)    NOT NULL,
    patient_id      VARCHAR2(36)    NOT NULL,
    created_at      TIMESTAMP       DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at      TIMESTAMP       DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted_at      TIMESTAMP,
    CONSTRAINT pk_odontogram PRIMARY KEY (id),
    CONSTRAINT fk_odontogram_patient FOREIGN KEY (patient_id) REFERENCES PATIENT (id),
    CONSTRAINT uq_odontogram_patient UNIQUE (patient_id)
);

-- ============================================================
-- TABLA: ODONTOGRAM_DETAIL
-- PROPÓSITO: Diagnóstico y tratamiento por pieza dental y superficie
-- RELACIONES: N:1 con ODONTOGRAM (entidad débil)
-- ============================================================
CREATE TABLE ODONTOGRAM_DETAIL (
    id              VARCHAR2(36)    NOT NULL,
    numero_diente   NUMBER(2)       NOT NULL,
    superficie      VARCHAR2(20)    NOT NULL,
    diagnostico     VARCHAR2(120)   NOT NULL,
    tratamiento     VARCHAR2(200),
    odontogram_id   VARCHAR2(36)    NOT NULL,
    created_at      TIMESTAMP       DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at      TIMESTAMP       DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted_at      TIMESTAMP,
    CONSTRAINT pk_odontogram_detail PRIMARY KEY (id),
    CONSTRAINT fk_od_detail_odontogram FOREIGN KEY (odontogram_id) REFERENCES ODONTOGRAM (id),
    CONSTRAINT ck_od_detail_diente CHECK (numero_diente BETWEEN 11 AND 48),
    CONSTRAINT ck_od_detail_superficie CHECK (superficie IN ('OCCLUSAL', 'MESIAL', 'DISTAL', 'VESTIBULAR', 'LINGUAL'))
);

-- ============================================================
-- TABLA: PHARMACY_PRODUCT
-- PROPÓSITO: Insumos y medicamentos en bodega/farmacia
-- RELACIONES: 1:N con INVOICE_ITEM, 1:N con PRESCRIPTION_DETAIL
-- ============================================================
CREATE TABLE PHARMACY_PRODUCT (
    id                  VARCHAR2(36)    NOT NULL,
    codigo              VARCHAR2(40)    NOT NULL,
    descripcion         VARCHAR2(300)   NOT NULL,
    stock               NUMBER(10)      DEFAULT 0 NOT NULL,
    stock_minimo        NUMBER(10)      DEFAULT 0 NOT NULL,
    fecha_caducidad     DATE,
    precio              NUMBER(12,2)    NOT NULL,
    created_at          TIMESTAMP       DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at          TIMESTAMP       DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted_at          TIMESTAMP,
    CONSTRAINT pk_pharmacy_product PRIMARY KEY (id),
    CONSTRAINT uq_pharmacy_product_codigo UNIQUE (codigo),
    CONSTRAINT ck_php_stock CHECK (stock >= 0),
    CONSTRAINT ck_php_stock_minimo CHECK (stock_minimo >= 0),
    CONSTRAINT ck_php_precio CHECK (precio >= 0)
);

-- ============================================================
-- TABLA: PRESCRIPTION
-- PROPÓSITO: Cabecera de receta médica emitida en una consulta
-- RELACIONES: N:1 con APPOINTMENT, 1:N con PRESCRIPTION_DETAIL
-- ============================================================
CREATE TABLE PRESCRIPTION (
    id              VARCHAR2(36)    NOT NULL,
    fecha_emision   TIMESTAMP       DEFAULT CURRENT_TIMESTAMP NOT NULL,
    indicaciones    CLOB,
    appointment_id  VARCHAR2(36)    NOT NULL,
    created_at      TIMESTAMP       DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at      TIMESTAMP       DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted_at      TIMESTAMP,
    CONSTRAINT pk_prescription PRIMARY KEY (id),
    CONSTRAINT fk_prescription_appointment FOREIGN KEY (appointment_id) REFERENCES APPOINTMENT (id)
);

-- ============================================================
-- TABLA: PRESCRIPTION_DETAIL
-- PROPÓSITO: Renglones de medicamentos prescritos
-- RELACIONES: N:1 con PRESCRIPTION (entidad débil), N:1 con PHARMACY_PRODUCT
-- ============================================================
CREATE TABLE PRESCRIPTION_DETAIL (
    id              VARCHAR2(36)    NOT NULL,
    dosis           VARCHAR2(100)   NOT NULL,
    frecuencia      VARCHAR2(100)   NOT NULL,
    duracion        VARCHAR2(100)   NOT NULL,
    prescription_id VARCHAR2(36)    NOT NULL,
    product_id      VARCHAR2(36)    NOT NULL,
    created_at      TIMESTAMP       DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at      TIMESTAMP       DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted_at      TIMESTAMP,
    CONSTRAINT pk_prescription_detail PRIMARY KEY (id),
    CONSTRAINT fk_presc_detail_prescription FOREIGN KEY (prescription_id) REFERENCES PRESCRIPTION (id),
    CONSTRAINT fk_presc_detail_product FOREIGN KEY (product_id) REFERENCES PHARMACY_PRODUCT (id)
);

-- ============================================================
-- TABLA: CERTIFICATE
-- PROPÓSITO: Certificados de atención o reposo médico
-- RELACIONES: N:1 con APPOINTMENT
-- ============================================================
CREATE TABLE CERTIFICATE (
    id              VARCHAR2(36)    NOT NULL,
    tipo            VARCHAR2(40)    NOT NULL,
    dias_reposo     NUMBER(3),
    descripcion     CLOB,
    fecha_emision   TIMESTAMP       DEFAULT CURRENT_TIMESTAMP NOT NULL,
    appointment_id  VARCHAR2(36)    NOT NULL,
    created_at      TIMESTAMP       DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at      TIMESTAMP       DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted_at      TIMESTAMP,
    CONSTRAINT pk_certificate PRIMARY KEY (id),
    CONSTRAINT fk_certificate_appointment FOREIGN KEY (appointment_id) REFERENCES APPOINTMENT (id),
    CONSTRAINT ck_certificate_tipo CHECK (tipo IN ('ATTENDANCE', 'MEDICAL_REST')),
    CONSTRAINT ck_certificate_dias CHECK (dias_reposo IS NULL OR dias_reposo >= 0)
);

-- ============================================================
-- TABLA: INVOICE
-- PROPÓSITO: Cabecera de factura o comprobante de cobro
-- RELACIONES: N:1 con PATIENT, N:1 opcional con APPOINTMENT,
--             1:N con INVOICE_ITEM, 1:N con FINANCIAL_TRANSACTION
-- ============================================================
CREATE TABLE INVOICE (
    id              VARCHAR2(36)    NOT NULL,
    numero_factura  VARCHAR2(40)    NOT NULL,
    fecha           TIMESTAMP       DEFAULT CURRENT_TIMESTAMP NOT NULL,
    subtotal        NUMBER(12,2)    NOT NULL,
    impuesto        NUMBER(12,2)    DEFAULT 0 NOT NULL,
    total           NUMBER(12,2)    NOT NULL,
    estado          VARCHAR2(20)    DEFAULT 'ISSUED' NOT NULL,
    patient_id      VARCHAR2(36)    NOT NULL,
    appointment_id  VARCHAR2(36),
    created_at      TIMESTAMP       DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at      TIMESTAMP       DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted_at      TIMESTAMP,
    CONSTRAINT pk_invoice PRIMARY KEY (id),
    CONSTRAINT uq_invoice_numero UNIQUE (numero_factura),
    CONSTRAINT fk_invoice_patient FOREIGN KEY (patient_id) REFERENCES PATIENT (id),
    CONSTRAINT fk_invoice_appointment FOREIGN KEY (appointment_id) REFERENCES APPOINTMENT (id),
    CONSTRAINT ck_invoice_estado CHECK (estado IN ('ISSUED', 'CANCELLED')),
    CONSTRAINT ck_invoice_subtotal CHECK (subtotal >= 0),
    CONSTRAINT ck_invoice_impuesto CHECK (impuesto >= 0),
    CONSTRAINT ck_invoice_total CHECK (total >= 0)
);

-- ============================================================
-- TABLA: INVOICE_ITEM
-- PROPÓSITO: Renglones de servicios o productos facturados
-- RELACIONES: N:1 con INVOICE (entidad débil),
--             N:1 opcional con TREATMENT, N:1 opcional con PHARMACY_PRODUCT
-- ============================================================
CREATE TABLE INVOICE_ITEM (
    id              VARCHAR2(36)    NOT NULL,
    cantidad        NUMBER(10)      DEFAULT 1 NOT NULL,
    precio_unitario NUMBER(12,2)    NOT NULL,
    subtotal        NUMBER(12,2)    NOT NULL,
    invoice_id      VARCHAR2(36)    NOT NULL,
    treatment_id    VARCHAR2(36),
    product_id      VARCHAR2(36),
    created_at      TIMESTAMP       DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at      TIMESTAMP       DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted_at      TIMESTAMP,
    CONSTRAINT pk_invoice_item PRIMARY KEY (id),
    CONSTRAINT fk_inv_item_invoice FOREIGN KEY (invoice_id) REFERENCES INVOICE (id),
    CONSTRAINT fk_inv_item_treatment FOREIGN KEY (treatment_id) REFERENCES TREATMENT (id),
    CONSTRAINT fk_inv_item_product FOREIGN KEY (product_id) REFERENCES PHARMACY_PRODUCT (id),
    CONSTRAINT ck_inv_item_cantidad CHECK (cantidad > 0),
    CONSTRAINT ck_inv_item_precio CHECK (precio_unitario >= 0),
    CONSTRAINT ck_inv_item_subtotal CHECK (subtotal >= 0),
    CONSTRAINT ck_inv_item_referencia CHECK (
        (treatment_id IS NOT NULL AND product_id IS NULL)
        OR (treatment_id IS NULL AND product_id IS NOT NULL)
    )
);

-- ============================================================
-- TABLA: FINANCIAL_TRANSACTION
-- PROPÓSITO: Registro contable de ingresos y egresos
-- RELACIONES: N:1 opcional con INVOICE
-- ============================================================
CREATE TABLE FINANCIAL_TRANSACTION (
    id              VARCHAR2(36)    NOT NULL,
    tipo            VARCHAR2(10)    NOT NULL,
    monto           NUMBER(12,2)    NOT NULL,
    descripcion     VARCHAR2(300)   NOT NULL,
    fecha           TIMESTAMP       DEFAULT CURRENT_TIMESTAMP NOT NULL,
    invoice_id      VARCHAR2(36),
    created_at      TIMESTAMP       DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at      TIMESTAMP       DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted_at      TIMESTAMP,
    CONSTRAINT pk_financial_transaction PRIMARY KEY (id),
    CONSTRAINT fk_fin_trans_invoice FOREIGN KEY (invoice_id) REFERENCES INVOICE (id),
    CONSTRAINT ck_fin_trans_tipo CHECK (tipo IN ('INCOME', 'EXPENSE')),
    CONSTRAINT ck_fin_trans_monto CHECK (monto >= 0)
);


-- ============================================================
-- ÍNDICES PARA OPTIMIZACIÓN DE CONSULTAS FRECUENTES
-- ============================================================

-- Búsqueda de usuarios por rol
CREATE INDEX idx_app_user_role ON APP_USER (role_id);

-- Búsqueda de médicos por especialidad
CREATE INDEX idx_doctor_specialty ON DOCTOR (specialty_id);

-- Agenda: citas por doctor y fecha (control de solapamiento)
CREATE INDEX idx_appointment_doctor_date ON APPOINTMENT (doctor_id, fecha, hora);

-- Agenda: citas por paciente y fecha
CREATE INDEX idx_appointment_patient_date ON APPOINTMENT (patient_id, fecha, hora);

-- Estado de citas (dashboard)
CREATE INDEX idx_appointment_estado ON APPOINTMENT (estado);

-- Detalle de odontograma por cabecera
CREATE INDEX idx_od_detail_odontogram ON ODONTOGRAM_DETAIL (odontogram_id);

-- Recetas por cita
CREATE INDEX idx_prescription_appointment ON PRESCRIPTION (appointment_id);

-- Detalle de receta por receta y producto
CREATE INDEX idx_presc_detail_prescription ON PRESCRIPTION_DETAIL (prescription_id);
CREATE INDEX idx_presc_detail_product ON PRESCRIPTION_DETAIL (product_id);

-- Certificados por cita
CREATE INDEX idx_certificate_appointment ON CERTIFICATE (appointment_id);

-- Facturas por paciente y fecha
CREATE INDEX idx_invoice_patient_date ON INVOICE (patient_id, fecha);

-- Facturas por estado
CREATE INDEX idx_invoice_estado ON INVOICE (estado);

-- Detalle de factura por cabecera
CREATE INDEX idx_inv_item_invoice ON INVOICE_ITEM (invoice_id);
CREATE INDEX idx_inv_item_treatment ON INVOICE_ITEM (treatment_id);
CREATE INDEX idx_inv_item_product ON INVOICE_ITEM (product_id);

-- Movimientos financieros por fecha y tipo (reportes)
CREATE INDEX idx_fin_trans_fecha ON FINANCIAL_TRANSACTION (fecha);
CREATE INDEX idx_fin_trans_tipo ON FINANCIAL_TRANSACTION (tipo);
CREATE INDEX idx_fin_trans_invoice ON FINANCIAL_TRANSACTION (invoice_id);

-- Permisos por rol (RBAC)
CREATE INDEX idx_rp_role ON ROLE_PERMISSION (role_id);
CREATE INDEX idx_rp_permission ON ROLE_PERMISSION (permission_id);

-- ============================================================
-- COMENTARIOS DE TABLAS
-- ============================================================
COMMENT ON TABLE CLINIC_CONFIG IS 'Configuración institucional: identidad visual, razón social y datos fiscales';
COMMENT ON TABLE ROLE IS 'Roles del sistema para control de acceso (RBAC)';
COMMENT ON TABLE PERMISSION IS 'Catálogo de permisos y módulos del sistema';
COMMENT ON TABLE ROLE_PERMISSION IS 'Asignación N:M de permisos a roles';
COMMENT ON TABLE APP_USER IS 'Usuarios del sistema con credenciales y rol asignado';
COMMENT ON TABLE SPECIALTY IS 'Catálogo de especialidades odontológicas';
COMMENT ON TABLE DOCTOR IS 'Personal médico con licencia y especialidad';
COMMENT ON TABLE PATIENT IS 'Pacientes con datos demográficos y clínicos';
COMMENT ON TABLE TREATMENT IS 'Catálogo de tratamientos odontológicos y precios';
COMMENT ON TABLE APPOINTMENT IS 'Citas médicas programadas';
COMMENT ON TABLE ODONTOGRAM IS 'Cabecera del odontograma digital del paciente';
COMMENT ON TABLE ODONTOGRAM_DETAIL IS 'Diagnóstico por pieza dental y superficie';
COMMENT ON TABLE PHARMACY_PRODUCT IS 'Inventario de medicamentos e insumos dentales';
COMMENT ON TABLE PRESCRIPTION IS 'Cabecera de receta médica';
COMMENT ON TABLE PRESCRIPTION_DETAIL IS 'Renglones de medicamentos prescritos';
COMMENT ON TABLE CERTIFICATE IS 'Certificados de atención o reposo médico';
COMMENT ON TABLE INVOICE IS 'Cabecera de factura o comprobante de cobro';
COMMENT ON TABLE INVOICE_ITEM IS 'Renglones de servicios o productos facturados';
COMMENT ON TABLE FINANCIAL_TRANSACTION IS 'Registro contable de ingresos y egresos';

-- ============================================================
-- COMENTARIOS DE COLUMNAS CLAVE
-- ============================================================
COMMENT ON COLUMN CLINIC_CONFIG.nit IS 'NIT único de la clínica (clave candidata)';
COMMENT ON COLUMN ROLE.nombre_rol IS 'Nombre único del rol';
COMMENT ON COLUMN PERMISSION.modulo IS 'Módulo del sistema al que pertenece el permiso';
COMMENT ON COLUMN APP_USER.password_hash IS 'Hash de contraseña (Bcrypt/PBKDF2)';
COMMENT ON COLUMN APP_USER.estado IS 'Estado de la cuenta: ACTIVE o INACTIVE';
COMMENT ON COLUMN DOCTOR.licencia_matricula IS 'Matrícula profesional única del médico';
COMMENT ON COLUMN DOCTOR.licencia_activa IS '1 = licencia activa, 0 = inactiva';
COMMENT ON COLUMN PATIENT.ci_documento IS 'Documento de identidad único del paciente';
COMMENT ON COLUMN PATIENT.antecedentes_medicos IS 'Antecedentes patológicos en texto libre (CLOB)';
COMMENT ON COLUMN PATIENT.alergias IS 'Alergias conocidas del paciente (CLOB)';
COMMENT ON COLUMN APPOINTMENT.estado IS 'PENDING, CONFIRMED, ATTENDED o CANCELLED';
COMMENT ON COLUMN ODONTOGRAM_DETAIL.numero_diente IS 'Número FDI de la pieza dental (11-48)';
COMMENT ON COLUMN ODONTOGRAM_DETAIL.superficie IS 'Superficie dental afectada';
COMMENT ON COLUMN PHARMACY_PRODUCT.stock IS 'Cantidad disponible en inventario';
COMMENT ON COLUMN PHARMACY_PRODUCT.stock_minimo IS 'Umbral mínimo para alerta de reposición';
COMMENT ON COLUMN INVOICE.estado IS 'ISSUED o CANCELLED';
COMMENT ON COLUMN INVOICE_ITEM.treatment_id IS 'Servicio facturado (mutuamente excluyente con product_id)';
COMMENT ON COLUMN INVOICE_ITEM.product_id IS 'Producto facturado (mutuamente excluyente con treatment_id)';
COMMENT ON COLUMN FINANCIAL_TRANSACTION.tipo IS 'INCOME o EXPENSE';