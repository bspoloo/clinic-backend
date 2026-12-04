import { ApiProperty } from '@nestjs/swagger';
import { BaseResponseDto } from '../../../config/base-response.dto.js';

export class DoctorResponseDto extends BaseResponseDto {
    @ApiProperty({ example: 'MP-12345' })
    licenseNumber: string;

    @ApiProperty({ example: 'Maria' })
    firstName: string;

    @ApiProperty({ example: 'Lopez Vargas' })
    lastName: string;

    @ApiProperty({ example: 1 })
    activeLicense: number;
}