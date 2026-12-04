-- Ver estado de compilación
SELECT object_name, object_type, status
FROM user_objects
WHERE object_name = 'PKG_APPOINTMENT';

-- Ver errores (si los hay)
SHOW ERRORS PACKAGE PKG_APPOINTMENT;
SHOW ERRORS PACKAGE BODY PKG_APPOINTMENT;