import { Module } from '@nestjs/common';
import { OdontogramDetailService } from './odontogram-detail.service.js';
import { OdontogramDetailController } from './odontogram-detail.controller.js';
import { TypeOrmModule } from '@nestjs/typeorm';
import { Odontogram } from '../odontogram/entities/odontogram.entity.js';

@Module({
  imports:[
    TypeOrmModule.forFeature([
      Odontogram
    ])
  ],
  controllers: [OdontogramDetailController],
  providers: [OdontogramDetailService],
})
export class OdontogramDetailModule {}
