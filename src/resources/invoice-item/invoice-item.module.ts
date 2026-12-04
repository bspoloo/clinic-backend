import { Module } from '@nestjs/common';
import { InvoiceItemService } from './invoice-item.service.js';
import { InvoiceItemController } from './invoice-item.controller.js';
import { TypeOrmModule } from '@nestjs/typeorm';
import { Treatment } from '../treatment/entities/treatment.entity.js';

@Module({
  imports: [
    TypeOrmModule.forFeature([Treatment]),
  ],
  controllers: [InvoiceItemController],
  providers: [InvoiceItemService],
  exports: [TypeOrmModule],
})
export class InvoiceItemModule { }
