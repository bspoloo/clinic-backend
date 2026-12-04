import { ApiProperty, ApiPropertyOptional } from '@nestjs/swagger';
import { IsDateString, IsInt, IsNotEmpty, IsNumber, IsOptional, IsPositive, IsString, MaxLength, Min } from 'class-validator';

export class CreatePharmacyProductDto {
    @ApiProperty({ example: 'MED-001', maxLength: 40 })
    @IsString()
    @IsNotEmpty()
    @MaxLength(40)
    code: string;

    @ApiProperty({ example: 'Ibuprofen 400mg tablets', maxLength: 300 })
    @IsString()
    @IsNotEmpty()
    @MaxLength(300)
    description: string;

    @ApiProperty({ example: 100, minimum: 0 })
    @IsInt()
    @Min(0)
    stock: number;

    @ApiProperty({ example: 10, minimum: 0 })
    @IsInt()
    @Min(0)
    minStock: number;

    @ApiPropertyOptional({ example: '2027-06-30', format: 'date', nullable: true })
    @IsOptional()
    @IsDateString()
    expirationDate?: string | null;

    @ApiProperty({ example: 25.75 })
    @IsNumber({ maxDecimalPlaces: 2 })
    @IsPositive()
    price: number;
}