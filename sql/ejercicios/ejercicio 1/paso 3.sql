SET SERVEROUTPUT ON;

DECLARE
    v_cursor    SYS_REFCURSOR;
    v_estado    VARCHAR2(20);
    v_total     NUMBER;
    v_doctor_id VARCHAR2(36);
BEGIN
    -- Obtener un doctor real
    SELECT id INTO v_doctor_id
    FROM DOCTOR
    WHERE licencia_matricula = 'MP-1001';

    -- Invocar la nueva función
    v_cursor := PKG_APPOINTMENT.fn_contar_citas_por_estado(
        p_doctor_id   => v_doctor_id,
        p_fecha_desde => TO_DATE('2026-01-01','YYYY-MM-DD'),
        p_fecha_hasta => TO_DATE('2026-12-31','YYYY-MM-DD')
    );

    -- Recorrer el cursor y mostrar resultados
    DBMS_OUTPUT.PUT_LINE('--- Conteo de citas por estado ---');
    LOOP
        FETCH v_cursor INTO v_estado, v_total;
        EXIT WHEN v_cursor%NOTFOUND;
        DBMS_OUTPUT.PUT_LINE('Estado: ' || RPAD(v_estado, 12) || ' Total: ' || v_total);
    END LOOP;
    CLOSE v_cursor;
END;
/