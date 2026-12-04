import { Controller, Get, Query } from '@nestjs/common';
import { ApiOperation, ApiQuery, ApiResponse, ApiTags } from '@nestjs/swagger';
import { FinancialTransactionService } from './financial-transaction.service.js';

@ApiTags('Finance')
@Controller('finance')
export class FinancialTransactionController {
  constructor(private readonly financeService: FinancialTransactionService) { }

  @Get('transactions')
  @ApiOperation({ summary: 'List all financial transactions' })
  @ApiResponse({ status: 200, description: 'List of transactions' })
  findAll() {
    return this.financeService.findAll();
  }

  @Get('report')
  @ApiOperation({ summary: 'Get income/expense balance in a date range' })
  @ApiQuery({ name: 'from', example: '2026-01-01' })
  @ApiQuery({ name: 'to', example: '2026-12-31' })
  @ApiResponse({ status: 200, description: 'Report returned' })
  @ApiResponse({ status: 400, description: 'Invalid date range' })
  report(@Query('from') from: string, @Query('to') to: string) {
    return this.financeService.report(from, to);
  }
}
