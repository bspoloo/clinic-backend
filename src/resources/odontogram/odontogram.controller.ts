import { Body, Controller, Get, Param, ParseUUIDPipe, Post } from '@nestjs/common';
import { ApiOperation, ApiResponse, ApiTags } from '@nestjs/swagger';
import { OdontogramService } from './odontogram.service.js';
import { CreateOdontogramDetailDto } from '../odontogram-detail/dto/create-odontogram-detail.dto.js';

@ApiTags('Odontogram')
@Controller('odontogram')
export class OdontogramController {
  constructor(private readonly odontogramService: OdontogramService) {}

  @Get('patient/:patientId')
  @ApiOperation({ summary: 'Get or auto-create the odontogram of a patient' })
  @ApiResponse({ status: 200, description: 'Odontogram with details' })
  @ApiResponse({ status: 404, description: 'Patient not found' })
  findByPatient(@Param('patientId', new ParseUUIDPipe()) patientId: string) {
    return this.odontogramService.findByPatient(patientId);
  }

  @Post(':odontogramId/details')
  @ApiOperation({ summary: 'Add a diagnostic detail to an odontogram' })
  @ApiResponse({ status: 201, description: 'Detail created' })
  @ApiResponse({ status: 404, description: 'Odontogram not found' })
  addDetail(
    @Param('odontogramId', new ParseUUIDPipe()) odontogramId: string,
    @Body() dto: CreateOdontogramDetailDto,
  ) {
    return this.odontogramService.addDetail(odontogramId, dto);
  }
}