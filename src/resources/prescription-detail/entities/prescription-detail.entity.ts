import { Entity, Column, ManyToOne, JoinColumn } from 'typeorm';
import { AuditableEntity } from '../../../config/auditable.entity.class.js';

import type { Relation } from 'typeorm';
import { Prescription as PrescriptionEntity } from '../../prescription/entities/prescription.entity.js';
import type { Prescription } from '../../prescription/entities/prescription.entity.js';
import { PharmacyProduct as PharmacyProductEntity } from '../../pharmacy-product/entities/pharmacy-product.entity.js';
import type { PharmacyProduct } from '../../pharmacy-product/entities/pharmacy-product.entity.js';

@Entity('PRESCRIPTION_DETAIL')
export class PrescriptionDetail extends AuditableEntity {
    @Column({ name: 'dosis', type: 'varchar2', length: 100 })
    dosage: string;

    @Column({ name: 'frecuencia', type: 'varchar2', length: 100 })
    frequency: string;

    @Column({ name: 'duracion', type: 'varchar2', length: 100 })
    duration: string;

    @ManyToOne(() => PrescriptionEntity, (p) => p.details, { onDelete: 'CASCADE' })
    @JoinColumn({ name: 'prescription_id' })
    prescription: Relation<Prescription>;

    @ManyToOne(() => PharmacyProductEntity, { nullable: false })
    @JoinColumn({ name: 'product_id' })
    product: Relation<PharmacyProduct>;
}