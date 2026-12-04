import { ApiProperty } from '@nestjs/swagger';
import { IsNotEmpty, IsOptional, IsString, MaxLength } from 'class-validator';

export class CreateRoleDto {
    @ApiProperty({ description: 'Unique role name', example: 'admin', maxLength: 80 })
    @IsString()
    @IsNotEmpty()
    @MaxLength(80)
    name: string;

    @ApiProperty({ description: 'Role description', example: 'Full system access', required: false, maxLength: 300 })
    @IsOptional()
    @IsString()
    @MaxLength(300)
    description?: string;
}