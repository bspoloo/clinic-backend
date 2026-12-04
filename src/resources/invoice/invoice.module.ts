import { Module } from '@nestjs/common';
import { InvoiceService } from './invoice.service.js';
import { InvoiceController } from './invoice.controller.js';

import { Invoice } from './entities/invoice.entity.js';
import { InvoiceItem } from '../invoice-item/entities/invoice-item.entity.js';
import { PharmacyProduct } from '../pharmacy-product/entities/pharmacy-product.entity.js';
import { FinancialTransaction } from '../financial-transaction/entities/financial-transaction.entity.js';
import { TypeOrmModule } from '@nestjs/typeorm';

@Module({
  imports: [
    TypeOrmModule.forFeature([
      Invoice,
      InvoiceItem,
      PharmacyProduct,
      FinancialTransaction
    ])
  ],
  controllers: [InvoiceController],
  providers: [InvoiceService],
  exports: [TypeOrmModule]
})
export class InvoiceModule {}
