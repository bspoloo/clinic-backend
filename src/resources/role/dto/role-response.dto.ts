import { ApiProperty } from '@nestjs/swagger';
import { BaseResponseDto } from '../../../config/base-response.dto.js';

export class RoleResponseDto extends BaseResponseDto {
    @ApiProperty({ example: 'admin' })
    name: string;

    @ApiProperty({ example: 'Full system access', nullable: true })
    description: string | null;
}