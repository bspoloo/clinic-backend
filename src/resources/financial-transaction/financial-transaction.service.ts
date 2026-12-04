import { BadRequestException, Injectable } from '@nestjs/common';
import { CreateFinancialTransactionDto } from './dto/create-financial-transaction.dto.js';
import { UpdateFinancialTransactionDto } from './dto/update-financial-transaction.dto.js';
import { InjectRepository } from '@nestjs/typeorm';
import { FinancialTransaction } from './entities/financial-transaction.entity.js';
import { Between, Repository } from 'typeorm';

@Injectable()
export class FinancialTransactionService {
  constructor(
    @InjectRepository(FinancialTransaction)
    private readonly transactionRepository: Repository<FinancialTransaction>,
  ) { }

  async findAll(): Promise<FinancialTransaction[]> {
    return this.transactionRepository.find();
  }

  async report(from: string, to: string): Promise<{ income: number; expense: number; balance: number }> {
    const fromDate = new Date(from);
    const toDate = new Date(to);

    if (isNaN(fromDate.getTime()) || isNaN(toDate.getTime())) {
      throw new BadRequestException('Invalid from/to date format');
    }
    if (fromDate > toDate) {
      throw new BadRequestException('"from" date must be earlier than "to" date');
    }

    const transactions = await this.transactionRepository.find({
      where: { date: Between(fromDate, toDate) },
    });

    const income = transactions
      .filter((t) => t.type === 'INCOME')
      .reduce((acc, t) => acc + Number(t.amount), 0);
    const expense = transactions
      .filter((t) => t.type === 'EXPENSE')
      .reduce((acc, t) => acc + Number(t.amount), 0);

    return { income, expense, balance: income - expense };
  }
}
