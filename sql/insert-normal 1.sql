SET SERVEROUTPUT ON;

-- ============================================================
-- FUNCIÓN: genera un UUID con formato 8-4-4-4-12
-- ============================================================
CREATE OR REPLACE FUNCTION fn_gen_uuid RETURN VARCHAR2 IS
    v_raw RAW(16) := SYS_GUID();
    v_hex VARCHAR2(32);
BEGIN
    v_hex := RAWTOHEX(v_raw);
    RETURN LOWER(
        SUBSTR(v_hex, 1, 8)  || '-' ||
        SUBSTR(v_hex, 9, 4)  || '-' ||
        SUBSTR(v_hex, 13, 4) || '-' ||
        SUBSTR(v_hex, 17, 4) || '-' ||
        SUBSTR(v_hex, 21, 12)
    );
END fn_gen_uuid;
/

-- ============================================================
-- SP: insertar rol
-- ============================================================
CREATE OR REPLACE PROCEDURE sp_insertar_rol(
    p_nombre_rol  IN VARCHAR2,
    p_descripcion IN VARCHAR2,
    p_id          OUT VARCHAR2
) IS
BEGIN
    p_id := fn_gen_uuid();
    INSERT INTO ROLE (id, nombre_rol, descripcion)
    VALUES (p_id, p_nombre_rol, p_descripcion);
END sp_insertar_rol;
/

-- ============================================================
-- SP: insertar permiso
-- ============================================================
CREATE OR REPLACE PROCEDURE sp_insertar_permiso(
    p_nombre_permiso IN VARCHAR2,
    p_modulo         IN VARCHAR2,
    p_id             OUT VARCHAR2
) IS
BEGIN
    p_id := fn_gen_uuid();
    INSERT INTO PERMISSION (id, nombre_permiso, modulo)
    VALUES (p_id, p_nombre_permiso, p_modulo);
END sp_insertar_permiso;
/

-- ============================================================
-- SP: asignar permiso a rol
-- ============================================================
CREATE OR REPLACE PROCEDURE sp_asignar_permiso(
    p_role_id       IN VARCHAR2,
    p_permission_id IN VARCHAR2
) IS
BEGIN
    INSERT INTO ROLE_PERMISSION (id, role_id, permission_id)
    VALUES (fn_gen_uuid(), p_role_id, p_permission_id);
END sp_asignar_permiso;
/

-- ============================================================
-- SP: insertar usuario
-- ============================================================
CREATE OR REPLACE PROCEDURE sp_insertar_usuario(
    p_username    IN VARCHAR2,
    p_password    IN VARCHAR2,
    p_estado      IN VARCHAR2,
    p_role_id     IN VARCHAR2,
    p_id          OUT VARCHAR2
) IS
BEGIN
    p_id := fn_gen_uuid();
    INSERT INTO APP_USER (id, username, password_hash, estado, role_id)
    VALUES (p_id, p_username, p_password, p_estado, p_role_id);
END sp_insertar_usuario;
/

-- ============================================================
-- SP: insertar especialidad
-- ============================================================
CREATE OR REPLACE PROCEDURE sp_insertar_especialidad(
    p_nombre      IN VARCHAR2,
    p_descripcion IN VARCHAR2,
    p_id          OUT VARCHAR2
) IS
BEGIN
    p_id := fn_gen_uuid();
    INSERT INTO SPECIALTY (id, nombre_especialidad, descripcion)
    VALUES (p_id, p_nombre, p_descripcion);
END sp_insertar_especialidad;
/

-- ============================================================
-- SP: insertar médico
-- ============================================================
CREATE OR REPLACE PROCEDURE sp_insertar_medico(
    p_licencia    IN VARCHAR2,
    p_nombre      IN VARCHAR2,
    p_apellidos   IN VARCHAR2,
    p_telefono    IN VARCHAR2,
    p_correo      IN VARCHAR2,
    p_specialty_id IN VARCHAR2,
    p_id          OUT VARCHAR2
) IS
BEGIN
    p_id := fn_gen_uuid();
    INSERT INTO DOCTOR (id, licencia_matricula, nombre, apellidos, telefono, correo, licencia_activa, specialty_id)
    VALUES (p_id, p_licencia, p_nombre, p_apellidos, p_telefono, p_correo, 1, p_specialty_id);
