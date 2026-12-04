BEGIN
    PKG_APPOINTMENT.pr_atender_cita_completa(...);
    COMMIT;  -- Solo se confirma si TODO salió bien
EXCEPTION
    WHEN OTHERS THEN
        ROLLBACK;  -- Si algo falló, TODO se revierte
        RAISE;
END;