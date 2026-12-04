CREATE OR REPLACE PACKAGE PKG_APPOINTMENT AS
    -- Constantes de estado
    c_estado_pendiente  CONSTANT VARCHAR2(20) := 'PENDING';
    c_estado_confirmada CONSTANT VARCHAR2(20) := 'CONFIRMED';
    c_estado_atendida   CONSTANT VARCHAR2(20) := 'ATTENDED';
    c_estado_cancelada  CONSTANT VARCHAR2(20) := 'CANCELLED';

    -- Excepciones públicas
    e_conflicto_horario  EXCEPTION;
    e_cita_no_encontrada EXCEPTION;
    e_estado_invalido    EXCEPTION;

    -- Procedimientos públicos
    PROCEDURE pr_crear_cita(
        p_fecha       IN DATE,
        p_hora        IN VARCHAR2,
        p_motivo      IN VARCHAR2,
        p_doctor_id   IN VARCHAR2,
        p_patient_id  IN VARCHAR2,
        p_cita_id     OUT VARCHAR2
    );

    PROCEDURE pr_cambiar_estado(
        p_cita_id     IN VARCHAR2,
        p_nuevo_estado IN VARCHAR2
    );

    PROCEDURE pr_reagendar_cita(
        p_cita_id     IN VARCHAR2,
        p_nueva_fecha IN DATE,
        p_nueva_hora  IN VARCHAR2
    );

    -- Funciones públicas
    FUNCTION fn_consultar_agenda(
        p_doctor_id IN VARCHAR2,
        p_fecha     IN DATE
    ) RETURN SYS_REFCURSOR;

    -- NUEVA FUNCIÓN: conteo de citas por estado
    FUNCTION fn_contar_citas_por_estado(
        p_doctor_id    IN VARCHAR2,
        p_fecha_desde  IN DATE,
        p_fecha_hasta  IN DATE
    ) RETURN SYS_REFCURSOR;

END PKG_APPOINTMENT;
/