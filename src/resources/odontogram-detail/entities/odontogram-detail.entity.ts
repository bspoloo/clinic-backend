import { Entity, Column, ManyToOne, JoinColumn } from 'typeorm';
import { AuditableEntity } from '../../../config/auditable.entity.class.js';

import { Odontogram as OdontogramEntity } from '../../odontogram/entities/odontogram.entity.js';
import type { Odontogram } from '../../odontogram/entities/odontogram.entity.js';
import type { Relation } from 'typeorm'; 


@Entity('ODONTOGRAM_DETAIL')
export class OdontogramDetail extends AuditableEntity {
    @Column({ name: 'numero_diente', type: 'number' })
    toothNumber: number;

    @Column({ name: 'superficie', type: 'varchar2', length: 20 })
    surface: 'OCCLUSAL' | 'MESIAL' | 'DISTAL' | 'VESTIBULAR' | 'LINGUAL';

    @Column({ name: 'diagnostico', type: 'varchar2', length: 120 })
    diagnosis: string;

    @Column({ name: 'tratamiento', type: 'varchar2', length: 200, nullable: true })
    treatment: string | null;

    @ManyToOne(() => OdontogramEntity, (o) => o.details, { onDelete: 'CASCADE' })
    @JoinColumn({ name: 'odontogram_id' })
    odontogram: Relation<Odontogram>;
}