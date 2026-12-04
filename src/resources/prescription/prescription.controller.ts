import { Body, Controller, Get, Param, ParseUUIDPipe, Post } from '@nestjs/common';
import { ApiOperation, ApiResponse, ApiTags } from '@nestjs/swagger';
import { PrescriptionService } from './prescription.service.js';
import { CreatePrescriptionDto } from './dto/create-prescription.dto.js';

@ApiTags('Prescriptions')
@Controller('prescriptions')
export class PrescriptionController {
  constructor(private readonly prescriptionsService: PrescriptionService) {}

  @Get('appointment/:appointmentId')
  @ApiOperation({ summary: 'List prescriptions for an appointment' })
  @ApiResponse({ status: 200, description: 'List of prescriptions' })
  findByAppointment(@Param('appointmentId', new ParseUUIDPipe()) appointmentId: string) {
    return this.prescriptionsService.findByAppointment(appointmentId);
  }

  @Post()
  @ApiOperation({ summary: 'Create a prescription (RN05: doctor must have active license)' })
  @ApiResponse({ status: 201, description: 'Prescription created' })
  @ApiResponse({ status: 400, description: 'Doctor without active license' })
  @ApiResponse({ status: 404, description: 'Appointment or product not found' })
  create(@Body() dto: CreatePrescriptionDto) {
    return this.prescriptionsService.create(dto);
  }
}