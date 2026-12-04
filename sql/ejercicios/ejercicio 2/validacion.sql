IF TRUNC(p_fecha) < TRUNC(SYSDATE) THEN
    RAISE_APPLICATION_ERROR(-20003,
        'No se pueden agendar citas en fechas pasadas');
END IF;