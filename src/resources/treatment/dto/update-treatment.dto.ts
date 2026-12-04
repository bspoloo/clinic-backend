import { PartialType } from '@nestjs/swagger';
import { CreateTreatmentDto } from './create-treatment.dto.js';

export class UpdateTreatmentDto extends PartialType(CreateTreatmentDto) {}
