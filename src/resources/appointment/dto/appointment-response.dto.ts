import { ApiProperty } from '@nestjs/swagger';
import { BaseResponseDto } from '../../../config/base-response.dto.js';

export class AppointmentResponseDto extends BaseResponseDto {
    @ApiProperty({ example: '2026-12-10T00:00:00.000Z' })
    date: Date;

    @ApiProperty({ example: '09:30' })
    time: string;

    @ApiProperty({ example: 'PENDING', enum: ['PENDING', 'CONFIRMED', 'ATTENDED', 'CANCELLED'] })
    status: string;
}