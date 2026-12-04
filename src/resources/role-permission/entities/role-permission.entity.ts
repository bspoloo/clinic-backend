import { Entity, ManyToOne, JoinColumn } from 'typeorm';
import type { Relation } from 'typeorm';

import { AuditableEntity } from '../../../config/auditable.entity.class.js';

import { Role as RoleEntity } from '../../role/entities/role.entity.js';
import type { Role } from '../../role/entities/role.entity.js';

import { Permission as PermissionEntity } from '../../permission/entities/permission.entity.js';
import type { Permission } from '../../permission/entities/permission.entity.js';

@Entity('ROLE_PERMISSION')
export class RolePermission extends AuditableEntity {
    @ManyToOne(() => RoleEntity, (r) => r.rolePermissions, {
        onDelete: 'CASCADE',
    })
    @JoinColumn({ name: 'role_id' })
    role: Relation<Role>;

    @ManyToOne(() => PermissionEntity, (p) => p.rolePermissions, {
        onDelete: 'CASCADE',
    })
    @JoinColumn({ name: 'permission_id' })
    permission: Relation<Permission>;
}