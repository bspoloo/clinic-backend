import { Entity, Column, OneToMany } from 'typeorm';
import { AuditableEntity } from '../../../config/auditable.entity.class.js';
import { Appointment } from '../../appointment/entities/appointment.entity.js';
import { Odontogram } from '../../odontogram/entities/odontogram.entity.js';
import { Invoice } from '../../invoice/entities/invoice.entity.js';

@Entity('PATIENT')
export class Patient extends AuditableEntity {
    @Column({ name: 'ci_documento', type: 'varchar2', length: 30, unique: true })
    documentId: string;

    @Column({ name: 'nombre', type: 'varchar2', length: 100 })
    firstName: string;

    @Column({ name: 'apellido_paterno', type: 'varchar2', length: 100 })
    lastNamePaternal: string;

    @Column({ name: 'apellido_materno', type: 'varchar2', length: 100, nullable: true })
    lastNameMaternal: string | null;

    @Column({ name: 'fecha_nacimiento', type: 'date' })
    birthDate: Date;

    @Column({ name: 'genero', type: 'varchar2', length: 15, nullable: true })
    gender: string | null;

    @Column({ name: 'telefono', type: 'varchar2', length: 30, nullable: true })
    phone: string | null;

    @Column({ name: 'direccion', type: 'varchar2', length: 300, nullable: true })
    address: string | null;

    @Column({ name: 'antecedentes_medicos', type: 'clob', nullable: true })
    medicalHistory: string | null;

    @Column({ name: 'alergias', type: 'clob', nullable: true })
    allergies: string | null;

    @OneToMany(() => Appointment, (a) => a.patient)
    appointments: Appointment[];

    @OneToMany(() => Odontogram, (o) => o.patient)
    odontograms: Odontogram[];

    @OneToMany(() => Invoice, (i) => i.patient)
    invoices: Invoice[];
}