import { Entity, Column, ManyToOne, JoinColumn } from 'typeorm';
import { AuditableEntity } from '../../../config/auditable.entity.class.js';

import type { Relation } from 'typeorm';
import { Invoice as InvoiceEntity } from '../../invoice/entities/invoice.entity.js';
import type { Invoice } from '../../invoice/entities/invoice.entity.js';
import { Treatment as TreatmentEntity } from '../../treatment/entities/treatment.entity.js';
import type { Treatment } from '../../treatment/entities/treatment.entity.js';
import { PharmacyProduct as PharmacyProductEntity } from '../../pharmacy-product/entities/pharmacy-product.entity.js';
import type { PharmacyProduct } from '../../pharmacy-product/entities/pharmacy-product.entity.js';


@Entity('INVOICE_ITEM')
export class InvoiceItem extends AuditableEntity {
    @Column({ name: 'cantidad', type: 'number', default: 1 })
    quantity: number;

    @Column({ name: 'precio_unitario', type: 'number', precision: 12, scale: 2 })
    unitPrice: number;

    @Column({ name: 'subtotal', type: 'number', precision: 12, scale: 2 })
    subtotal: number;

    @ManyToOne(() => InvoiceEntity, (i) => i.items, { onDelete: 'CASCADE' })
    @JoinColumn({ name: 'invoice_id' })
    invoice: Relation<Invoice>;

    @ManyToOne(() => TreatmentEntity, (t) => t.invoiceItems, {
        nullable: true,
    })
    @JoinColumn({ name: 'treatment_id' })
    treatment: Relation<Treatment> | null;

    @ManyToOne(() => PharmacyProductEntity, (p) => p.invoiceItems, {
        nullable: true,
    })
    @JoinColumn({ name: 'product_id' })
    product: Relation<PharmacyProduct> | null;
}