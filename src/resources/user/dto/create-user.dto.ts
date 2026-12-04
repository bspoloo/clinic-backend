import { ApiProperty } from '@nestjs/swagger';
import { IsEnum, IsNotEmpty, IsString, IsUUID, MaxLength, MinLength } from 'class-validator';

export class CreateUserDto {
    @ApiProperty({ description: 'Unique username', example: 'jdoe', minLength: 3, maxLength: 60 })
    @IsString()
    @IsNotEmpty()
    @MinLength(3)
    @MaxLength(60)
    username: string;

    @ApiProperty({ description: 'Plain-text password', example: 'SecurePass123!', minLength: 8, maxLength: 72, writeOnly: true })
    @IsString()
    @IsNotEmpty()
    @MinLength(8)
    @MaxLength(72)
    password: string;

    @ApiProperty({ description: 'Account status', example: 'ACTIVE', enum: ['ACTIVE', 'INACTIVE'], default: 'ACTIVE' })
    @IsEnum(['ACTIVE', 'INACTIVE'])
    status: 'ACTIVE' | 'INACTIVE';

    @ApiProperty({ description: 'Role ID', example: '3f1e2d3c-4b5a-6978-8a9b-0c1d2e3f4a5b', format: 'uuid' })
    @IsUUID()
    roleId: string;
}