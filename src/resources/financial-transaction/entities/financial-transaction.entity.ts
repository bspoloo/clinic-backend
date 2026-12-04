import { Entity, Column, ManyToOne, JoinColumn } from 'typeorm';
import { AuditableEntity } from '../../../config/auditable.entity.class.js';
import { Invoice } from '../../invoice/entities/invoice.entity.js';

@Entity('FINANCIAL_TRANSACTION')
export class FinancialTransaction extends AuditableEntity {
    @Column({ name: 'tipo', type: 'varchar2', length: 10 })
    type: 'INCOME' | 'EXPENSE';

    @Column({ name: 'monto', type: 'number', precision: 12, scale: 2 })
    amount: number;

    @Column({ name: 'descripcion', type: 'varchar2', length: 300 })
    description: string;

    @Column({ name: 'fecha', type: 'timestamp', default: () => 'CURRENT_TIMESTAMP' })
    date: Date;

    @ManyToOne(() => Invoice, { nullable: true, onDelete: 'SET NULL' })
    @JoinColumn({ name: 'invoice_id' })
    invoice: Invoice | null;
}