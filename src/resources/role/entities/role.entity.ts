import { Entity, Column, OneToMany } from 'typeorm';
import { AuditableEntity } from '../../../config/auditable.entity.class.js';

import type { Relation } from 'typeorm';

import { RolePermission as RolePermissionEntity} from '../../role-permission/entities/role-permission.entity.js';
import { RolePermission } from '../../role-permission/entities/role-permission.entity.js';

import { User as UserEntity} from '../../user/entities/user.entity.js';
import { User } from '../../user/entities/user.entity.js';

@Entity('ROLE')
export class Role extends AuditableEntity {
    @Column({ name: 'nombre_rol', type: 'varchar2', length: 80, unique: true })
    name: string;

    @Column({ name: 'descripcion', type: 'varchar2', length: 300, nullable: true })
    description: string | null;

    @OneToMany(() => RolePermissionEntity, (rp) => rp.role)
    rolePermissions: Relation<RolePermission[]>;

    @OneToMany(() => UserEntity, (u) => u.role)
    users: Relation<User[]>;
}