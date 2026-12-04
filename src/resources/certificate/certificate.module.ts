import { Module } from '@nestjs/common';
import { CertificateService } from './certificate.service.js';
import { CertificateController } from './certificate.controller.js';
import { TypeOrmModule } from '@nestjs/typeorm';
import { Certificate } from './entities/certificate.entity.js';
import { Appointment } from '../appointment/entities/appointment.entity.js';

@Module({
  imports: [
    TypeOrmModule.forFeature([
      Certificate,
      Appointment
    ])
  ],
  controllers: [CertificateController],
  providers: [CertificateService],
  exports: [
    TypeOrmModule
  ]
})
export class CertificateModule { }
