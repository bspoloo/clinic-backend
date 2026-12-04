import { Controller, Get, Post, Body, Patch, Param, Delete } from '@nestjs/common';
import { OdontogramDetailService } from './odontogram-detail.service.js';
import { CreateOdontogramDetailDto } from './dto/create-odontogram-detail.dto.js';
import { UpdateOdontogramDetailDto } from './dto/update-odontogram-detail.dto.js';

@Controller('odontogram-detail')
export class OdontogramDetailController {
  constructor(private readonly odontogramDetailService: OdontogramDetailService) {}

  @Post()
  create(@Body() createOdontogramDetailDto: CreateOdontogramDetailDto) {
    return this.odontogramDetailService.create(createOdontogramDetailDto);
  }

  @Get()
  findAll() {
    return this.odontogramDetailService.findAll();
  }

  @Get(':id')
  findOne(@Param('id') id: string) {
    return this.odontogramDetailService.findOne(+id);
  }

  @Patch(':id')
  update(@Param('id') id: string, @Body() updateOdontogramDetailDto: UpdateOdontogramDetailDto) {
    return this.odontogramDetailService.update(+id, updateOdontogramDetailDto);
  }

  @Delete(':id')
  remove(@Param('id') id: string) {
    return this.odontogramDetailService.remove(+id);
  }
}
