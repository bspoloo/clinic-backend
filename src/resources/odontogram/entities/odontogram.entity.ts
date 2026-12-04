import { Entity, ManyToOne, JoinColumn, OneToMany } from 'typeorm';
import { AuditableEntity } from '../../../config/auditable.entity.class.js';

import type { Relation } from 'typeorm';
import { Patient as PatientEntity } from '../../patient/entities/patient.entity.js';
import type { Patient } from '../../patient/entities/patient.entity.js';
import { OdontogramDetail as OdontogramDetailEntity } from '../../odontogram-detail/entities/odontogram-detail.entity.js';
import type { OdontogramDetail } from '../../odontogram-detail/entities/odontogram-detail.entity.js';

@Entity('ODONTOGRAM')
export class Odontogram extends AuditableEntity {
    @ManyToOne(() => PatientEntity, (p) => p.odontograms, { onDelete: 'CASCADE' })
    @JoinColumn({ name: 'patient_id' })
    patient: Relation<Patient>;

    @OneToMany(() => OdontogramDetailEntity, (d) => d.odontogram, { cascade: true })
    details: Relation<OdontogramDetail[]>;
}