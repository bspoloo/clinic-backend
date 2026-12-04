import { Entity, Column, ManyToOne, JoinColumn, OneToMany } from 'typeorm';
import { AuditableEntity } from '../../../config/auditable.entity.class.js';

import type { Relation } from 'typeorm';
import { Appointment as AppointmentEntity} from '../../appointment/entities/appointment.entity.js';
import type{ Appointment } from '../../appointment/entities/appointment.entity.js';
import { PrescriptionDetail as PrescriptionDetailEntity} from '../../prescription-detail/entities/prescription-detail.entity.js';
import type{ PrescriptionDetail } from '../../prescription-detail/entities/prescription-detail.entity.js';

@Entity('PRESCRIPTION')
export class Prescription extends AuditableEntity {
    @Column({ name: 'fecha_emision', type: 'timestamp', default: () => 'CURRENT_TIMESTAMP' })
    issueDate: Date;

    @Column({ name: 'indicaciones', type: 'clob', nullable: true })
    instructions: string | null;

    @ManyToOne(() => AppointmentEntity, (a) => a.prescriptions, { nullable: false })
    @JoinColumn({ name: 'appointment_id' })
    appointment: Relation<Appointment>;

    @OneToMany(() => PrescriptionDetailEntity, (d) => d.prescription, { cascade: true })
    details: Relation<PrescriptionDetail[]>;
}