import { Body, Controller, Get, Param, ParseUUIDPipe, Patch, Post } from '@nestjs/common';
import { ApiOperation, ApiResponse, ApiTags } from '@nestjs/swagger';
import { PharmacyProductService } from './pharmacy-product.service.js';
import { CreatePharmacyProductDto } from './dto/create-pharmacy-product.dto.js';
import { UpdateStockDto } from './dto/update-stock.dto.js';


@Controller('inventory')
export class PharmacyProductController {

  constructor(private readonly inventoryService: PharmacyProductService) { }

  @Get()
  @ApiOperation({ summary: 'List all pharmacy products' })
  @ApiResponse({ status: 200, description: 'List of products' })
  findAll() {
    return this.inventoryService.findAll();
  }

  @Get(':id')
  @ApiOperation({ summary: 'Get product by id' })
  @ApiResponse({ status: 200, description: 'Product found' })
  @ApiResponse({ status: 404, description: 'Product not found' })
  findOne(@Param('id', new ParseUUIDPipe()) id: string) {
    return this.inventoryService.findOne(id);
  }

  @Post()
  @ApiOperation({ summary: 'Create a pharmacy product' })
  @ApiResponse({ status: 201, description: 'Product created' })
  @ApiResponse({ status: 409, description: 'Product code already exists' })
  create(@Body() dto: CreatePharmacyProductDto) {
    return this.inventoryService.create(dto);
  }

  @Patch(':id/stock')
  @ApiOperation({ summary: 'Adjust product stock (positive or negative delta)' })
  @ApiResponse({ status: 200, description: 'Stock updated' })
  @ApiResponse({ status: 400, description: 'Insufficient stock' })
  @ApiResponse({ status: 404, description: 'Product not found' })
  updateStock(@Param('id', new ParseUUIDPipe()) id: string, @Body() dto: UpdateStockDto) {
    return this.inventoryService.updateStock(id, dto);
  }
}
