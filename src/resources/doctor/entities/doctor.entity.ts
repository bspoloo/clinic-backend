import { Entity, Column, ManyToOne, JoinColumn, OneToMany } from 'typeorm';
import type { Relation } from 'typeorm';

import { AuditableEntity } from '../../../config/auditable.entity.class.js';

import { Specialty as SpecialtyEntity } from '../../specialty/entities/specialty.entity.js';
import type { Specialty } from '../../specialty/entities/specialty.entity.js';

import { Appointment as AppointmentEntity } from '../../appointment/entities/appointment.entity.js';
import type { Appointment } from '../../appointment/entities/appointment.entity.js';

@Entity('DOCTOR')
export class Doctor extends AuditableEntity {
    @Column({ name: 'licencia_matricula', type: 'varchar2', length: 40, unique: true })
    licenseNumber: string;

    @Column({ name: 'nombre', type: 'varchar2', length: 100 })
    firstName: string;

    @Column({ name: 'apellidos', type: 'varchar2', length: 150 })
    lastName: string;

    @Column({ name: 'telefono', type: 'varchar2', length: 30, nullable: true })
    phone: string | null;

    @Column({ name: 'correo', type: 'varchar2', length: 150, nullable: true })
    email: string | null;

    @Column({ name: 'licencia_activa', type: 'number', default: 1 })
    activeLicense: number;

    @ManyToOne(() => SpecialtyEntity, (specialty) => specialty.doctors, {
        nullable: false,
    })
    @JoinColumn({ name: 'specialty_id' })
    specialty: Relation<Specialty>;

    @OneToMany(() => AppointmentEntity, (appointment) => appointment.doctor)
    appointments: Relation<Appointment[]>;
}