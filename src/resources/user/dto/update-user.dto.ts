import { ApiPropertyOptional, PartialType } from '@nestjs/swagger';
import { IsOptional, IsString, MaxLength, MinLength } from 'class-validator';
import { CreateUserDto } from './create-user.dto.js';

export class UpdateUserDto extends PartialType(CreateUserDto) {
    @ApiPropertyOptional({ description: 'New plain-text password', example: 'NewSecurePass456!', minLength: 8, maxLength: 72, writeOnly: true })
    @IsOptional()
    @IsString()
    @MinLength(8)
    @MaxLength(72)
    password?: string;
}