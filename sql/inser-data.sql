INSERT INTO "ROLE" ("id", "nombre_rol", "descripcion", "created_at", "updated_at")
VALUES ('11111111-1111-1111-1111-111111111111',
        'Administrador',
        'Acceso total al sistema y configuración institucional',
        CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO "ROLE" ("id", "nombre_rol", "descripcion", "created_at", "updated_at")
VALUES ('22222222-2222-2222-2222-222222222222',
        'Recepcion',
        'Gestión de pacientes, citas y facturación',
        CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO "ROLE" ("id", "nombre_rol", "descripcion", "created_at", "updated_at")
VALUES ('33333333-3333-3333-3333-333333333333',
        'Odontologo',
        'Atención clínica, odontogramas, recetas y certificados',
        CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO "ROLE" ("id", "nombre_rol", "descripcion", "created_at", "updated_at")
VALUES ('44444444-4444-4444-4444-444444444444',
        'Farmacia',
        'Control de inventario y despacho de medicamentos',
        CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO "PERMISSION" ("id", "nombre_permiso", "modulo", "created_at", "updated_at")
VALUES ('aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaaa',
        'Gestionar Usuarios', 'SECURITY',
        CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO "PERMISSION" ("id", "nombre_permiso", "modulo", "created_at", "updated_at")
VALUES ('bbbbbbbb-bbbb-bbbb-bbbb-bbbbbbbbbbbb',
        'Gestionar Configuracion', 'CLINIC',
        CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO "PERMISSION" ("id", "nombre_permiso", "modulo", "created_at", "updated_at")
VALUES ('cccccccc-cccc-cccc-cccc-cccccccccccc',
        'Gestionar Citas', 'APPOINTMENT',
        CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO "PERMISSION" ("id", "nombre_permiso", "modulo", "created_at", "updated_at")
VALUES ('dddddddd-dddd-dddd-dddd-dddddddddddd',
        'Gestionar Clinica', 'CLINICAL',
        CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO "PERMISSION" ("id", "nombre_permiso", "modulo", "created_at", "updated_at")
VALUES ('eeeeeeee-eeee-eeee-eeee-eeeeeeeeeeee',
        'Gestionar Inventario', 'INVENTORY',
        CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO "PERMISSION" ("id", "nombre_permiso", "modulo", "created_at", "updated_at")
VALUES ('ffffffff-ffff-ffff-ffff-ffffffffffff',
        'Gestionar Facturacion', 'BILLING',
        CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- ADMINISTRADOR: todos los permisos
INSERT INTO "ROLE_PERMISSION" ("id", "role_id", "permission_id", "created_at", "updated_at")
VALUES ('10000000-0000-0000-0000-000000000001',
        '11111111-1111-1111-1111-111111111111',
        'aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaaa',
        CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO "ROLE_PERMISSION" ("id", "role_id", "permission_id", "created_at", "updated_at")
VALUES ('10000000-0000-0000-0000-000000000002',
        '11111111-1111-1111-1111-111111111111',
        'bbbbbbbb-bbbb-bbbb-bbbb-bbbbbbbbbbbb',
        CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO "ROLE_PERMISSION" ("id", "role_id", "permission_id", "created_at", "updated_at")
VALUES ('10000000-0000-0000-0000-000000000003',
        '11111111-1111-1111-1111-111111111111',
        'cccccccc-cccc-cccc-cccc-cccccccccccc',
        CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO "ROLE_PERMISSION" ("id", "role_id", "permission_id", "created_at", "updated_at")
VALUES ('10000000-0000-0000-0000-000000000004',
        '11111111-1111-1111-1111-111111111111',
        'dddddddd-dddd-dddd-dddd-dddddddddddd',
        CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO "ROLE_PERMISSION" ("id", "role_id", "permission_id", "created_at", "updated_at")
VALUES ('10000000-0000-0000-0000-000000000005',
        '11111111-1111-1111-1111-111111111111',
        'eeeeeeee-eeee-eeee-eeee-eeeeeeeeeeee',
        CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO "ROLE_PERMISSION" ("id", "role_id", "permission_id", "created_at", "updated_at")
VALUES ('10000000-0000-0000-0000-000000000006',
        '11111111-1111-1111-1111-111111111111',
        'ffffffff-ffff-ffff-ffff-ffffffffffff',
        CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- RECEPCION: citas + facturación
INSERT INTO "ROLE_PERMISSION" ("id", "role_id", "permission_id", "created_at", "updated_at")
VALUES ('20000000-0000-0000-0000-000000000001',
        '22222222-2222-2222-2222-222222222222',
        'cccccccc-cccc-cccc-cccc-cccccccccccc',
        CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO "ROLE_PERMISSION" ("id", "role_id", "permission_id", "created_at", "updated_at")
VALUES ('20000000-0000-0000-0000-000000000002',
        '22222222-2222-2222-2222-222222222222',
        'ffffffff-ffff-ffff-ffff-ffffffffffff',
        CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- ODONTOLOGO: clínica
INSERT INTO "ROLE_PERMISSION" ("id", "role_id", "permission_id", "created_at", "updated_at")
VALUES ('30000000-0000-0000-0000-000000000001',
        '33333333-3333-3333-3333-333333333333',
        'dddddddd-dddd-dddd-dddd-dddddddddddd',
        CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- FARMACIA: inventario
INSERT INTO "ROLE_PERMISSION" ("id", "role_id", "permission_id", "created_at", "updated_at")
VALUES ('40000000-0000-0000-0000-000000000001',
        '44444444-4444-4444-4444-444444444444',
        'eeeeeeee-eeee-eeee-eeee-eeeeeeeeeeee',
        CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO "APP_USER" ("id", "username", "password_hash", "estado", "role_id", "created_at", "updated_at")
VALUES ('55555555-5555-5555-5555-555555555555',
        'admin',
        '$2b$10$abcdefghijklmnopqrstuvABCDEFGHIJKLMNOPQRSTUVWXYZ012345',
        'ACTIVE',
        '11111111-1111-1111-1111-111111111111',
        CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO "APP_USER" ("id", "username", "password_hash", "estado", "role_id", "created_at", "updated_at")
VALUES ('66666666-6666-6666-6666-666666666666',
        'reception',
        '$2b$10$bcdefghijklmnopqrstuvwABCDEFGHIJKLMNOPQRSTUVWXYZ0123456',
        'ACTIVE',
        '22222222-2222-2222-2222-222222222222',
        CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO "APP_USER" ("id", "username", "password_hash", "estado", "role_id", "created_at", "updated_at")
VALUES ('77777777-7777-7777-7777-777777777777',
        'doctor',
        '$2b$10$cdefghijklmnopqrstuvwxABCDEFGHIJKLMNOPQRSTUVWXYZ01234567',
        'ACTIVE',
        '33333333-3333-3333-3333-333333333333',
        CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO "APP_USER" ("id", "username", "password_hash", "estado", "role_id", "created_at", "updated_at")
VALUES ('88888888-8888-8888-8888-888888888888',
        'pharmacy',
        '$2b$10$defghijklmnopqrstuvwxyABCDEFGHIJKLMNOPQRSTUVWXYZ012345678',
        'ACTIVE',
        '44444444-4444-4444-4444-444444444444',
        CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);