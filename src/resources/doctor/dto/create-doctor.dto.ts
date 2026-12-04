import { ApiProperty, ApiPropertyOptional } from '@nestjs/swagger';
import { IsEmail, IsNotEmpty, IsOptional, IsString, IsUUID, MaxLength } from 'class-validator';

export class CreateDoctorDto {
    @ApiProperty({ example: 'MP-12345', maxLength: 40 })
    @IsString()
    @IsNotEmpty()
    @MaxLength(40)
    licenseNumber: string;

    @ApiProperty({ example: 'Maria' })
    @IsString()
    @IsNotEmpty()
    @MaxLength(100)
    firstName: string;

    @ApiProperty({ example: 'Lopez Vargas' })
    @IsString()
    @IsNotEmpty()
    @MaxLength(150)
    lastName: string;

    @ApiPropertyOptional({ example: '+591 72222222', nullable: true })
    @IsOptional()
    @IsString()
    @MaxLength(30)
    phone?: string | null;

    @ApiPropertyOptional({ example: 'maria.lopez@clinic.com', nullable: true })
    @IsOptional()
    @IsEmail()
    email?: string | null;

    @ApiProperty({ example: '7c9e6f5d-4b3a-2918-8f7e-6d5c4b3a2918', format: 'uuid' })
    @IsUUID()
    specialtyId: string;
}