import { Entity, Column, OneToMany } from 'typeorm';
import { AuditableEntity } from '../../../config/auditable.entity.class.js';

import type { Relation } from 'typeorm';
import { InvoiceItem as InvoiceItemEntity} from '../../invoice-item/entities/invoice-item.entity.js';
import type { InvoiceItem } from '../../invoice-item/entities/invoice-item.entity.js';

@Entity('TREATMENT')
export class Treatment extends AuditableEntity {
    @Column({ name: 'codigo', type: 'varchar2', length: 30, unique: true })
    code: string;

    @Column({ name: 'nombre', type: 'varchar2', length: 200 })
    name: string;

    @Column({ name: 'descripcion', type: 'varchar2', length: 500, nullable: true })
    description: string | null;

    @Column({ name: 'precio_base', type: 'number', precision: 12, scale: 2 })
    basePrice: number;

    @OneToMany(() => InvoiceItemEntity, (ii) => ii.treatment)
    invoiceItems: Relation<InvoiceItem[]>;
}