import { Body, Controller, Get, Param, ParseUUIDPipe, Patch, Post } from '@nestjs/common';
import { ApiOperation, ApiResponse, ApiTags } from '@nestjs/swagger';
import { InvoiceService } from './invoice.service.js';
import { InvoiceResponseDto } from './dto/invoice-response.dto.js';
import { CreateInvoiceDto } from './dto/create-invoice.dto.js';

@ApiTags('Invoices')
@Controller('invoices')
export class InvoiceController {
  constructor(private readonly invoicesService: InvoiceService) {}

  @Get()
  @ApiOperation({ summary: 'List all invoices' })
  @ApiResponse({ status: 200, type: [InvoiceResponseDto] })
  findAll() {
    return this.invoicesService.findAll();
  }

  @Get(':id')
  @ApiOperation({ summary: 'Get invoice by id' })
  @ApiResponse({ status: 200, type: InvoiceResponseDto })
  @ApiResponse({ status: 404, description: 'Invoice not found' })
  findOne(@Param('id', new ParseUUIDPipe()) id: string) {
    return this.invoicesService.findOne(id);
  }

  @Post()
  @ApiOperation({
    summary: 'Create invoice (RN04/RN06: atomic stock discount and INCOME transaction)',
  })
  @ApiResponse({ status: 201, type: InvoiceResponseDto })
  @ApiResponse({ status: 400, description: 'Insufficient stock or invalid item' })
  @ApiResponse({ status: 404, description: 'Patient, appointment, treatment or product not found' })
  @ApiResponse({ status: 409, description: 'Invoice number already exists' })
  create(@Body() dto: CreateInvoiceDto) {
    return this.invoicesService.create(dto);
  }

  @Patch(':id/cancel')
  @ApiOperation({
    summary: 'Cancel invoice (RN10: restores stock and writes EXPENSE transaction)',
  })
  @ApiResponse({ status: 200, type: InvoiceResponseDto })
  @ApiResponse({ status: 400, description: 'Invoice already cancelled' })
  @ApiResponse({ status: 404, description: 'Invoice not found' })
  cancel(@Param('id', new ParseUUIDPipe()) id: string) {
    return this.invoicesService.cancel(id);
  }
}