import { ApiProperty, ApiPropertyOptional } from '@nestjs/swagger';
import { IsInt, IsNumber, IsOptional, IsPositive, IsUUID, Min } from 'class-validator';

export class CreateInvoiceItemDto {
    @ApiProperty({ example: 2, minimum: 1 })
    @IsInt()
    @Min(1)
    quantity: number;

    @ApiProperty({ example: 150.5 })
    @IsNumber({ maxDecimalPlaces: 2 })
    @IsPositive()
    unitPrice: number;

    @ApiPropertyOptional({ example: '7c9e6f5d-4b3a-2918-8f7e-6d5c4b3a2918', format: 'uuid', nullable: true })
    @IsOptional()
    @IsUUID()
    treatmentId?: string | null;

    @ApiPropertyOptional({ example: '1a2b3c4d-5e6f-7a8b-9c0d-1e2f3a4b5c6d', format: 'uuid', nullable: true })
    @IsOptional()
    @IsUUID()
    productId?: string | null;
}