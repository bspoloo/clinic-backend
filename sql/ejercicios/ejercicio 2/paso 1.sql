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
        -- RN02: conflicto de odontólogo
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

        -- RN01: conflicto de paciente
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

    -- Implementación pública
    PROCEDURE pr_crear_cita(
        p_fecha       IN DATE,
        p_hora        IN VARCHAR2,
        p_motivo      IN VARCHAR2,
        p_doctor_id   IN VARCHAR2,
        p_patient_id  IN VARCHAR2,
        p_cita_id     OUT VARCHAR2
    ) IS
    BEGIN
        -- ============================================================
        -- VALIDACIÓN ADICIONAL: fecha no puede ser anterior a SYSDATE
        -- ============================================================
        IF TRUNC(p_fecha) < TRUNC(SYSDATE) THEN
            RAISE_APPLICATION_ERROR(-20003,
                'No se pueden agendar citas en fechas pasadas');
        END IF;

        -- Validación de solapamiento (RN01/RN02)
        pr_validar_solapamiento(p_doctor_id, p_patient_id, p_fecha, p_hora);

        p_cita_id := fn_uuid();
        INSERT INTO APPOINTMENT (id, fecha, hora, motivo_consulta,
                                 estado, doctor_id, patient_id)
        VALUES (p_cita_id, p_fecha, p_hora, p_motivo,
                c_estado_pendiente, p_doctor_id, p_patient_id);
    EXCEPTION
        WHEN e_conflicto_horario THEN
            RAISE_APPLICATION_ERROR(-20001,
                'Conflicto de horario: el odontólogo o el paciente ya tienen una cita en ese bloque.');
        WHEN OTHERS THEN
            -- Si ya es un error de aplicación (-20xxx), relanzarlo tal cual
            IF SQLCODE BETWEEN -20999 AND -20000 THEN
                RAISE;
            ELSE
                RAISE_APPLICATION_ERROR(-20099, 'Error al crear cita: ' || SQLERRM);
            END IF;
    END pr_crear_cita;

    PROCEDURE pr_cambiar_estado(
        p_cita_id      IN VARCHAR2,
        p_nuevo_estado IN VARCHAR2
    ) IS
        v_estado_actual VARCHAR2(20);
    BEGIN
        SELECT estado INTO v_estado_actual
        FROM APPOINTMENT
        WHERE id = p_cita_id AND deleted_at IS NULL;

        IF v_estado_actual IS NULL THEN
            RAISE e_cita_no_encontrada;
        END IF;

        UPDATE APPOINTMENT
        SET estado = p_nuevo_estado, updated_at = CURRENT_TIMESTAMP
        WHERE id = p_cita_id;
    EXCEPTION
        WHEN NO_DATA_FOUND THEN
            RAISE_APPLICATION_ERROR(-20002, 'Cita no encontrada: ' || p_cita_id);
        WHEN OTHERS THEN
            RAISE_APPLICATION_ERROR(-20099, 'Error al cambiar estado: ' || SQLERRM);
    END pr_cambiar_estado;

    PROCEDURE pr_reagendar_cita(
        p_cita_id     IN VARCHAR2,
        p_nueva_fecha IN DATE,
        p_nueva_hora  IN VARCHAR2
    ) IS
        v_doctor_id  VARCHAR2(36);
        v_patient_id VARCHAR2(36);
    BEGIN
        -- VALIDACIÓN ADICIONAL también al reagendar
        IF TRUNC(p_nueva_fecha) < TRUNC(SYSDATE) THEN
            RAISE_APPLICATION_ERROR(-20003,
                'No se pueden reagendar citas a fechas pasadas');
        END IF;

        SELECT doctor_id, patient_id INTO v_doctor_id, v_patient_id
        FROM APPOINTMENT
        WHERE id = p_cita_id AND deleted_at IS NULL;

        pr_validar_solapamiento(v_doctor_id, v_patient_id, p_nueva_fecha, p_nueva_hora, p_cita_id);

        UPDATE APPOINTMENT
        SET fecha = p_nueva_fecha, hora = p_nueva_hora,
            updated_at = CURRENT_TIMESTAMP
        WHERE id = p_cita_id;
    EXCEPTION
        WHEN NO_DATA_FOUND THEN
            RAISE_APPLICATION_ERROR(-20002, 'Cita no encontrada: ' || p_cita_id);
        WHEN e_conflicto_horario THEN
            RAISE_APPLICATION_ERROR(-20001, 'Conflicto de horario en la nueva fecha.');
        WHEN OTHERS THEN
            IF SQLCODE BETWEEN -20999 AND -20000 THEN
                RAISE;
            ELSE
                RAISE_APPLICATION_ERROR(-20099, 'Error al reagendar cita: ' || SQLERRM);
            END IF;
    END pr_reagendar_cita;

    FUNCTION fn_consultar_agenda(
        p_doctor_id IN VARCHAR2,
        p_fecha     IN DATE
    ) RETURN SYS_REFCURSOR IS
        v_cursor SYS_REFCURSOR;
    BEGIN
        OPEN v_cursor FOR
            SELECT a.id, a.hora, a.estado, a.motivo_consulta,
                   p.nombre || ' ' || p.apellido_paterno AS paciente
            FROM APPOINTMENT a
            JOIN PATIENT p ON p.id = a.patient_id
            WHERE a.doctor_id = p_doctor_id
              AND a.fecha = p_fecha
              AND a.deleted_at IS NULL
            ORDER BY a.hora;
        RETURN v_cursor;
    END fn_consultar_agenda;

    FUNCTION fn_contar_citas_por_estado(
        p_doctor_id    IN VARCHAR2,
        p_fecha_desde  IN DATE,
        p_fecha_hasta  IN DATE
    ) RETURN SYS_REFCURSOR IS
        v_cursor SYS_REFCURSOR;
    BEGIN
        OPEN v_cursor FOR
            SELECT estado,
                   COUNT(*) AS total_citas
            FROM APPOINTMENT
            WHERE doctor_id = p_doctor_id
              AND fecha BETWEEN p_fecha_desde AND p_fecha_hasta
              AND deleted_at IS NULL
            GROUP BY estado
            ORDER BY estado;
        RETURN v_cursor;
    END fn_contar_citas_por_estado;

END PKG_APPOINTMENT;
/