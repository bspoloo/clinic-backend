import { Module } from '@nestjs/common';
import { OdontogramService } from './odontogram.service.js';
import { OdontogramController } from './odontogram.controller.js';
import { TypeOrmModule } from '@nestjs/typeorm';
import { Odontogram } from './entities/odontogram.entity.js';
import { OdontogramDetail } from '../odontogram-detail/entities/odontogram-detail.entity.js';
import { Patient } from '../patient/entities/patient.entity.js';

@Module({
  imports: [
    TypeOrmModule.forFeature([
      Odontogram,
      OdontogramDetail,
      Patient,
    ])
  ],
  controllers: [OdontogramController],
  providers: [OdontogramService],
})
export class OdontogramModule { }
