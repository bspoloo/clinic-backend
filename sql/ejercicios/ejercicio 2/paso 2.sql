SET SERVEROUTPUT ON;

DECLARE
    v_cita_id    VARCHAR2(36);
    v_doctor_id  VARCHAR2(36);
    v_patient_id VARCHAR2(36);
BEGIN
    -- Obtener IDs reales
    SELECT id INTO v_doctor_id
    FROM DOCTOR WHERE licencia_matricula = 'MP-1001';

    SELECT id INTO v_patient_id
    FROM PATIENT WHERE ci_documento = '12345678';

    -- ============================================================
    -- PRUEBA 1: Fecha pasada → debe fallar con -20003
    -- ============================================================
    BEGIN
        PKG_APPOINTMENT.pr_crear_cita(
            p_fecha      => SYSDATE - 10,  -- hace 10 días
            p_hora       => '09:30',
            p_motivo     => 'Cita pasada',
            p_doctor_id  => v_doctor_id,
            p_patient_id => v_patient_id,
            p_cita_id    => v_cita_id
        );
        DBMS_OUTPUT.PUT_LINE('ERROR: la cita pasada fue aceptada (no debería)');
    EXCEPTION
        WHEN OTHERS THEN
            DBMS_OUTPUT.PUT_LINE('Prueba 1 OK → ' || SQLERRM);
    END;

    -- ============================================================
    -- PRUEBA 2: Fecha hoy → debe aceptarse
    -- ============================================================
    BEGIN
        PKG_APPOINTMENT.pr_crear_cita(
            p_fecha      => SYSDATE,        -- hoy
            p_hora       => '23:59',
            p_motivo     => 'Cita hoy',
            p_doctor_id  => v_doctor_id,
            p_patient_id => v_patient_id,
            p_cita_id    => v_cita_id
        );
        DBMS_OUTPUT.PUT_LINE('Prueba 2 OK → Cita creada hoy: ' || v_cita_id);
    EXCEPTION
        WHEN OTHERS THEN
            DBMS_OUTPUT.PUT_LINE('Prueba 2 FALLÓ → ' || SQLERRM);
    END;

    -- ============================================================
    -- PRUEBA 3: Fecha futura → debe aceptarse
    -- ============================================================
    BEGIN
        PKG_APPOINTMENT.pr_crear_cita(
            p_fecha      => SYSDATE + 30,   -- en 30 días
            p_hora       => '10:00',
            p_motivo     => 'Cita futura',
            p_doctor_id  => v_doctor_id,
            p_patient_id => v_patient_id,
            p_cita_id    => v_cita_id
        );
        DBMS_OUTPUT.PUT_LINE('Prueba 3 OK → Cita futura creada: ' || v_cita_id);
    EXCEPTION
        WHEN OTHERS THEN
            DBMS_OUTPUT.PUT_LINE('Prueba 3 FALLÓ → ' || SQLERRM);
    END;

    COMMIT;
END;
/