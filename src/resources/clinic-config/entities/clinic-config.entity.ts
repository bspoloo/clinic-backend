import { Entity, Column } from 'typeorm';
import { AuditableEntity } from '../../../config/auditable.entity.class.js';

@Entity('CLINIC_CONFIG')
export class ClinicConfig extends AuditableEntity {
    @Column({ name: 'razon_social', type: 'varchar2', length: 200 })
    businessName: string;

    @Column({ name: 'nit', type: 'varchar2', length: 20, unique: true })
    taxId: string;

    @Column({ name: 'logotipo_url', type: 'varchar2', length: 500, nullable: true })
    logoUrl: string | null;

    @Column({ name: 'direccion', type: 'varchar2', length: 300, nullable: true })
    address: string | null;

    @Column({ name: 'telefono', type: 'varchar2', length: 30, nullable: true })
    phone: string | null;

    @Column({ name: 'email', type: 'varchar2', length: 150, nullable: true })
    email: string | null;
}