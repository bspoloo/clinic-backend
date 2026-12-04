CREATE OR REPLACE PACKAGE BODY PKG_APPOINTMENT AS

    -- Función privada: genera UUID
    FUNCTION fn_uuid RETURN VARCHAR2 IS
        v_raw RAW(16) := SYS_GUID();
        v_hex VARCHAR2(32);
    BEGIN
        v_hex := RAWTOHEX(v_raw);
        RETURN LOWER(
            SUBSTR(v_hex,1,8)||'-'||SUBSTR(v_hex,9,4)||'-'||
            SUBSTR(v_hex,13,4)||'-'||SUBSTR(v_hex,17,4)||'-'||
            SUBSTR(v_hex,21,12)
        );
    END fn_uuid;

    -- Procedimiento privado: valida solapamiento
    PROCEDURE pr_validar_solapamiento(
        p_doctor_id  IN VARCHAR2,
        p_patient_id IN VARCHAR2,
        p_fecha      IN DATE,
        p_hora       IN VARCHAR2,
        p_excluir_id IN VARCHAR2 DEFAULT NULL
    ) IS
        v_count NUMBER;
    BEGIN
        SELECT COUNT(*) INTO v_count
        FROM APPOINTMENT
        WHERE doctor_id = p_doctor_id
          AND fecha = p_fecha
          AND hora = p_hora
          AND estado != c_estado_cancelada
          AND (id != p_excluir_id OR p_excluir_id IS NULL)
          AND deleted_at IS NULL;
        IF v_count > 0 THEN
            RAISE e_conflicto_horario;
        END IF;

        SELECT COUNT(*) INTO v_count
        FROM APPOINTMENT
        WHERE patient_id = p_patient_id
          AND fecha = p_fecha
          AND hora = p_hora
          AND estado != c_estado_cancelada
          AND (id != p_excluir_id OR p_excluir_id IS NULL)
          AND deleted_at IS NULL;
        IF v_count > 0 THEN
            RAISE e_conflicto_horario;
        END IF;
    END pr_validar_solapamiento;

    -- ... pr_crear_cita, pr_cambiar_estado, pr_reagendar_cita,
    --     fn_consultar_agenda, fn_contar_citas_por_estado ...
    -- (mantén las versiones de los ejercicios 1 y 2)

    -- ============================================================
    -- NUEVO PROCEDIMIENTO: ATENCIÓN COMPLETA (ATÓMICA)
    -- ============================================================
    PROCEDURE pr_atender_cita_completa(
        p_cita_id        IN VARCHAR2,
        p_diente         IN NUMBER,
        p_superficie     IN VARCHAR2,
        p_diagnostico    IN VARCHAR2,
        p_tratamiento    IN VARCHAR2,
        p_treatment_id   IN VARCHAR2,
        p_precio         IN NUMBER,
        p_impuesto       IN NUMBER,
        p_invoice_number IN VARCHAR2
    ) IS
        v_patient_id     VARCHAR2(36);
        v_estado_actual  VARCHAR2(20);
        v_odontogram_id  VARCHAR2(36);
        v_detail_id      VARCHAR2(36);
        v_invoice_id     VARCHAR2(36);
        v_item_id        VARCHAR2(36);
        v_trans_id       VARCHAR2(36);
        v_subtotal       NUMBER(12,2);
        v_total          NUMBER(12,2);
        v_treatment_ok   NUMBER;
    BEGIN
        -- ========================================================
        -- 1. VALIDACIONES PREVIAS (antes de modificar nada)
        -- ========================================================
        SELECT patient_id, estado
        INTO v_patient_id, v_estado_actual
        FROM APPOINTMENT
        WHERE id = p_cita_id AND deleted_at IS NULL;

        IF v_estado_actual = c_estado_cancelada THEN
            RAISE_APPLICATION_ERROR(-20004,
                'No se puede atender una cita cancelada.');
        END IF;

        IF v_estado_actual = c_estado_atendida THEN
            RAISE_APPLICATION_ERROR(-20005,
                'La cita ya fue atendida previamente.');
        END IF;

        SELECT COUNT(*) INTO v_treatment_ok
        FROM TREATMENT
        WHERE id = p_treatment_id AND deleted_at IS NULL;

        IF v_treatment_ok = 0 THEN
            RAISE_APPLICATION_ERROR(-20006,
                'El tratamiento especificado no existe.');
        END IF;

        -- ========================================================
        -- 2. CAMBIAR ESTADO DE LA CITA A ATTENDED
        -- ========================================================
        UPDATE APPOINTMENT
        SET estado = c_estado_atendida,
            updated_at = CURRENT_TIMESTAMP
        WHERE id = p_cita_id;

        -- ========================================================
        -- 3. INSERTAR DETALLE EN ODONTOGRAM_DETAIL
        -- ========================================================
        -- Buscar (o crear) el odontograma del paciente
        BEGIN
            SELECT id INTO v_odontogram_id
            FROM ODONTOGRAM
            WHERE patient_id = v_patient_id AND deleted_at IS NULL;
        EXCEPTION
            WHEN NO_DATA_FOUND THEN
                v_odontogram_id := fn_uuid();
                INSERT INTO ODONTOGRAM (id, patient_id)
                VALUES (v_odontogram_id, v_patient_id);
        END;

        v_detail_id := fn_uuid();
        INSERT INTO ODONTOGRAM_DETAIL
            (id, numero_diente, superficie, diagnostico, tratamiento, odontogram_id)
        VALUES
            (v_detail_id, p_diente, p_superficie, p_diagnostico, p_tratamiento, v_odontogram_id);

        -- ========================================================
        -- 4. GENERAR FACTURA + ITEM + TRANSACCIÓN FINANCIERA
        -- ========================================================
        v_subtotal := p_precio;
        v_total    := p_precio + p_impuesto;

        v_invoice_id := fn_uuid();
        INSERT INTO INVOICE
            (id, numero_factura, fecha, subtotal, impuesto, total,
             estado, patient_id, appointment_id)
        VALUES
            (v_invoice_id, p_invoice_number, CURRENT_TIMESTAMP,
             v_subtotal, p_impuesto, v_total,
             'ISSUED', v_patient_id, p_cita_id);

        v_item_id := fn_uuid();
        INSERT INTO INVOICE_ITEM
            (id, cantidad, precio_unitario, subtotal,
             invoice_id, treatment_id, product_id)
        VALUES
            (v_item_id, 1, p_precio, v_subtotal,
             v_invoice_id, p_treatment_id, NULL);

        v_trans_id := fn_uuid();
        INSERT INTO FINANCIAL_TRANSACTION
            (id, tipo, monto, descripcion, fecha, invoice_id)
        VALUES
            (v_trans_id, 'INCOME', v_total,
             'Factura ' || p_invoice_number, CURRENT_TIMESTAMP, v_invoice_id);

        -- ========================================================
        -- 5. ÉXITO
        -- ========================================================
        DBMS_OUTPUT.PUT_LINE('Cita atendida: ' || p_cita_id);
        DBMS_OUTPUT.PUT_LINE('Odontograma detalle: ' || v_detail_id);
        DBMS_OUTPUT.PUT_LINE('Factura: ' || v_invoice_id || ' (' || p_invoice_number || ')');

    EXCEPTION
        WHEN NO_DATA_FOUND THEN
            RAISE_APPLICATION_ERROR(-20007,
                'Cita no encontrada: ' || p_cita_id);
        WHEN OTHERS THEN
            IF SQLCODE BETWEEN -20999 AND -20000 THEN
                RAISE;
            ELSE
                RAISE_APPLICATION_ERROR(-20099,
                    'Error en atención completa: ' || SQLERRM);
            END IF;
    END pr_atender_cita_completa;

END PKG_APPOINTMENT;
/