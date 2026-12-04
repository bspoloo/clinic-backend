import { Body, Controller, Delete, Get, Param, ParseUUIDPipe, Patch, Post } from '@nestjs/common';
import { ApiOperation, ApiResponse, ApiTags } from '@nestjs/swagger';
import { DoctorService } from './doctor.service.js';
import { DoctorResponseDto } from './dto/doctor-response.dto.js';
import { CreateDoctorDto } from './dto/create-doctor.dto.js';
import { UpdateDoctorDto } from './dto/update-doctor.dto.js';

@ApiTags('Doctors')
@Controller('doctors')
export class DoctorController {
  constructor(private readonly doctorsService: DoctorService) { }

  @Get()
  @ApiOperation({ summary: 'List all doctors' })
  @ApiResponse({ status: 200, type: [DoctorResponseDto] })
  findAll() {
    return this.doctorsService.findAll();
  }

  @Get(':id')
  @ApiOperation({ summary: 'Get doctor by id' })
  @ApiResponse({ status: 200, type: DoctorResponseDto })
  @ApiResponse({ status: 404, description: 'Doctor not found' })
  findOne(@Param('id', new ParseUUIDPipe()) id: string) {
    return this.doctorsService.findOne(id);
  }

  @Post()
  @ApiOperation({ summary: 'Create a doctor' })
  @ApiResponse({ status: 201, type: DoctorResponseDto })
  @ApiResponse({ status: 409, description: 'License already registered' })
  @ApiResponse({ status: 404, description: 'Specialty not found' })
  create(@Body() dto: CreateDoctorDto) {
    return this.doctorsService.create(dto);
  }

  @Patch(':id')
  @ApiOperation({ summary: 'Update a doctor' })
  @ApiResponse({ status: 200, type: DoctorResponseDto })
  @ApiResponse({ status: 404, description: 'Doctor or specialty not found' })
  @ApiResponse({ status: 409, description: 'License already registered' })
  update(@Param('id', new ParseUUIDPipe()) id: string, @Body() dto: UpdateDoctorDto) {
    return this.doctorsService.update(id, dto);
  }

  @Delete(':id')
  @ApiOperation({ summary: 'Deactivate a doctor' })
  @ApiResponse({ status: 200, type: DoctorResponseDto })
  @ApiResponse({ status: 404, description: 'Doctor not found' })
  deactivate(@Param('id', new ParseUUIDPipe()) id: string) {
    return this.doctorsService.deactivate(id);
  }
}