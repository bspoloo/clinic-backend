import { PartialType } from '@nestjs/swagger';
import { CreateInvoiceItemDto } from './create-invoice-item.dto.js';

export class UpdateInvoiceItemDto extends PartialType(CreateInvoiceItemDto) {}