END sp_insertar_medico;
/

-- ============================================================
-- SP: insertar paciente
-- ============================================================
CREATE OR REPLACE PROCEDURE sp_insertar_paciente(
    p_documento       IN VARCHAR2,
    p_nombre          IN VARCHAR2,
    p_apellido_pat    IN VARCHAR2,
    p_apellido_mat    IN VARCHAR2,
    p_fecha_nac       IN DATE,
    p_genero          IN VARCHAR2,
    p_telefono        IN VARCHAR2,
    p_direccion       IN VARCHAR2,
    p_antecedentes    IN CLOB,
    p_alergias        IN CLOB,
    p_id              OUT VARCHAR2
) IS
BEGIN
    p_id := fn_gen_uuid();
    INSERT INTO PATIENT (id, ci_documento, nombre, apellido_paterno, apellido_materno,
                         fecha_nacimiento, genero, telefono, direccion,
                         antecedentes_medicos, alergias)
    VALUES (p_id, p_documento, p_nombre, p_apellido_pat, p_apellido_mat,
            p_fecha_nac, p_genero, p_telefono, p_direccion,
            p_antecedentes, p_alergias);
END sp_insertar_paciente;
/

-- ============================================================
-- SP: insertar tratamiento
-- ============================================================
CREATE OR REPLACE PROCEDURE sp_insertar_tratamiento(
    p_codigo      IN VARCHAR2,
    p_nombre      IN VARCHAR2,
    p_descripcion IN VARCHAR2,
    p_precio      IN NUMBER,
    p_id          OUT VARCHAR2
) IS
BEGIN
    p_id := fn_gen_uuid();
    INSERT INTO TREATMENT (id, codigo, nombre, descripcion, precio_base)
    VALUES (p_id, p_codigo, p_nombre, p_descripcion, p_precio);
END sp_insertar_tratamiento;
/

-- ============================================================
-- SP: insertar producto de farmacia
-- ============================================================
CREATE OR REPLACE PROCEDURE sp_insertar_producto(
    p_codigo     IN VARCHAR2,
    p_descripcion IN VARCHAR2,
    p_stock      IN NUMBER,
    p_minimo     IN NUMBER,
    p_caducidad  IN DATE,
    p_precio     IN NUMBER,
    p_id         OUT VARCHAR2
) IS
BEGIN
    p_id := fn_gen_uuid();
    INSERT INTO PHARMACY_PRODUCT (id, codigo, descripcion, stock, stock_minimo,
                                  fecha_caducidad, precio)
    VALUES (p_id, p_codigo, p_descripcion, p_stock, p_minimo, p_caducidad, p_precio);
END sp_insertar_producto;
/

-- ============================================================
-- SP: crear cita
-- ============================================================
CREATE OR REPLACE PROCEDURE sp_crear_cita(
    p_fecha      IN DATE,
    p_hora       IN VARCHAR2,
    p_motivo     IN VARCHAR2,
    p_estado     IN VARCHAR2,
    p_doctor_id  IN VARCHAR2,
    p_patient_id IN VARCHAR2,
    p_id         OUT VARCHAR2
) IS
BEGIN
    p_id := fn_gen_uuid();
    INSERT INTO APPOINTMENT (id, fecha, hora, motivo_consulta, estado, doctor_id, patient_id)
    VALUES (p_id, p_fecha, p_hora, p_motivo, p_estado, p_doctor_id, p_patient_id);
END sp_crear_cita;
/

-- ============================================================
-- SP: cambiar estado de cita
-- ============================================================
CREATE OR REPLACE PROCEDURE sp_cambiar_estado_cita(
    p_appointment_id IN VARCHAR2,
    p_nuevo_estado   IN VARCHAR2
) IS
BEGIN
    UPDATE APPOINTMENT SET estado = p_nuevo_estado WHERE id = p_appointment_id;
END sp_cambiar_estado_cita;
/

