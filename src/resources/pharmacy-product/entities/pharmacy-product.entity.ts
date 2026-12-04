import { Entity, Column, OneToMany } from 'typeorm';
import { AuditableEntity } from '../../../config/auditable.entity.class.js';
import { PrescriptionDetail } from '../../prescription-detail/entities/prescription-detail.entity.js';
import { InvoiceItem } from '../../invoice-item/entities/invoice-item.entity.js';

@Entity('PHARMACY_PRODUCT')
export class PharmacyProduct extends AuditableEntity {
    @Column({ name: 'codigo', type: 'varchar2', length: 40, unique: true })
    code: string;

    @Column({ name: 'descripcion', type: 'varchar2', length: 300 })
    description: string;

    @Column({ name: 'stock', type: 'number', default: 0 })
    stock: number;

    @Column({ name: 'stock_minimo', type: 'number', default: 0 })
    minStock: number;

    @Column({ name: 'fecha_caducidad', type: 'date', nullable: true })
    expirationDate: Date | null;

    @Column({ name: 'precio', type: 'number', precision: 12, scale: 2 })
    price: number;

    @OneToMany(() => InvoiceItem, (ii) => ii.product)
    invoiceItems: InvoiceItem[];

    @OneToMany(() => PrescriptionDetail, (pd) => pd.product)
    prescriptionDetails: PrescriptionDetail[];
}