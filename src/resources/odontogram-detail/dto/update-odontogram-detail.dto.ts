import { PartialType } from '@nestjs/swagger';
import { CreateOdontogramDetailDto } from './create-odontogram-detail.dto.js';

export class UpdateOdontogramDetailDto extends PartialType(CreateOdontogramDetailDto) {}
