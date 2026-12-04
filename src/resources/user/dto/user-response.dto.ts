import { ApiProperty } from '@nestjs/swagger';
import { BaseResponseDto } from '../../../config/base-response.dto.js';

export class UserResponseDto extends BaseResponseDto {
    @ApiProperty({ example: 'jdoe' })
    username: string;

    @ApiProperty({ example: 'ACTIVE', enum: ['ACTIVE', 'INACTIVE'] })
    status: string;

    @ApiProperty({ example: 'admin' })
    role: string;
}