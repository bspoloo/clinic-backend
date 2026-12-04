import { Controller, Get, Post, Body, Patch, Param, Delete } from '@nestjs/common';
import { PrescriptionDetailService } from './prescription-detail.service.js';
import { CreatePrescriptionDetailDto } from './dto/create-prescription-detail.dto.js';
import { UpdatePrescriptionDetailDto } from './dto/update-prescription-detail.dto.js';

@Controller('prescription-detail')
export class PrescriptionDetailController {
  constructor(private readonly prescriptionDetailService: PrescriptionDetailService) {}

  @Post()
  create(@Body() createPrescriptionDetailDto: CreatePrescriptionDetailDto) {
    return this.prescriptionDetailService.create(createPrescriptionDetailDto);
  }

  @Get()
  findAll() {
    return this.prescriptionDetailService.findAll();
  }

  @Get(':id')
  findOne(@Param('id') id: string) {
    return this.prescriptionDetailService.findOne(+id);
  }

  @Patch(':id')
  update(@Param('id') id: string, @Body() updatePrescriptionDetailDto: UpdatePrescriptionDetailDto) {
    return this.prescriptionDetailService.update(+id, updatePrescriptionDetailDto);
  }

  @Delete(':id')
  remove(@Param('id') id: string) {
    return this.prescriptionDetailService.remove(+id);
  }
}
