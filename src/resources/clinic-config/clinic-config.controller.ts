import { Body, Controller, Get, Put } from '@nestjs/common';
import { ApiOperation, ApiResponse, ApiTags } from '@nestjs/swagger';
import { ClinicConfigService } from './clinic-config.service.js';
import { ClinicConfigResponseDto } from './dto/clinic-config-response.dto.js';
import { UpdateClinicConfigDto } from './dto/update-clinic-config.dto.js';

@ApiTags('Clinic Config')
@Controller('clinic-config')
export class ClinicConfigController {
  constructor(private readonly clinicConfigService: ClinicConfigService) { }

  @Get()
  @ApiOperation({ summary: 'Get clinic configuration' })
  @ApiResponse({ status: 200, type: ClinicConfigResponseDto })
  @ApiResponse({ status: 404, description: 'Clinic configuration not found' })
  find() {
    return this.clinicConfigService.find();
  }

  @Put()
  @ApiOperation({ summary: 'Create or update clinic configuration' })
  @ApiResponse({ status: 200, type: ClinicConfigResponseDto })
  upsert(@Body() dto: UpdateClinicConfigDto) {
    return this.clinicConfigService.upsert(dto);
  }
}