import { ApiProperty, ApiPropertyOptional } from '@nestjs/swagger';
import { IsEmail, IsNotEmpty, IsOptional, IsString, MaxLength, IsUrl } from 'class-validator';

export class UpdateClinicConfigDto {
    @ApiProperty({ example: 'Clinica Dental Sonrisa S.R.L.', maxLength: 200 })
    @IsString()
    @IsNotEmpty()
    @MaxLength(200)
    businessName: string;

    @ApiProperty({ example: '123456789012', maxLength: 20 })
    @IsString()
    @IsNotEmpty()
    @MaxLength(20)
    taxId: string;

    @ApiPropertyOptional({ example: 'https://cdn.clinic.com/logo.png', nullable: true })
    @IsOptional()
    @IsUrl()
    logoUrl?: string | null;

    @ApiPropertyOptional({ example: 'Av. Principal #123', nullable: true })
    @IsOptional()
    @IsString()
    @MaxLength(300)
    address?: string | null;

    @ApiPropertyOptional({ example: '+591 70000000', nullable: true })
    @IsOptional()
    @IsString()
    @MaxLength(30)
    phone?: string | null;

    @ApiPropertyOptional({ example: 'contact@clinic.com', nullable: true })
    @IsOptional()
    @IsEmail()
    email?: string | null;
}