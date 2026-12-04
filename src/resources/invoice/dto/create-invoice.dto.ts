import { ApiProperty, ApiPropertyOptional } from '@nestjs/swagger';
import { Type } from 'class-transformer';
import { ArrayNotEmpty, IsArray, IsNumber, IsOptional, IsString, IsUUID, MaxLength, Min, ValidateNested } from 'class-validator';
import { CreateInvoiceItemDto } from '../../invoice-item/dto/create-invoice-item.dto.js';

export class CreateInvoiceDto {
    @ApiProperty({ example: 'INV-2026-0001', maxLength: 40 })
    @IsString()
    @MaxLength(40)
    invoiceNumber: string;

    @ApiProperty({ example: 0 })
    @IsNumber({ maxDecimalPlaces: 2 })
    @Min(0)
    tax: number;

    @ApiProperty({ example: '1a2b3c4d-5e6f-7a8b-9c0d-1e2f3a4b5c6d', format: 'uuid' })
    @IsUUID()
    patientId: string;

    @ApiPropertyOptional({ example: '7c9e6f5d-4b3a-2918-8f7e-6d5c4b3a2918', format: 'uuid', nullable: true })
    @IsOptional()
    @IsUUID()
    appointmentId?: string | null;

    @ApiProperty({ type: [CreateInvoiceItemDto] })
    @IsArray()
    @ArrayNotEmpty()
    @ValidateNested({ each: true })
    @Type(() => CreateInvoiceItemDto)
    items: CreateInvoiceItemDto[];
}