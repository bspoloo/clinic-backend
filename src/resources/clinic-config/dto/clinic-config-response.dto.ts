import { ApiProperty } from '@nestjs/swagger';
import { BaseResponseDto } from '../../../config/base-response.dto.js';

export class ClinicConfigResponseDto extends BaseResponseDto {
    @ApiProperty({ example: 'Clinica Dental Sonrisa S.R.L.' })
    businessName: string;

    @ApiProperty({ example: '123456789012' })
    taxId: string;

    @ApiProperty({ example: 'https://cdn.clinic.com/logo.png', nullable: true })
    logoUrl: string | null;

    @ApiProperty({ example: 'Av. Principal #123', nullable: true })
    address: string | null;

    @ApiProperty({ example: '+591 70000000', nullable: true })
    phone: string | null;

    @ApiProperty({ example: 'contact@clinic.com', nullable: true })
    email: string | null;
}