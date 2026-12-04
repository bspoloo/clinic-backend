import { Entity, Column, ManyToOne, JoinColumn } from 'typeorm';
import { AuditableEntity } from '../../../config/auditable.entity.class.js';

import type { Relation } from 'typeorm';
import { Appointment as AppointmentEntity} from '../../appointment/entities/appointment.entity.js';
import { Appointment } from '../../appointment/entities/appointment.entity.js';

@Entity('CERTIFICATE')
export class Certificate extends AuditableEntity {
    @Column({ name: 'tipo', type: 'varchar2', length: 40 })
    type: 'ATTENDANCE' | 'MEDICAL_REST';

    @Column({ name: 'dias_reposo', type: 'number', nullable: true })
    restDays: number | null;

    @Column({ name: 'descripcion', type: 'clob', nullable: true })
    description: string | null;

    @Column({ name: 'fecha_emision', type: 'timestamp', default: () => 'CURRENT_TIMESTAMP' })
    issueDate: Date;

    @ManyToOne(() => AppointmentEntity, (a) => a.certificates, { nullable: false })
    @JoinColumn({ name: 'appointment_id' })
    appointment: Relation<Appointment>;
}