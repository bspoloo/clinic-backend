import { PartialType } from '@nestjs/swagger';
import { CreatePrescriptionDetailDto } from './create-prescription-detail.dto.js';

export class UpdatePrescriptionDetailDto extends PartialType(CreatePrescriptionDetailDto) {}
