import { PartialType } from '@nestjs/swagger';
import { CreateFinancialTransactionDto } from './create-financial-transaction.dto.js';

export class UpdateFinancialTransactionDto extends PartialType(CreateFinancialTransactionDto) {}
