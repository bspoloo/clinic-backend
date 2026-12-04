import { Module } from '@nestjs/common';
import { AppController } from './app.controller.js';
import { AppService } from './app.service.js';
import { ConfigModule } from '@nestjs/config';
import { TypeOrmModule } from '@nestjs/typeorm';
import { typeormConnectionConfig } from './config/typeorm.config.js';
import { ClinicConfigModule } from './resources/clinic-config/clinic-config.module.js';
import { RoleModule } from './resources/role/role.module.js';
import { PermissionModule } from './resources/permission/permission.module.js';
import { RolePermissionModule } from './resources/role-permission/role-permission.module.js';
import { UserModule } from './resources/user/user.module.js';
import { SpecialtyModule } from './resources/specialty/specialty.module.js';
import { DoctorModule } from './resources/doctor/doctor.module.js';
import { PatientModule } from './resources/patient/patient.module.js';
import { TreatmentModule } from './resources/treatment/treatment.module.js';
import { AppointmentModule } from './resources/appointment/appointment.module.js';
import { OdontogramModule } from './resources/odontogram/odontogram.module.js';
import { OdontogramDetailModule } from './resources/odontogram-detail/odontogram-detail.module.js';
import { PrescriptionModule } from './resources/prescription/prescription.module.js';
import { PrescriptionDetailModule } from './resources/prescription-detail/prescription-detail.module.js';
import { CertificateModule } from './resources/certificate/certificate.module.js';
import { PharmacyProductModule } from './resources/pharmacy-product/pharmacy-product.module.js';
import { InvoiceModule } from './resources/invoice/invoice.module.js';
import { InvoiceItemModule } from './resources/invoice-item/invoice-item.module.js';
import { FinancialTransactionModule } from './resources/financial-transaction/financial-transaction.module.js';
import { AuthModule } from './resources/auth/auth.module.js';

const envModule = ConfigModule.forRoot({
  isGlobal: true,
  envFilePath: '../.env',
});

@Module({
  imports: [
    envModule,
    TypeOrmModule.forRoot(typeormConnectionConfig),
    ClinicConfigModule,
    RoleModule,
    PermissionModule,
    RolePermissionModule,
    UserModule,
    SpecialtyModule,
    DoctorModule,
    PatientModule,
    TreatmentModule,
    AppointmentModule,
    OdontogramModule,
    OdontogramDetailModule,
    PrescriptionModule,
    PrescriptionDetailModule,
    CertificateModule,
    PharmacyProductModule,
    InvoiceModule,
    InvoiceItemModule,
    FinancialTransactionModule,
    AuthModule
  ],
  controllers: [AppController],
  providers: [AppService],
})
export class AppModule {}
