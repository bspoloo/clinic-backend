SET SERVEROUTPUT ON;

DECLARE
    v_cita_id        VARCHAR2(36);
    v_doctor_id      VARCHAR2(36);
    v_patient_id     VARCHAR2(36);
    v_treatment_id   VARCHAR2(36);
BEGIN
    -- Obtener IDs reales
    SELECT id INTO v_doctor_id
    FROM DOCTOR WHERE licencia_matricula = 'MP-1001';

    SELECT id INTO v_patient_id
    FROM PATIENT WHERE ci_documento = '12345678';

    SELECT id INTO v_treatment_id
    FROM TREATMENT WHERE codigo = 'TRT-001';

    -- Crear cita previa (PENDING)
    PKG_APPOINTMENT.pr_crear_cita(
        p_fecha      => SYSDATE + 1,
        p_hora       => '10:00',
        p_motivo     => 'Revisión',
        p_doctor_id  => v_doctor_id,
        p_patient_id => v_patient_id,
        p_cita_id    => v_cita_id
    );
    DBMS_OUTPUT.PUT_LINE('Cita creada: ' || v_cita_id);

    -- ============================================================
    -- PRUEBA 1: Atención completa exitosa
    -- ============================================================
    BEGIN
        PKG_APPOINTMENT.pr_atender_cita_completa(
            p_cita_id        => v_cita_id,
            p_diente         => 16,
            p_superficie     => 'OCCLUSAL',
            p_diagnostico    => 'Caries',
            p_tratamiento    => 'Empaste',
            p_treatment_id   => v_treatment_id,
            p_precio         => 150.00,
            p_impuesto       => 19.50,
            p_invoice_number => 'INV-TEST-0001'
        );
        COMMIT;
        DBMS_OUTPUT.PUT_LINE('Prueba 1 OK → atención completa confirmada.');
    EXCEPTION
        WHEN OTHERS THEN
            ROLLBACK;
            DBMS_OUTPUT.PUT_LINE('Prueba 1 FALLÓ → ' || SQLERRM);
    END;

    -- ============================================================
    -- PRUEBA 2: Intentar atender la misma cita otra vez
    -- ============================================================
    BEGIN
        PKG_APPOINTMENT.pr_atender_cita_completa(
            p_cita_id        => v_cita_id,
            p_diente         => 17,
            p_superficie     => 'MESIAL',
            p_diagnostico    => 'Otra caries',
            p_tratamiento    => 'Empaste',
            p_treatment_id   => v_treatment_id,
            p_precio         => 150.00,
            p_impuesto       => 19.50,
            p_invoice_number => 'INV-TEST-0002'
        );
        COMMIT;
        DBMS_OUTPUT.PUT_LINE('Prueba 2 FALLÓ → la cita ya atendida fue aceptada.');
    EXCEPTION
        WHEN OTHERS THEN
            ROLLBACK;
            DBMS_OUTPUT.PUT_LINE('Prueba 2 OK → ' || SQLERRM);
    END;

    -- ============================================================
    -- PRUEBA 3: Atomicidad — factura duplicada debe revertir todo
    -- ============================================================
    DECLARE
        v_cita2 VARCHAR2(36);
    BEGIN
        PKG_APPOINTMENT.pr_crear_cita(
            p_fecha      => SYSDATE + 2,
            p_hora       => '11:00',
            p_motivo     => 'Otra revisión',
            p_doctor_id  => v_doctor_id,
            p_patient_id => v_patient_id,
            p_cita_id    => v_cita2
        );

        BEGIN
            PKG_APPOINTMENT.pr_atender_cita_completa(
                p_cita_id        => v_cita2,
                p_diente         => 26,
                p_superficie     => 'VESTIBULAR',
                p_diagnostico    => 'Sarro',
                p_tratamiento    => 'Limpieza',
                p_treatment_id   => v_treatment_id,
                p_precio         => 150.00,
                p_impuesto       => 19.50,
                p_invoice_number => 'INV-TEST-0001'  -- ← duplicada
            );
            COMMIT;
            DBMS_OUTPUT.PUT_LINE('Prueba 3 FALLÓ → factura duplicada aceptada.');
        EXCEPTION
            WHEN OTHERS THEN
                ROLLBACK;
                DBMS_OUTPUT.PUT_LINE('Prueba 3 OK → ' || SQLERRM);
                -- Verificar que NADA se insertó
                DECLARE
                    v_estado VARCHAR2(20);
                    v_count  NUMBER;
                BEGIN
                    SELECT estado INTO v_estado FROM APPOINTMENT WHERE id = v_cita2;
                    SELECT COUNT(*) INTO v_count FROM ODONTOGRAM_DETAIL
                    WHERE odontogram_id IN (
                        SELECT id FROM ODONTOGRAM WHERE patient_id = v_patient_id
                    ) AND numero_diente = 26 AND superficie = 'VESTIBULAR';
                    DBMS_OUTPUT.PUT_LINE('  → Estado de la cita: ' || v_estado
                        || ' (debe seguir PENDING)');
                    DBMS_OUTPUT.PUT_LINE('  → Detalles insertados: ' || v_count
                        || ' (debe ser 0)');
                END;
        END;
    END;

    -- Limpieza
    ROLLBACK;
END;
/