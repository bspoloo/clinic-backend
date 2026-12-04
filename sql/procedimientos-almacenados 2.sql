SET SERVEROUTPUT ON;

DECLARE
    -- ============================================================
    -- VARIABLES DE IDs (UUIDs)
    -- ============================================================
    v_id_role_admin        VARCHAR2(36);
    v_id_role_reception    VARCHAR2(36);
    v_id_role_doctor       VARCHAR2(36);
    v_id_role_pharmacy     VARCHAR2(36);

    v_id_perm_manage_users VARCHAR2(36);
    v_id_perm_manage_cfg   VARCHAR2(36);
    v_id_perm_manage_appt  VARCHAR2(36);
    v_id_perm_manage_clin  VARCHAR2(36);
    v_id_perm_manage_inv   VARCHAR2(36);
    v_id_perm_manage_bill  VARCHAR2(36);

    v_id_specialty_ortho   VARCHAR2(36);
    v_id_specialty_endo    VARCHAR2(36);
    v_id_specialty_perio   VARCHAR2(36);
    v_id_specialty_surgery VARCHAR2(36);

    v_id_doctor_1          VARCHAR2(36);
    v_id_doctor_2          VARCHAR2(36);

    v_id_patient_1         VARCHAR2(36);
    v_id_patient_2         VARCHAR2(36);
    v_id_patient_3         VARCHAR2(36);

    v_id_treatment_clean   VARCHAR2(36);
    v_id_treatment_fill    VARCHAR2(36);
    v_id_treatment_root    VARCHAR2(36);
    v_id_treatment_extract VARCHAR2(36);

    v_id_appt_1            VARCHAR2(36);
    v_id_appt_2            VARCHAR2(36);
    v_id_appt_3            VARCHAR2(36);
    v_id_appt_4            VARCHAR2(36);

    v_id_odontogram_1      VARCHAR2(36);
    v_id_odontogram_2      VARCHAR2(36);

    v_id_product_ibu       VARCHAR2(36);
    v_id_product_amox      VARCHAR2(36);
    v_id_product_gauze     VARCHAR2(36);

    v_id_prescription_1    VARCHAR2(36);
    v_id_certificate_1     VARCHAR2(36);

    v_id_invoice_1         VARCHAR2(36);
    v_id_invoice_2         VARCHAR2(36);
    v_id_invoice_3         VARCHAR2(36);

    v_id_user_admin        VARCHAR2(36);
    v_id_user_reception    VARCHAR2(36);
    v_id_user_doctor       VARCHAR2(36);

    -- ============================================================
    -- FUNCIÓN LOCAL: genera un UUID con formato 8-4-4-4-12
    -- ============================================================
    FUNCTION gen_uuid RETURN VARCHAR2 IS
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
    END;

    -- ============================================================
    -- PROCEDIMIENTO LOCAL: Rol (busca por nombre o crea)
    -- ============================================================
    PROCEDURE get_create_role(p_name IN VARCHAR2, p_desc IN VARCHAR2, p_id OUT VARCHAR2) IS
    BEGIN
        SELECT id INTO p_id FROM ROLE WHERE nombre_rol = p_name AND deleted_at IS NULL;
    EXCEPTION
        WHEN NO_DATA_FOUND THEN
            p_id := gen_uuid();
            INSERT INTO ROLE (id, nombre_rol, descripcion)
            VALUES (p_id, p_name, p_desc);
    END;

    -- ============================================================
    -- PROCEDIMIENTO LOCAL: Permiso (busca por nombre o crea)
    -- ============================================================
    PROCEDURE get_create_permission(p_name IN VARCHAR2, p_module IN VARCHAR2, p_id OUT VARCHAR2) IS
    BEGIN
        SELECT id INTO p_id FROM PERMISSION WHERE nombre_permiso = p_name AND deleted_at IS NULL;
    EXCEPTION
        WHEN NO_DATA_FOUND THEN
            p_id := gen_uuid();
            INSERT INTO PERMISSION (id, nombre_permiso, modulo)
            VALUES (p_id, p_name, p_module);
    END;

    -- ============================================================
    -- PROCEDIMIENTO LOCAL: Asignar permiso a rol (si no existe)
    -- ============================================================
    PROCEDURE assign_permission(p_role_id IN VARCHAR2, p_perm_id IN VARCHAR2) IS
        v_exists NUMBER;
    BEGIN
        SELECT COUNT(*) INTO v_exists
        FROM ROLE_PERMISSION
        WHERE role_id = p_role_id AND permission_id = p_perm_id AND deleted_at IS NULL;

        IF v_exists = 0 THEN
            INSERT INTO ROLE_PERMISSION (id, role_id, permission_id)
            VALUES (gen_uuid(), p_role_id, p_perm_id);
        END IF;
    END;

    -- ============================================================
    -- PROCEDIMIENTO LOCAL: Usuario (busca por username o crea)
    -- ============================================================
    PROCEDURE get_create_user(
        p_username IN VARCHAR2,
        p_password IN VARCHAR2,
        p_role_id  IN VARCHAR2,
        p_id       OUT VARCHAR2
    ) IS
    BEGIN
        SELECT id INTO p_id FROM APP_USER WHERE username = p_username AND deleted_at IS NULL;
    EXCEPTION
        WHEN NO_DATA_FOUND THEN
            p_id := gen_uuid();
            INSERT INTO APP_USER (id, username, password_hash, estado, role_id)
            VALUES (p_id, p_username, p_password, 'ACTIVE', p_role_id);
    END;

    -- ============================================================
    -- PROCEDIMIENTO LOCAL: Especialidad (busca por nombre o crea)
    -- ============================================================
    PROCEDURE get_create_specialty(p_name IN VARCHAR2, p_desc IN VARCHAR2, p_id OUT VARCHAR2) IS
    BEGIN
        SELECT id INTO p_id FROM SPECIALTY WHERE nombre_especialidad = p_name AND deleted_at IS NULL;
    EXCEPTION
        WHEN NO_DATA_FOUND THEN
            p_id := gen_uuid();
            INSERT INTO SPECIALTY (id, nombre_especialidad, descripcion)
            VALUES (p_id, p_name, p_desc);
    END;

    -- ============================================================
    -- PROCEDIMIENTO LOCAL: Médico (busca por licencia o crea)
    -- ============================================================
    PROCEDURE get_create_doctor(
        p_license  IN VARCHAR2,
        p_first    IN VARCHAR2,
        p_last     IN VARCHAR2,
        p_phone    IN VARCHAR2,
        p_email    IN VARCHAR2,
        p_spec_id  IN VARCHAR2,
        p_id       OUT VARCHAR2
    ) IS
    BEGIN
        SELECT id INTO p_id FROM DOCTOR WHERE licencia_matricula = p_license AND deleted_at IS NULL;
    EXCEPTION
        WHEN NO_DATA_FOUND THEN
            p_id := gen_uuid();
            INSERT INTO DOCTOR (id, licencia_matricula, nombre, apellidos, telefono, correo, licencia_activa, specialty_id)
            VALUES (p_id, p_license, p_first, p_last, p_phone, p_email, 1, p_spec_id);
    END;

    -- ============================================================
    -- PROCEDIMIENTO LOCAL: Paciente (busca por documento o crea)
    -- ============================================================
    PROCEDURE get_create_patient(
        p_doc       IN VARCHAR2,
        p_first     IN VARCHAR2,
        p_last_pat  IN VARCHAR2,
        p_last_mat  IN VARCHAR2,
        p_birth     IN DATE,
        p_gender    IN VARCHAR2,
        p_phone     IN VARCHAR2,
        p_address   IN VARCHAR2,
        p_id        OUT VARCHAR2
    ) IS
    BEGIN
        SELECT id INTO p_id FROM PATIENT WHERE ci_documento = p_doc AND deleted_at IS NULL;
    EXCEPTION
        WHEN NO_DATA_FOUND THEN
            p_id := gen_uuid();
            INSERT INTO PATIENT (id, ci_documento, nombre, apellido_paterno, apellido_materno,
                                 fecha_nacimiento, genero, telefono, direccion,
                                 antecedentes_medicos, alergias)
            VALUES (p_id, p_doc, p_first, p_last_pat, p_last_mat,
                    p_birth, p_gender, p_phone, p_address,
                    NULL, NULL);
    END;

    -- ============================================================
    -- PROCEDIMIENTO LOCAL: Tratamiento (busca por código o crea)
    -- ============================================================
    PROCEDURE get_create_treatment(
        p_code     IN VARCHAR2,
        p_name     IN VARCHAR2,
        p_desc     IN VARCHAR2,
        p_price    IN NUMBER,
        p_id       OUT VARCHAR2
    ) IS
    BEGIN
        SELECT id INTO p_id FROM TREATMENT WHERE codigo = p_code AND deleted_at IS NULL;
    EXCEPTION
        WHEN NO_DATA_FOUND THEN
            p_id := gen_uuid();
            INSERT INTO TREATMENT (id, codigo, nombre, descripcion, precio_base)
            VALUES (p_id, p_code, p_name, p_desc, p_price);
    END;

    -- ============================================================
    -- PROCEDIMIENTO LOCAL: Producto de farmacia (busca por código o crea)
    -- ============================================================
    PROCEDURE get_create_product(
        p_code     IN VARCHAR2,
        p_desc     IN VARCHAR2,
        p_stock    IN NUMBER,
        p_min      IN NUMBER,
        p_exp      IN DATE,
        p_price    IN NUMBER,
        p_id       OUT VARCHAR2
    ) IS
    BEGIN
        SELECT id INTO p_id FROM PHARMACY_PRODUCT WHERE codigo = p_code AND deleted_at IS NULL;
    EXCEPTION
        WHEN NO_DATA_FOUND THEN
            p_id := gen_uuid();
            INSERT INTO PHARMACY_PRODUCT (id, codigo, descripcion, stock, stock_minimo,
                                          fecha_caducidad, precio)
            VALUES (p_id, p_code, p_desc, p_stock, p_min, p_exp, p_price);
    END;

    -- ============================================================
    -- PROCEDIMIENTO LOCAL: Cita (busca por doctor+fecha+hora o crea)
    -- ============================================================
    PROCEDURE get_create_appointment(
        p_doctor   IN VARCHAR2,
        p_patient  IN VARCHAR2,
        p_date     IN DATE,
        p_time     IN VARCHAR2,
        p_reason   IN VARCHAR2,
        p_status   IN VARCHAR2,
        p_id       OUT VARCHAR2
    ) IS
    BEGIN
        SELECT id INTO p_id
        FROM APPOINTMENT
        WHERE doctor_id = p_doctor
          AND patient_id = p_patient
          AND fecha = p_date
          AND hora = p_time
          AND deleted_at IS NULL;
    EXCEPTION
        WHEN NO_DATA_FOUND THEN
            p_id := gen_uuid();
            INSERT INTO APPOINTMENT (id, fecha, hora, motivo_consulta, estado, doctor_id, patient_id)
            VALUES (p_id, p_date, p_time, p_reason, p_status, p_doctor, p_patient);
    END;

