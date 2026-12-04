import { Module } from '@nestjs/common';
import { FinancialTransactionService } from './financial-transaction.service.js';
import { FinancialTransactionController } from './financial-transaction.controller.js';
import { TypeOrmModule } from '@nestjs/typeorm';
import { FinancialTransaction } from './entities/financial-transaction.entity.js';

@Module({
  imports:[
    TypeOrmModule.forFeature([FinancialTransaction])
  ],
  controllers: [FinancialTransactionController],
  providers: [FinancialTransactionService],
  exports: [TypeOrmModule]
})
export class FinancialTransactionModule {}