-- ============================================================
-- SP: crear odontograma para paciente
-- ============================================================
CREATE OR REPLACE PROCEDURE sp_crear_odontograma(
    p_patient_id IN VARCHAR2,
    p_id         OUT VARCHAR2
) IS
BEGIN
    p_id := fn_gen_uuid();
    INSERT INTO ODONTOGRAM (id, patient_id) VALUES (p_id, p_patient_id);
END sp_crear_odontograma;
/

-- ============================================================
-- SP: agregar detalle al odontograma
-- ============================================================
CREATE OR REPLACE PROCEDURE sp_agregar_detalle_odontograma(
    p_odontogram_id IN VARCHAR2,
    p_diente        IN NUMBER,
    p_superficie    IN VARCHAR2,
    p_diagnostico   IN VARCHAR2,
    p_tratamiento   IN VARCHAR2
) IS
BEGIN
    INSERT INTO ODONTOGRAM_DETAIL (id, numero_diente, superficie, diagnostico, tratamiento, odontogram_id)
    VALUES (fn_gen_uuid(), p_diente, p_superficie, p_diagnostico, p_tratamiento, p_odontogram_id);
END sp_agregar_detalle_odontograma;
/

-- ============================================================
-- SP: crear receta
-- ============================================================
CREATE OR REPLACE PROCEDURE sp_crear_receta(
    p_indicaciones   IN CLOB,
    p_appointment_id IN VARCHAR2,
    p_id             OUT VARCHAR2
) IS
BEGIN
    p_id := fn_gen_uuid();
    INSERT INTO PRESCRIPTION (id, fecha_emision, indicaciones, appointment_id)
    VALUES (p_id, CURRENT_TIMESTAMP, p_indicaciones, p_appointment_id);
END sp_crear_receta;
/

-- ============================================================
-- SP: agregar detalle de receta
-- ============================================================
CREATE OR REPLACE PROCEDURE sp_agregar_detalle_receta(
    p_prescription_id IN VARCHAR2,
    p_product_id      IN VARCHAR2,
    p_dosis           IN VARCHAR2,
    p_frecuencia      IN VARCHAR2,
    p_duracion        IN VARCHAR2
) IS
BEGIN
    INSERT INTO PRESCRIPTION_DETAIL (id, dosis, frecuencia, duracion, prescription_id, product_id)
    VALUES (fn_gen_uuid(), p_dosis, p_frecuencia, p_duracion, p_prescription_id, p_product_id);
END sp_agregar_detalle_receta;
/

-- ============================================================
-- SP: crear certificado
-- ============================================================
CREATE OR REPLACE PROCEDURE sp_crear_certificado(
    p_tipo           IN VARCHAR2,
    p_dias_reposo    IN NUMBER,
    p_descripcion    IN CLOB,
    p_appointment_id IN VARCHAR2,
    p_id             OUT VARCHAR2
) IS
BEGIN
    p_id := fn_gen_uuid();
    INSERT INTO CERTIFICATE (id, tipo, dias_reposo, descripcion, fecha_emision, appointment_id)
    VALUES (p_id, p_tipo, p_dias_reposo, p_descripcion, CURRENT_TIMESTAMP, p_appointment_id);
END sp_crear_certificado;
/

-- ============================================================
-- SP: crear factura
-- ============================================================
CREATE OR REPLACE PROCEDURE sp_crear_factura(
    p_numero_factura IN VARCHAR2,
    p_subtotal       IN NUMBER,
    p_impuesto       IN NUMBER,
    p_total          IN NUMBER,
    p_estado         IN VARCHAR2,
    p_patient_id     IN VARCHAR2,
    p_appointment_id IN VARCHAR2,
    p_id             OUT VARCHAR2
) IS
BEGIN
    p_id := fn_gen_uuid();
    INSERT INTO INVOICE (id, numero_factura, fecha, subtotal, impuesto, total, estado, patient_id, appointment_id)
    VALUES (p_id, p_numero_factura, CURRENT_TIMESTAMP, p_subtotal, p_impuesto, p_total,
            p_estado, p_patient_id, p_appointment_id);
END sp_crear_factura;
/