BEGIN
    DBMS_OUTPUT.PUT_LINE('--- INICIANDO CARGA DE DATOS DE EJEMPLO: CLÍNICA DENTAL ---');

    -- ============================================================
    -- 1. ROLES
    -- ============================================================
    get_create_role('Administrador', 'Acceso total al sistema',             v_id_role_admin);
    get_create_role('Recepcion',     'Gestión de pacientes y citas',        v_id_role_reception);
    get_create_role('Odontologo',    'Atención clínica y expedientes',      v_id_role_doctor);
    get_create_role('Farmacia',      'Control de inventario y despacho',    v_id_role_pharmacy);

    -- ============================================================
    -- 2. PERMISOS
    -- ============================================================
    get_create_permission('Gestionar Usuarios',     'SECURITY',  v_id_perm_manage_users);
    get_create_permission('Gestionar Configuracion','CLINIC',    v_id_perm_manage_cfg);
    get_create_permission('Gestionar Citas',        'APPOINTMENT', v_id_perm_manage_appt);
    get_create_permission('Gestionar Clinica',      'CLINICAL',  v_id_perm_manage_clin);
    get_create_permission('Gestionar Inventario',   'INVENTORY', v_id_perm_manage_inv);
    get_create_permission('Gestionar Facturacion',  'BILLING',   v_id_perm_manage_bill);

    -- ============================================================
    -- 3. ASIGNACIÓN ROL-PERMISO
    -- ============================================================
    -- Administrador: todos
    assign_permission(v_id_role_admin, v_id_perm_manage_users);
    assign_permission(v_id_role_admin, v_id_perm_manage_cfg);
    assign_permission(v_id_role_admin, v_id_perm_manage_appt);
    assign_permission(v_id_role_admin, v_id_perm_manage_clin);
    assign_permission(v_id_role_admin, v_id_perm_manage_inv);
    assign_permission(v_id_role_admin, v_id_perm_manage_bill);

    -- Recepción: citas + facturación
    assign_permission(v_id_role_reception, v_id_perm_manage_appt);
    assign_permission(v_id_role_reception, v_id_perm_manage_bill);

    -- Odontólogo: clínica
    assign_permission(v_id_role_doctor, v_id_perm_manage_clin);

    -- Farmacia: inventario
    assign_permission(v_id_role_pharmacy, v_id_perm_manage_inv);

    -- ============================================================
    -- 4. USUARIOS
    -- ============================================================
    get_create_user('admin',     'hashed_admin_pass',     v_id_role_admin,     v_id_user_admin);
    get_create_user('reception', 'hashed_reception_pass', v_id_role_reception, v_id_user_reception);
    get_create_user('doctor',    'hashed_doctor_pass',    v_id_role_doctor,    v_id_user_doctor);

    DBMS_OUTPUT.PUT_LINE('-> Roles, permisos y usuarios preparados.');

    -- ============================================================
    -- 5. ESPECIALIDADES
    -- ============================================================
    get_create_specialty('Ortodoncia',  'Alineación de piezas dentales',          v_id_specialty_ortho);
    get_create_specialty('Endodoncia',  'Tratamiento de conductos radiculares',   v_id_specialty_endo);
    get_create_specialty('Periodoncia', 'Tratamiento de encías',                  v_id_specialty_perio);
    get_create_specialty('Cirugia Oral','Extracciones y procedimientos quirúrgicos', v_id_specialty_surgery);

    -- ============================================================
    -- 6. MÉDICOS
    -- ============================================================
    get_create_doctor('MP-1001', 'Maria', 'Lopez Vargas', '+59170011111',
                      'maria.lopez@clinic.com', v_id_specialty_ortho, v_id_doctor_1);

    get_create_doctor('MP-1002', 'Carlos', 'Perez Ruiz', '+59170022222',
                      'carlos.perez@clinic.com', v_id_specialty_endo, v_id_doctor_2);

    DBMS_OUTPUT.PUT_LINE('-> Especialidades y médicos preparados.');

    -- ============================================================
    -- 7. PACIENTES
    -- ============================================================
    get_create_patient('12345678', 'Juan', 'Perez', 'Gomez',
                       TO_DATE('1990-05-20','YYYY-MM-DD'), 'MALE', '+59171111111',
                       'Av. Los Olivos #45', v_id_patient_1);

    get_create_patient('87654321', 'Ana', 'Lopez', 'Mamani',
                       TO_DATE('1985-11-02','YYYY-MM-DD'), 'FEMALE', '+59172222222',
                       'Calle Luna #123', v_id_patient_2);

    get_create_patient('11223344', 'Luis', 'Quispe', NULL,
                       TO_DATE('2000-03-15','YYYY-MM-DD'), 'MALE', '+59173333333',
                       'Av. Sol #789', v_id_patient_3);

    DBMS_OUTPUT.PUT_LINE('-> Pacientes preparados.');

    -- ============================================================
    -- 8. TRATAMIENTOS
    -- ============================================================
    get_create_treatment('TRT-001', 'Limpieza Dental', 'Profilaxis y pulido',    150.00, v_id_treatment_clean);
    get_create_treatment('TRT-002', 'Empaste',         'Resina compuesta',        250.00, v_id_treatment_fill);
    get_create_treatment('TRT-003', 'Endodoncia',      'Tratamiento de conducto', 800.00, v_id_treatment_root);
    get_create_treatment('TRT-004', 'Extraccion',      'Extraccion simple',       300.00, v_id_treatment_extract);

    DBMS_OUTPUT.PUT_LINE('-> Tratamientos preparados.');

    -- ============================================================
    -- 9. INVENTARIO DE FARMACIA
    -- ============================================================
    get_create_product('MED-001', 'Ibuprofeno 400mg x 20 tab', 100, 10,
                       TO_DATE('2027-06-30','YYYY-MM-DD'), 25.75, v_id_product_ibu);

    get_create_product('MED-002', 'Amoxicilina 500mg x 15 cap', 80, 10,
                       TO_DATE('2027-03-31','YYYY-MM-DD'), 40.50, v_id_product_amox);

    get_create_product('INS-001', 'Gasa esteril 10x10 (paquete)', 200, 20,
                       TO_DATE('2028-12-31','YYYY-MM-DD'), 5.00, v_id_product_gauze);

    DBMS_OUTPUT.PUT_LINE('-> Productos de farmacia preparados.');

    -- ============================================================
    -- 10. CITAS
    -- ============================================================
    -- Cita 1: atendida
    get_create_appointment(v_id_doctor_1, v_id_patient_1,
                           TO_DATE('2026-11-15','YYYY-MM-DD'), '09:30',
                           'Revision general', 'ATTENDED', v_id_appt_1);

    -- Cita 2: confirmada
    get_create_appointment(v_id_doctor_2, v_id_patient_2,
                           TO_DATE('2026-12-10','YYYY-MM-DD'), '10:00',
                           'Dolor molar', 'CONFIRMED', v_id_appt_2);

    -- Cita 3: pendiente
    get_create_appointment(v_id_doctor_1, v_id_patient_3,
                           TO_DATE('2026-12-12','YYYY-MM-DD'), '11:15',
                           'Limpieza', 'PENDING', v_id_appt_3);

    -- Cita 4: cancelada
    get_create_appointment(v_id_doctor_2, v_id_patient_1,
                           TO_DATE('2026-12-15','YYYY-MM-DD'), '15:00',
                           'Control', 'CANCELLED', v_id_appt_4);

    DBMS_OUTPUT.PUT_LINE('-> Citas preparadas.');

    -- ============================================================
    -- 11. ODONTOGRAMAS
    -- ============================================================
    -- Odontograma paciente 1 (si ya existe, no se duplica)
    BEGIN
        SELECT id INTO v_id_odontogram_1 FROM ODONTOGRAM
        WHERE patient_id = v_id_patient_1 AND deleted_at IS NULL;
    EXCEPTION
        WHEN NO_DATA_FOUND THEN
            v_id_odontogram_1 := gen_uuid();
            INSERT INTO ODONTOGRAM (id, patient_id)
            VALUES (v_id_odontogram_1, v_id_patient_1);
    END;

    -- Odontograma paciente 2
    BEGIN
        SELECT id INTO v_id_odontogram_2 FROM ODONTOGRAM
        WHERE patient_id = v_id_patient_2 AND deleted_at IS NULL;
    EXCEPTION
        WHEN NO_DATA_FOUND THEN
            v_id_odontogram_2 := gen_uuid();
            INSERT INTO ODONTOGRAM (id, patient_id)
            VALUES (v_id_odontogram_2, v_id_patient_2);
    END;

    -- Detalles del odontograma 1 (paciente 1)
    BEGIN
        INSERT INTO ODONTOGRAM_DETAIL (id, numero_diente, superficie, diagnostico, tratamiento, odontogram_id)
        VALUES (gen_uuid(), 16, 'OCCLUSAL', 'Caries', 'Empaste', v_id_odontogram_1);
    EXCEPTION WHEN DUP_VAL_ON_INDEX THEN NULL;
    END;

    BEGIN
        INSERT INTO ODONTOGRAM_DETAIL (id, numero_diente, superficie, diagnostico, tratamiento, odontogram_id)
        VALUES (gen_uuid(), 26, 'VESTIBULAR', 'Sarro', 'Limpieza', v_id_odontogram_1);
    EXCEPTION WHEN DUP_VAL_ON_INDEX THEN NULL;
    END;

    -- Detalles del odontograma 2 (paciente 2)
    BEGIN
        INSERT INTO ODONTOGRAM_DETAIL (id, numero_diente, superficie, diagnostico, tratamiento, odontogram_id)
        VALUES (gen_uuid(), 36, 'MESIAL', 'Caries profunda', 'Endodoncia', v_id_odontogram_2);
    EXCEPTION WHEN DUP_VAL_ON_INDEX THEN NULL;
    END;

    DBMS_OUTPUT.PUT_LINE('-> Odontogramas preparados.');

    -- ============================================================
    -- 12. RECETAS
    -- ============================================================
    -- Receta para cita 1
    BEGIN
        SELECT id INTO v_id_prescription_1 FROM PRESCRIPTION
        WHERE appointment_id = v_id_appt_1 AND deleted_at IS NULL;
    EXCEPTION
        WHEN NO_DATA_FOUND THEN
            v_id_prescription_1 := gen_uuid();
            INSERT INTO PRESCRIPTION (id, fecha_emision, indicaciones, appointment_id)
            VALUES (v_id_prescription_1, CURRENT_TIMESTAMP,
                    'Tomar con alimentos', v_id_appt_1);
    END;

    -- Detalle de la receta
    BEGIN
        INSERT INTO PRESCRIPTION_DETAIL (id, dosis, frecuencia, duracion, prescription_id, product_id)
        VALUES (gen_uuid(), '1 tableta', 'Cada 8 horas', '5 dias',
                v_id_prescription_1, v_id_product_ibu);
    EXCEPTION WHEN DUP_VAL_ON_INDEX THEN NULL;
    END;

    DBMS_OUTPUT.PUT_LINE('-> Recetas preparadas.');

    -- ============================================================
    -- 13. CERTIFICADOS
    -- ============================================================
    BEGIN
        SELECT id INTO v_id_certificate_1 FROM CERTIFICATE
        WHERE appointment_id = v_id_appt_1 AND deleted_at IS NULL;
    EXCEPTION
        WHEN NO_DATA_FOUND THEN
            v_id_certificate_1 := gen_uuid();
            INSERT INTO CERTIFICATE (id, tipo, dias_reposo, descripcion, fecha_emision, appointment_id)
            VALUES (v_id_certificate_1, 'MEDICAL_REST', 2,
                    'Reposo por extraccion', CURRENT_TIMESTAMP, v_id_appt_1);
    END;

    DBMS_OUTPUT.PUT_LINE('-> Certificados preparados.');

    -- ============================================================
    -- 14. FACTURAS
    -- ============================================================
    -- Factura 1: limpieza dental para paciente 1
    BEGIN
        SELECT id INTO v_id_invoice_1 FROM INVOICE
        WHERE numero_factura = 'INV-2026-0001' AND deleted_at IS NULL;
    EXCEPTION
        WHEN NO_DATA_FOUND THEN
            v_id_invoice_1 := gen_uuid();
            INSERT INTO INVOICE (id, numero_factura, fecha, subtotal, impuesto, total, estado, patient_id, appointment_id)
            VALUES (v_id_invoice_1, 'INV-2026-0001', CURRENT_TIMESTAMP,
                    150.00, 19.50, 169.50, 'ISSUED', v_id_patient_1, v_id_appt_1);

            -- Item: tratamiento limpieza
            INSERT INTO INVOICE_ITEM (id, cantidad, precio_unitario, subtotal, invoice_id, treatment_id, product_id)
            VALUES (gen_uuid(), 1, 150.00, 150.00, v_id_invoice_1, v_id_treatment_clean, NULL);

            -- Transacción financiera INCOME
            INSERT INTO FINANCIAL_TRANSACTION (id, tipo, monto, descripcion, fecha, invoice_id)
            VALUES (gen_uuid(), 'INCOME', 169.50, 'Factura INV-2026-0001', CURRENT_TIMESTAMP, v_id_invoice_1);
    END;

    -- Factura 2: endodoncia + ibuprofeno para paciente 2
    BEGIN
        SELECT id INTO v_id_invoice_2 FROM INVOICE
        WHERE numero_factura = 'INV-2026-0002' AND deleted_at IS NULL;
    EXCEPTION
        WHEN NO_DATA_FOUND THEN
            v_id_invoice_2 := gen_uuid();
            INSERT INTO INVOICE (id, numero_factura, fecha, subtotal, impuesto, total, estado, patient_id, appointment_id)
            VALUES (v_id_invoice_2, 'INV-2026-0002', CURRENT_TIMESTAMP,
                    825.75, 0, 825.75, 'ISSUED', v_id_patient_2, v_id_appt_2);

            -- Item 1: tratamiento endodoncia
            INSERT INTO INVOICE_ITEM (id, cantidad, precio_unitario, subtotal, invoice_id, treatment_id, product_id)
            VALUES (gen_uuid(), 1, 800.00, 800.00, v_id_invoice_2, v_id_treatment_root, NULL);

            -- Item 2: ibuprofeno
            INSERT INTO INVOICE_ITEM (id, cantidad, precio_unitario, subtotal, invoice_id, treatment_id, product_id)
            VALUES (gen_uuid(), 1, 25.75, 25.75, v_id_invoice_2, NULL, v_id_product_ibu);

            -- Descontar stock
            UPDATE PHARMACY_PRODUCT SET stock = stock - 1
            WHERE id = v_id_product_ibu AND stock >= 1;

            -- Transacción financiera INCOME
            INSERT INTO FINANCIAL_TRANSACTION (id, tipo, monto, descripcion, fecha, invoice_id)
            VALUES (gen_uuid(), 'INCOME', 825.75, 'Factura INV-2026-0002', CURRENT_TIMESTAMP, v_id_invoice_2);
    END;

    -- Factura 3: cancelada (ejemplo de anulación)
    BEGIN
        SELECT id INTO v_id_invoice_3 FROM INVOICE
        WHERE numero_factura = 'INV-2026-0003' AND deleted_at IS NULL;
    EXCEPTION
        WHEN NO_DATA_FOUND THEN
            v_id_invoice_3 := gen_uuid();
            INSERT INTO INVOICE (id, numero_factura, fecha, subtotal, impuesto, total, estado, patient_id, appointment_id)
            VALUES (v_id_invoice_3, 'INV-2026-0003', CURRENT_TIMESTAMP,
                    300.00, 0, 300.00, 'CANCELLED', v_id_patient_3, v_id_appt_3);

            -- Item: extracción
            INSERT INTO INVOICE_ITEM (id, cantidad, precio_unitario, subtotal, invoice_id, treatment_id, product_id)
            VALUES (gen_uuid(), 1, 300.00, 300.00, v_id_invoice_3, v_id_treatment_extract, NULL);

            -- Egreso por anulación
            INSERT INTO FINANCIAL_TRANSACTION (id, tipo, monto, descripcion, fecha, invoice_id)
            VALUES (gen_uuid(), 'EXPENSE', 300.00, 'Anulacion de factura INV-2026-0003', CURRENT_TIMESTAMP, v_id_invoice_3);
    END;

    DBMS_OUTPUT.PUT_LINE('-> Facturas y transacciones preparadas.');

    COMMIT;
    DBMS_OUTPUT.PUT_LINE('--- CARGA DE DATOS COMPLETADA EXITOSAMENTE ---');

EXCEPTION
    WHEN OTHERS THEN
        ROLLBACK;
        DBMS_OUTPUT.PUT_LINE('ERROR FATAL EN LA CARGA: ' || SQLERRM);
        DBMS_OUTPUT.PUT_LINE('BACKTRACE: ' || DBMS_UTILITY.FORMAT_ERROR_BACKTRACE);
END;
/