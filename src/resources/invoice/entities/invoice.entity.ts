import { Entity, Column, ManyToOne, JoinColumn, OneToMany } from 'typeorm';
import { AuditableEntity } from '../../../config/auditable.entity.class.js';

import type { Relation } from 'typeorm';
import { Patient as PatientEntity} from '../../patient/entities/patient.entity.js';
import type { Patient } from '../../patient/entities/patient.entity.js';
import { Appointment as AppointmentEntity} from '../../appointment/entities/appointment.entity.js';
import { Appointment } from '../../appointment/entities/appointment.entity.js';
import { InvoiceItem } from '../../invoice-item/entities/invoice-item.entity.js';

@Entity('INVOICE')
export class Invoice extends AuditableEntity {
    @Column({ name: 'numero_factura', type: 'varchar2', length: 40, unique: true })
    invoiceNumber: string;

    @Column({ name: 'fecha', type: 'timestamp', default: () => 'CURRENT_TIMESTAMP' })
    date: Date;

    @Column({ name: 'subtotal', type: 'number', precision: 12, scale: 2 })
    subtotal: number;

    @Column({ name: 'impuesto', type: 'number', precision: 12, scale: 2, default: 0 })
    tax: number;

    @Column({ name: 'total', type: 'number', precision: 12, scale: 2 })
    total: number;

    @Column({ name: 'estado', type: 'varchar2', length: 20, default: 'ISSUED' })
    status: 'ISSUED' | 'CANCELLED';

    @ManyToOne(() => PatientEntity, (p) => p.invoices, { nullable: false })
    @JoinColumn({ name: 'patient_id' })
    patient: Relation<Patient>;

    @ManyToOne(() => AppointmentEntity, (a) => a.invoices, { nullable: true, onDelete: 'SET NULL' })
    @JoinColumn({ name: 'appointment_id' })
    appointment: Relation<Appointment> | null;

    @OneToMany(() => InvoiceItem, (ii) => ii.invoice, { cascade: true })
    items: InvoiceItem[];
}