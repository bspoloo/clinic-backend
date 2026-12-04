import { Module } from '@nestjs/common';
import { TreatmentService } from './treatment.service.js';
import { TreatmentController } from './treatment.controller.js';

@Module({
  controllers: [TreatmentController],
  providers: [TreatmentService],
})
export class TreatmentModule {}
