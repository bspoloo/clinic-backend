CREATE OR REPLACE PACKAGE PKG_APPOINTMENT AS
    -- ... constantes, excepciones y procedimientos existentes ...

    -- NUEVO PROCEDIMIENTO: atención completa (atómica)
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
    );

    -- ... funciones existentes ...
END PKG_APPOINTMENT;
/