import { Module } from '@nestjs/common';
import { PrescriptionDetailService } from './prescription-detail.service.js';
import { PrescriptionDetailController } from './prescription-detail.controller.js';

@Module({
  controllers: [PrescriptionDetailController],
  providers: [PrescriptionDetailService],
})
export class PrescriptionDetailModule {}
