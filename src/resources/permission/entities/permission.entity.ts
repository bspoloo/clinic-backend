import { Entity, Column, OneToMany } from 'typeorm';
import { AuditableEntity } from '../../../config/auditable.entity.class.js';
import { RolePermission } from '../../role-permission/entities/role-permission.entity.js';


@Entity('PERMISSION')
export class Permission extends AuditableEntity {
    @Column({ name: 'nombre_permiso', type: 'varchar2', length: 120, unique: true })
    name: string;

    @Column({ name: 'modulo', type: 'varchar2', length: 80 })
    module: string;

    @OneToMany(() => RolePermission, (rp) => rp.permission)
    rolePermissions: RolePermission[];
}