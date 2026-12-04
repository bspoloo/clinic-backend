import { ApiProperty, ApiPropertyOptional } from '@nestjs/swagger';
import { Type } from 'class-transformer';
import { ArrayNotEmpty, IsArray, IsOptional, IsString, IsUUID, ValidateNested } from 'class-validator';
import { CreatePrescriptionDetailDto } from '../../prescription-detail/dto/create-prescription-detail.dto.js';

export class CreatePrescriptionDto {
    @ApiProperty({ example: '1a2b3c4d-5e6f-7a8b-9c0d-1e2f3a4b5c6d', format: 'uuid' })
    @IsUUID()
    appointmentId: string;

    @ApiPropertyOptional({ example: 'Take with food', nullable: true })
    @IsOptional()
    @IsString()
    instructions?: string | null;

    @ApiProperty({ type: [CreatePrescriptionDetailDto] })
    @IsArray()
    @ArrayNotEmpty()
    @ValidateNested({ each: true })
    @Type(() => CreatePrescriptionDetailDto)
    details: CreatePrescriptionDetailDto[];
}