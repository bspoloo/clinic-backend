import { Entity, Column, ManyToOne, JoinColumn, OneToMany } from 'typeorm';
import { AuditableEntity } from '../../../config/auditable.entity.class.js';

import type { Relation } from 'typeorm';
import { Doctor as DoctorEntity} from '../../doctor/entities/doctor.entity.js';
import type { Doctor } from '../../doctor/entities/doctor.entity.js';
import { Patient } from '../../patient/entities/patient.entity.js';
import { Prescription } from '../../prescription/entities/prescription.entity.js';
import { Certificate } from '../../certificate/entities/certificate.entity.js';
import { Invoice } from '../../invoice/entities/invoice.entity.js';

@Entity('APPOINTMENT')
export class Appointment extends AuditableEntity {
    @Column({ name: 'fecha', type: 'date' })
    date: Date;

    @Column({ name: 'hora', type: 'varchar2', length: 8 })
    time: string;

    @Column({ name: 'motivo_consulta', type: 'varchar2', length: 500, nullable: true })
    reason: string | null;

    @Column({ name: 'estado', type: 'varchar2', length: 20, default: 'PENDING' })
    status: 'PENDING' | 'CONFIRMED' | 'ATTENDED' | 'CANCELLED';

    @ManyToOne(() => DoctorEntity, (d) => d.appointments, { nullable: false })
    @JoinColumn({ name: 'doctor_id' })
    doctor: Relation<Doctor>;

    @ManyToOne(() => Patient, (p) => p.appointments, {nullable: false })
    @JoinColumn({ name: 'patient_id' })
    patient: Patient;

    @OneToMany(() => Prescription, (r) => r.appointment)
    prescriptions: Prescription[];

    @OneToMany(() => Certificate, (c) => c.appointment)
    certificates: Certificate[];

    @OneToMany(() => Invoice, (i) => i.appointment)
    invoices: Invoice[];
}