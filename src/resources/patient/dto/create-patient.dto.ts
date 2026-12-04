import { ApiProperty, ApiPropertyOptional } from '@nestjs/swagger';
import { IsDateString, IsNotEmpty, IsOptional, IsString, MaxLength } from 'class-validator';

export class CreatePatientDto {
    @ApiProperty({ example: '12345678', maxLength: 30 })
    @IsString()
    @IsNotEmpty()
    @MaxLength(30)
    documentId: string;

    @ApiProperty({ example: 'Juan' })
    @IsString()
    @IsNotEmpty()
    @MaxLength(100)
    firstName: string;

    @ApiProperty({ example: 'Perez' })
    @IsString()
    @IsNotEmpty()
    @MaxLength(100)
    lastNamePaternal: string;

    @ApiPropertyOptional({ example: 'Gomez', nullable: true })
    @IsOptional()
    @IsString()
    @MaxLength(100)
    lastNameMaternal?: string | null;

    @ApiProperty({ example: '1990-05-20', format: 'date' })
    @IsDateString()
    birthDate: string;

    @ApiPropertyOptional({ example: 'MALE', nullable: true })
    @IsOptional()
    @IsString()
    @MaxLength(15)
    gender?: string | null;

    @ApiPropertyOptional({ example: '+591 71111111', nullable: true })
    @IsOptional()
    @IsString()
    @MaxLength(30)
    phone?: string | null;

    @ApiPropertyOptional({ example: 'Av. Los Olivos #45', nullable: true })
    @IsOptional()
    @IsString()
    @MaxLength(300)
    address?: string | null;

    @ApiPropertyOptional({ example: 'Hypertension since 2015', nullable: true })
    @IsOptional()
    @IsString()
    medicalHistory?: string | null;

    @ApiPropertyOptional({ example: 'Penicillin', nullable: true })
    @IsOptional()
    @IsString()
    allergies?: string | null;
}