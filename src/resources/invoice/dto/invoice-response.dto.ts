import { ApiProperty } from '@nestjs/swagger';
import { BaseResponseDto } from '../../../config/base-response.dto.js';

export class InvoiceResponseDto extends BaseResponseDto {
    @ApiProperty({ example: 'INV-2026-0001' })
    invoiceNumber: string;

    @ApiProperty({ example: 150.5 })
    subtotal: number;

    @ApiProperty({ example: 0 })
    tax: number;

    @ApiProperty({ example: 150.5 })
    total: number;

    @ApiProperty({ example: 'ISSUED', enum: ['ISSUED', 'CANCELLED'] })
    status: string;
}