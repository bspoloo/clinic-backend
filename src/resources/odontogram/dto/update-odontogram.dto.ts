import { PartialType } from '@nestjs/swagger';
import { CreateOdontogramDto } from './create-odontogram.dto.js';

export class UpdateOdontogramDto extends PartialType(CreateOdontogramDto) {}