-- ============================================================
-- SP: agregar ítem a factura (tratamiento o producto)
-- ============================================================
CREATE OR REPLACE PROCEDURE sp_agregar_item_factura(
    p_invoice_id    IN VARCHAR2,
    p_cantidad      IN NUMBER,
    p_precio_unit   IN NUMBER,
    p_treatment_id  IN VARCHAR2,
    p_product_id    IN VARCHAR2
) IS
    v_subtotal NUMBER(12,2) := p_cantidad * p_precio_unit;
BEGIN
    INSERT INTO INVOICE_ITEM (id, cantidad, precio_unitario, subtotal, invoice_id, treatment_id, product_id)
    VALUES (fn_gen_uuid(), p_cantidad, p_precio_unit, v_subtotal,
            p_invoice_id, p_treatment_id, p_product_id);

    -- Si es producto, descontar stock (RN04)
    IF p_product_id IS NOT NULL THEN
        UPDATE PHARMACY_PRODUCT
        SET stock = stock - p_cantidad
        WHERE id = p_product_id AND stock >= p_cantidad;

        IF SQL%ROWCOUNT = 0 THEN
            RAISE_APPLICATION_ERROR(-20001, 'Stock insuficiente para producto ' || p_product_id);
        END IF;
    END IF;
END sp_agregar_item_factura;
/

-- ============================================================
-- SP: registrar transacción financiera
-- ============================================================
CREATE OR REPLACE PROCEDURE sp_registrar_transaccion(
    p_tipo        IN VARCHAR2,
    p_monto       IN NUMBER,
    p_descripcion IN VARCHAR2,
    p_invoice_id  IN VARCHAR2,
    p_id          OUT VARCHAR2
) IS
BEGIN
    p_id := fn_gen_uuid();
    INSERT INTO FINANCIAL_TRANSACTION (id, tipo, monto, descripcion, fecha, invoice_id)
    VALUES (p_id, p_tipo, p_monto, p_descripcion, CURRENT_TIMESTAMP, p_invoice_id);
END sp_registrar_transaccion;
/

-- ============================================================
-- SP: anular factura (RN10) – revierte stock y genera EGRESO
-- ============================================================
CREATE OR REPLACE PROCEDURE sp_anular_factura(
    p_invoice_id IN VARCHAR2
) IS
    v_total  NUMBER(12,2);
    v_numero VARCHAR2(40);
    CURSOR c_items IS
        SELECT product_id, cantidad FROM INVOICE_ITEM
        WHERE invoice_id = p_invoice_id AND product_id IS NOT NULL;
BEGIN
    SELECT total, numero_factura INTO v_total, v_numero
    FROM INVOICE WHERE id = p_invoice_id AND estado = 'ISSUED';

    FOR r IN c_items LOOP
        UPDATE PHARMACY_PRODUCT SET stock = stock + r.cantidad WHERE id = r.product_id;
    END LOOP;

    UPDATE INVOICE SET estado = 'CANCELLED' WHERE id = p_invoice_id;

    INSERT INTO FINANCIAL_TRANSACTION (id, tipo, monto, descripcion, fecha, invoice_id)
    VALUES (fn_gen_uuid(), 'EXPENSE', v_total, 'Anulacion factura ' || v_numero,
            CURRENT_TIMESTAMP, p_invoice_id);
END sp_anular_factura;
/

-- ============================================================
-- SP: insertar configuración de la clínica
-- ============================================================
CREATE OR REPLACE PROCEDURE sp_insertar_config_clinica(
    p_razon_social IN VARCHAR2,
    p_nit          IN VARCHAR2,
    p_logo         IN VARCHAR2,
    p_direccion    IN VARCHAR2,
    p_telefono     IN VARCHAR2,
    p_email        IN VARCHAR2,
    p_id           OUT VARCHAR2
) IS
BEGIN
    p_id := fn_gen_uuid();
    INSERT INTO CLINIC_CONFIG (id, razon_social, nit, logotipo_url, direccion, telefono, email)
    VALUES (p_id, p_razon_social, p_nit, p_logo, p_direccion, p_telefono, p_email);
END sp_insertar_config_clinica;
/