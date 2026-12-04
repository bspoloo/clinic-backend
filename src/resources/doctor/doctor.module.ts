import { Module } from '@nestjs/common';
import { DoctorService } from './doctor.service.js';
import { DoctorController } from './doctor.controller.js';
import { TypeOrmModule } from '@nestjs/typeorm';
import { Doctor } from './entities/doctor.entity.js';
import { Specialty } from '../specialty/entities/specialty.entity.js';

@Module({
  imports: [
    TypeOrmModule.forFeature([
      Doctor,
      Specialty,
    ])
  ],
  controllers: [DoctorController],
  providers: [DoctorService],
  exports: [
    TypeOrmModule
  ]
})
export class DoctorModule {}
