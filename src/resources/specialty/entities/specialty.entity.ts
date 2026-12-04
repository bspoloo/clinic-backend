import { Entity, Column, OneToMany } from 'typeorm';
import type { Relation } from 'typeorm';

import { AuditableEntity } from '../../../config/auditable.entity.class.js';

import { Doctor as DoctorEntity } from '../../doctor/entities/doctor.entity.js';
import type { Doctor } from '../../doctor/entities/doctor.entity.js';

@Entity('SPECIALTY')
export class Specialty extends AuditableEntity {
    @Column({ name: 'nombre_especialidad', type: 'varchar2', length: 120, unique: true })
    name: string;

    @Column({ name: 'descripcion', type: 'varchar2', length: 300, nullable: true })
    description: string | null;

    @OneToMany(() => DoctorEntity, (doctor) => doctor.specialty)
    doctors: Relation<Doctor[]>;
}