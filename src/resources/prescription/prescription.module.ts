import { Module } from '@nestjs/common';
import { PrescriptionService } from './prescription.service.js';
import { PrescriptionController } from './prescription.controller.js';
import { TypeOrmModule } from '@nestjs/typeorm';
import { Prescription } from './entities/prescription.entity.js';
import { PrescriptionDetail } from '../prescription-detail/entities/prescription-detail.entity.js';
import { Appointment } from '../appointment/entities/appointment.entity.js';
import { PharmacyProduct } from '../pharmacy-product/entities/pharmacy-product.entity.js';

@Module({
  imports: [
    TypeOrmModule.forFeature([
      Prescription,
      PrescriptionDetail,
      Appointment,
      PharmacyProduct,
    ])
  ],
  controllers: [PrescriptionController],
  providers: [PrescriptionService],
})
export class PrescriptionModule { }
