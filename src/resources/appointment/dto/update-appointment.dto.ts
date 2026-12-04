import { ApiProperty } from '@nestjs/swagger';
import { IsEnum } from 'class-validator';

export class UpdateAppointmentStatusDto {
    @ApiProperty({
        description: 'New appointment status',
        example: 'CONFIRMED',
        enum: ['PENDING', 'CONFIRMED', 'ATTENDED', 'CANCELLED'],
    })
    @IsEnum(['PENDING', 'CONFIRMED', 'ATTENDED', 'CANCELLED'])
    status: 'PENDING' | 'CONFIRMED' | 'ATTENDED' | 'CANCELLED';
}