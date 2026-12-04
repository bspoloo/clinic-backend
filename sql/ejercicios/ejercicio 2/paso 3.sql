SELECT object_name, object_type, status
FROM user_objects
WHERE object_name = 'PKG_APPOINTMENT';

SHOW ERRORS PACKAGE BODY PKG_APPOINTMENT;