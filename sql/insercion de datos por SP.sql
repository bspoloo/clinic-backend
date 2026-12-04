SET SERVEROUTPUT ON;

DECLARE
    TYPE t_mapa_ids IS TABLE OF VARCHAR2(36) INDEX BY PLS_INTEGER;

    -- Mapas para guardar los IDs generados
    v_roles          t_mapa_ids;
    v_permisos       t_mapa_ids;
    v_usuarios       t_mapa_ids;
    v_especialidades t_mapa_ids;
    v_medicos        t_mapa_ids;
    v_pacientes      t_mapa_ids;
    v_tratamientos   t_mapa_ids;
    v_productos      t_mapa_ids;
    v_citas          t_mapa_ids;
    v_odontogramas   t_mapa_ids;
    v_recetas        t_mapa_ids;
    v_facturas       t_mapa_ids;

    v_id_temp VARCHAR2(36);

BEGIN
    DBMS_OUTPUT.PUT_LINE('--- INICIANDO CARGA DE DATOS: CLÍNICA DENTAL ---');

    -- ============================================================
    -- 0. CONFIGURACIÓN DE LA CLÍNICA
    -- ============================================================
    sp_insertar_config_clinica(
        'Clinica Dental Sonrisa S.R.L.',
        '123456789012',
        'https://cdn.clinic.com/logo.png',
        'Av. Principal #123, Sucre',
        '+591 70000000',
        'contact@clinic.com',
        v_id_temp
    );
    DBMS_OUTPUT.PUT_LINE('-> Configuración clínica insertada.');

    -- ============================================================
    -- 1. ROLES
    -- ============================================================
    sp_insertar_rol('Administrador', 'Acceso total al sistema',         v_roles(1));
    sp_insertar_rol('Recepcion',     'Gestión de pacientes y citas',    v_roles(2));
    sp_insertar_rol('Odontologo',    'Atención clínica y expedientes',  v_roles(3));
    sp_insertar_rol('Farmacia',      'Control de inventario',           v_roles(4));
    DBMS_OUTPUT.PUT_LINE('-> 4 Roles insertados.');

    -- ============================================================
    -- 2. PERMISOS
    -- ============================================================
    sp_insertar_permiso('Gestionar Usuarios',     'SECURITY',    v_permisos(1));
    sp_insertar_permiso('Gestionar Configuracion','CLINIC',      v_permisos(2));
    sp_insertar_permiso('Gestionar Citas',        'APPOINTMENT', v_permisos(3));
    sp_insertar_permiso('Gestionar Clinica',      'CLINICAL',    v_permisos(4));
    sp_insertar_permiso('Gestionar Inventario',   'INVENTORY',   v_permisos(5));
    sp_insertar_permiso('Gestionar Facturacion',  'BILLING',     v_permisos(6));
    DBMS_OUTPUT.PUT_LINE('-> 6 Permisos insertados.');

    -- ============================================================
    -- 3. ROL-PERMISO
    -- ============================================================
    -- Administrador: todos
    FOR i IN 1..6 LOOP
        sp_asignar_permiso(v_roles(1), v_permisos(i));
    END LOOP;
    -- Recepción: citas + facturación
    sp_asignar_permiso(v_roles(2), v_permisos(3));
    sp_asignar_permiso(v_roles(2), v_permisos(6));
    -- Odontólogo: clínica
    sp_asignar_permiso(v_roles(3), v_permisos(4));
    -- Farmacia: inventario
    sp_asignar_permiso(v_roles(4), v_permisos(5));
    DBMS_OUTPUT.PUT_LINE('-> Permisos asignados a roles.');

    -- ============================================================
    -- 4. USUARIOS
    -- ============================================================
    sp_insertar_usuario('admin',     'hash_admin_pass',     'ACTIVE', v_roles(1), v_usuarios(1));
    sp_insertar_usuario('reception', 'hash_reception_pass', 'ACTIVE', v_roles(2), v_usuarios(2));
    sp_insertar_usuario('doctor',    'hash_doctor_pass',    'ACTIVE', v_roles(3), v_usuarios(3));
    sp_insertar_usuario('pharmacy',  'hash_pharmacy_pass',  'ACTIVE', v_roles(4), v_usuarios(4));
    DBMS_OUTPUT.PUT_LINE('-> 4 Usuarios insertados.');

    -- ============================================================
    -- 5. ESPECIALIDADES
    -- ============================================================
    sp_insertar_especialidad('Ortodoncia',  'Alineación de piezas dentales',            v_especialidades(1));
    sp_insertar_especialidad('Endodoncia',  'Tratamiento de conductos radiculares',     v_especialidades(2));
    sp_insertar_especialidad('Periodoncia', 'Tratamiento de encías',                    v_especialidades(3));
    sp_insertar_especialidad('Cirugia Oral','Extracciones y procedimientos quirúrgicos',v_especialidades(4));
    DBMS_OUTPUT.PUT_LINE('-> 4 Especialidades insertadas.');

    -- ============================================================
    -- 6. MÉDICOS
    -- ============================================================
    sp_insertar_medico('MP-1001', 'Maria',  'Lopez Vargas', '+59170011111',
                       'maria.lopez@clinic.com',  v_especialidades(1), v_medicos(1));
    sp_insertar_medico('MP-1002', 'Carlos', 'Perez Ruiz',   '+59170022222',
                       'carlos.perez@clinic.com', v_especialidades(2), v_medicos(2));
    sp_insertar_medico('MP-1003', 'Lucia',  'Mamani Quispe','+59170033333',
                       'lucia.mamani@clinic.com', v_especialidades(4), v_medicos(3));
    DBMS_OUTPUT.PUT_LINE('-> 3 Médicos insertados.');

    -- ============================================================
    -- 7. PACIENTES
    -- ============================================================
    sp_insertar_paciente('12345678', 'Juan', 'Perez', 'Gomez',
        TO_DATE('1990-05-20','YYYY-MM-DD'), 'MALE', '+59171111111',
        'Av. Los Olivos #45', 'Hipertension desde 2015', 'Penicilina', v_pacientes(1));

    sp_insertar_paciente('87654321', 'Ana', 'Lopez', 'Mamani',
        TO_DATE('1985-11-02','YYYY-MM-DD'), 'FEMALE', '+59172222222',
        'Calle Luna #123', NULL, 'Aspirina', v_pacientes(2));

    sp_insertar_paciente('11223344', 'Luis', 'Quispe', NULL,
        TO_DATE('2000-03-15','YYYY-MM-DD'), 'MALE', '+59173333333',
        'Av. Sol #789', NULL, NULL, v_pacientes(3));

    sp_insertar_paciente('55667788', 'Carla', 'Rojas', 'Vargas',
        TO_DATE('1995-08-10','YYYY-MM-DD'), 'FEMALE', '+59174444444',
        'Calle Estrella #12', 'Asma leve', NULL, v_pacientes(4));
    DBMS_OUTPUT.PUT_LINE('-> 4 Pacientes insertados.');

    -- ============================================================
    -- 8. TRATAMIENTOS
    -- ============================================================
    sp_insertar_tratamiento('TRT-001', 'Limpieza Dental', 'Profilaxis y pulido',      150.00, v_tratamientos(1));
    sp_insertar_tratamiento('TRT-002', 'Empaste',         'Resina compuesta',         250.00, v_tratamientos(2));
    sp_insertar_tratamiento('TRT-003', 'Endodoncia',      'Tratamiento de conducto',  800.00, v_tratamientos(3));
    sp_insertar_tratamiento('TRT-004', 'Extraccion',      'Extraccion simple',        300.00, v_tratamientos(4));
    sp_insertar_tratamiento('TRT-005', 'Ortodoncia Inicial', 'Brackets metálicos',    1500.00, v_tratamientos(5));
    DBMS_OUTPUT.PUT_LINE('-> 5 Tratamientos insertados.');

    -- ============================================================
    -- 9. PRODUCTOS DE FARMACIA
    -- ============================================================
    sp_insertar_producto('MED-001', 'Ibuprofeno 400mg x 20 tab', 100, 10,
                         TO_DATE('2027-06-30','YYYY-MM-DD'), 25.75, v_productos(1));
    sp_insertar_producto('MED-002', 'Amoxicilina 500mg x 15 cap', 80, 10,
                         TO_DATE('2027-03-31','YYYY-MM-DD'), 40.50, v_productos(2));
    sp_insertar_producto('INS-001', 'Gasa esteril 10x10 (paquete)', 200, 20,
                         TO_DATE('2028-12-31','YYYY-MM-DD'), 5.00, v_productos(3));
    sp_insertar_producto('MED-003', 'Paracetamol 500mg x 20 tab', 120, 15,
                         TO_DATE('2027-12-31','YYYY-MM-DD'), 18.00, v_productos(4));
    DBMS_OUTPUT.PUT_LINE('-> 4 Productos de farmacia insertados.');

    -- ============================================================
    -- 10. CITAS
    -- ============================================================
    -- Cita 1: Juan con Maria - ATENDIDA
    sp_crear_cita(TO_DATE('2026-11-15','YYYY-MM-DD'), '09:30',
                  'Revision general', 'ATTENDED', v_medicos(1), v_pacientes(1), v_citas(1));

    -- Cita 2: Ana con Carlos - CONFIRMADA
    sp_crear_cita(TO_DATE('2026-12-10','YYYY-MM-DD'), '10:00',
                  'Dolor molar', 'CONFIRMED', v_medicos(2), v_pacientes(2), v_citas(2));

    -- Cita 3: Luis con Maria - PENDIENTE
    sp_crear_cita(TO_DATE('2026-12-12','YYYY-MM-DD'), '11:15',
                  'Limpieza', 'PENDING', v_medicos(1), v_pacientes(3), v_citas(3));

    -- Cita 4: Carla con Lucia - ATENDIDA
    sp_crear_cita(TO_DATE('2026-11-20','YYYY-MM-DD'), '15:00',
                  'Extraccion muela', 'ATTENDED', v_medicos(3), v_pacientes(4), v_citas(4));

    -- Cita 5: Juan con Carlos - CANCELADA
    sp_crear_cita(TO_DATE('2026-12-15','YYYY-MM-DD'), '16:30',
                  'Control', 'CANCELLED', v_medicos(2), v_pacientes(1), v_citas(5));

    -- Flujo de estados de cita 1 (PENDING -> CONFIRMED -> ATTENDED)
    sp_cambiar_estado_cita(v_citas(1), 'PENDING');
    sp_cambiar_estado_cita(v_citas(1), 'CONFIRMED');
    sp_cambiar_estado_cita(v_citas(1), 'ATTENDED');
    DBMS_OUTPUT.PUT_LINE('-> 5 Citas creadas y estados actualizados.');

    -- ============================================================
    -- 11. ODONTOGRAMAS
    -- ============================================================
    sp_crear_odontograma(v_pacientes(1), v_odontogramas(1));
    sp_agregar_detalle_odontograma(v_odontogramas(1), 16, 'OCCLUSAL',   'Caries',        'Empaste');
    sp_agregar_detalle_odontograma(v_odontogramas(1), 26, 'VESTIBULAR', 'Sarro',         'Limpieza');
    sp_agregar_detalle_odontograma(v_odontogramas(1), 36, 'MESIAL',     'Caries profunda','Endodoncia');

    sp_crear_odontograma(v_pacientes(2), v_odontogramas(2));
    sp_agregar_detalle_odontograma(v_odontogramas(2), 46, 'OCCLUSAL',   'Caries',        'Empaste');
    sp_agregar_detalle_odontograma(v_odontogramas(2), 11, 'LINGUAL',    'Sarro',         'Limpieza');

    sp_crear_odontograma(v_pacientes(3), v_odontogramas(3));
    sp_agregar_detalle_odontograma(v_odontogramas(3), 18, 'DISTAL',     'Impactacion',   'Extraccion');

    sp_crear_odontograma(v_pacientes(4), v_odontogramas(4));
    sp_agregar_detalle_odontograma(v_odontogramas(4), 38, 'OCCLUSAL',   'Fractura',      'Endodoncia');
    DBMS_OUTPUT.PUT_LINE('-> 4 Odontogramas con detalles insertados.');

    -- ============================================================
    -- 12. RECETAS
    -- ============================================================
    -- Receta para cita 1 (Juan)
    sp_crear_receta('Tomar con alimentos', v_citas(1), v_recetas(1));
    sp_agregar_detalle_receta(v_recetas(1), v_productos(1), '1 tableta', 'Cada 8 horas', '5 dias');
    sp_agregar_detalle_receta(v_recetas(1), v_productos(4), '1 tableta', 'Cada 6 horas', '3 dias');

    -- Receta para cita 2 (Ana)
    sp_crear_receta('No conducir tras tomar', v_citas(2), v_recetas(2));
    sp_agregar_detalle_receta(v_recetas(2), v_productos(2), '1 capsula', 'Cada 12 horas', '7 dias');

    -- Receta para cita 4 (Carla)
    sp_crear_receta('Aplicar frio local', v_citas(4), v_recetas(3));
    sp_agregar_detalle_receta(v_recetas(3), v_productos(1), '1 tableta', 'Cada 8 horas', '4 dias');
    DBMS_OUTPUT.PUT_LINE('-> 3 Recetas con detalles insertadas.');

    -- ============================================================
    -- 13. CERTIFICADOS
    -- ============================================================
    sp_crear_certificado('MEDICAL_REST', 2, 'Reposo por extraccion', v_citas(4), v_id_temp);
    sp_crear_certificado('ATTENDANCE',   NULL, 'Certificado de atencion', v_citas(1), v_id_temp);
    sp_crear_certificado('MEDICAL_REST', 1, 'Reposo por endodoncia', v_citas(2), v_id_temp);
    DBMS_OUTPUT.PUT_LINE('-> 3 Certificados insertados.');

    -- ============================================================
    -- 14. FACTURAS
    -- ============================================================
    -- Factura 1: limpieza dental Juan (ISSUED)
    sp_crear_factura('INV-2026-0001', 150.00, 19.50, 169.50, 'ISSUED',
                     v_pacientes(1), v_citas(1), v_facturas(1));
    sp_agregar_item_factura(v_facturas(1), 1, 150.00, v_tratamientos(1), NULL);
    sp_registrar_transaccion('INCOME', 169.50, 'Factura INV-2026-0001', v_facturas(1), v_id_temp);

    -- Factura 2: endodoncia + ibuprofeno Ana (ISSUED)
    sp_crear_factura('INV-2026-0002', 825.75, 0, 825.75, 'ISSUED',
                     v_pacientes(2), v_citas(2), v_facturas(2));
    sp_agregar_item_factura(v_facturas(2), 1, 800.00, v_tratamientos(3), NULL);
    sp_agregar_item_factura(v_facturas(2), 1,  25.75, NULL, v_productos(1));
    sp_registrar_transaccion('INCOME', 825.75, 'Factura INV-2026-0002', v_facturas(2), v_id_temp);

    -- Factura 3: extraccion Carla (ISSUED)
    sp_crear_factura('INV-2026-0003', 305.00, 0, 305.00, 'ISSUED',
                     v_pacientes(4), v_citas(4), v_facturas(3));
    sp_agregar_item_factura(v_facturas(3), 1, 300.00, v_tratamientos(4), NULL);
    sp_agregar_item_factura(v_facturas(3), 1,   5.00, NULL, v_productos(3));
    sp_registrar_transaccion('INCOME', 305.00, 'Factura INV-2026-0003', v_facturas(3), v_id_temp);

    -- Factura 4: anulada (para probar RN10)
    sp_crear_factura('INV-2026-0004', 300.00, 0, 300.00, 'ISSUED',
                     v_pacientes(3), v_citas(3), v_facturas(4));
    sp_agregar_item_factura(v_facturas(4), 1, 300.00, v_tratamientos(4), NULL);
    sp_registrar_transaccion('INCOME', 300.00, 'Factura INV-2026-0004', v_facturas(4), v_id_temp);
    sp_anular_factura(v_facturas(4));

    DBMS_OUTPUT.PUT_LINE('-> 4 Facturas y 5 transacciones financieras insertadas.');

    -- ============================================================
    -- COMMIT GLOBAL
    -- ============================================================
    COMMIT;
    DBMS_OUTPUT.PUT_LINE('--- CARGA COMPLETA EXITOSA ---');

EXCEPTION
    WHEN OTHERS THEN
        ROLLBACK;
        DBMS_OUTPUT.PUT_LINE('ERROR FATAL: ' || SQLERRM);
        DBMS_OUTPUT.PUT_LINE('BACKTRACE: ' || DBMS_UTILITY.FORMAT_ERROR_BACKTRACE);
END;
/