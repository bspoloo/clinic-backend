import { ApiProperty, ApiPropertyOptional } from '@nestjs/swagger';
import { IsDateString, IsOptional, IsString, IsUUID, MaxLength } from 'class-validator';

export class CreateAppointmentDto {
    @ApiProperty({ example: '2026-12-10', format: 'date' })
    @IsDateString()
    date: string;

    @ApiProperty({ example: '09:30', maxLength: 8 })
    @IsString()
    @MaxLength(8)
    time: string;

    @ApiPropertyOptional({ example: 'Routine checkup', nullable: true })
    @IsOptional()
    @IsString()
    @MaxLength(500)
    reason?: string | null;

    @ApiProperty({ example: '7c9e6f5d-4b3a-2918-8f7e-6d5c4b3a2918', format: 'uuid' })
    @IsUUID()
    doctorId: string;

    @ApiProperty({ example: '1a2b3c4d-5e6f-7a8b-9c0d-1e2f3a4b5c6d', format: 'uuid' })
    @IsUUID()
    patientId: string;
}