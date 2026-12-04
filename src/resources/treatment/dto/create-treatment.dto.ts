import { ApiProperty, ApiPropertyOptional } from '@nestjs/swagger';
import { IsNotEmpty, IsNumber, IsOptional, IsPositive, IsString, MaxLength } from 'class-validator';

export class CreateTreatmentDto {
    @ApiProperty({ example: 'TRT-001', maxLength: 30 })
    @IsString()
    @IsNotEmpty()
    @MaxLength(30)
    code: string;

    @ApiProperty({ example: 'Dental Cleaning', maxLength: 200 })
    @IsString()
    @IsNotEmpty()
    @MaxLength(200)
    name: string;

    @ApiPropertyOptional({ example: 'Prophylaxis and polishing', nullable: true })
    @IsOptional()
    @IsString()
    @MaxLength(500)
    description?: string | null;

    @ApiProperty({ example: 150.5 })
    @IsNumber({ maxDecimalPlaces: 2 })
    @IsPositive()
    basePrice: number;
}