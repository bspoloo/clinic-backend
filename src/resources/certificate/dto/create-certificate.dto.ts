import { ApiProperty, ApiPropertyOptional } from '@nestjs/swagger';
import { IsEnum, IsInt, IsOptional, IsString, IsUUID, Min } from 'class-validator';

export class CreateCertificateDto {
    @ApiProperty({ example: 'ATTENDANCE', enum: ['ATTENDANCE', 'MEDICAL_REST'] })
    @IsEnum(['ATTENDANCE', 'MEDICAL_REST'])
    type: 'ATTENDANCE' | 'MEDICAL_REST';

    @ApiPropertyOptional({ example: 3, nullable: true })
    @IsOptional()
    @IsInt()
    @Min(0)
    restDays?: number | null;

    @ApiPropertyOptional({ example: 'Patient requires rest due to extraction', nullable: true })
    @IsOptional()
    @IsString()
    description?: string | null;

    @ApiProperty({ example: '1a2b3c4d-5e6f-7a8b-9c0d-1e2f3a4b5c6d', format: 'uuid' })
    @IsUUID()
    appointmentId: string;
}