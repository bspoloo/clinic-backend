import { Entity, Column, ManyToOne, JoinColumn } from 'typeorm';
import type { Relation } from 'typeorm';

import { AuditableEntity } from '../../../config/auditable.entity.class.js';

import { Role as RoleEntity } from '../../role/entities/role.entity.js';
import type { Role } from '../../role/entities/role.entity.js';

@Entity('APP_USER')
export class User extends AuditableEntity {
    @Column({ name: 'username', type: 'varchar2', length: 60, unique: true })
    username: string;

    @Column({ name: 'password_hash', type: 'varchar2', length: 255 })
    passwordHash: string;

    @Column({ name: 'estado', type: 'varchar2', length: 15, default: 'ACTIVE' })
    status: 'ACTIVE' | 'INACTIVE';

    @ManyToOne(() => RoleEntity, (role) => role.users, {
        nullable: false,
    })
    @JoinColumn({ name: 'role_id' })
    role: Relation<Role>;
}