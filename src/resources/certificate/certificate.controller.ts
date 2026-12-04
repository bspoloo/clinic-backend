import { Body, Controller, Get, Param, ParseUUIDPipe, Post } from '@nestjs/common';
import { ApiOperation, ApiResponse, ApiTags } from '@nestjs/swagger';
import { CertificateService } from './certificate.service.js';
import { CreateCertificateDto } from './dto/create-certificate.dto.js';

@ApiTags('Certificates')
@Controller('certificates')
export class CertificateController {
  constructor(private readonly certificatesService: CertificateService) {}

  @Get()
  @ApiOperation({ summary: 'List all certificates' })
  @ApiResponse({ status: 200, description: 'List of certificates' })
  findAll() {
    return this.certificatesService.findAll();
  }

  @Get(':id')
  @ApiOperation({ summary: 'Get certificate by id' })
  @ApiResponse({ status: 200, description: 'Certificate found' })
  @ApiResponse({ status: 404, description: 'Certificate not found' })
  findOne(@Param('id', new ParseUUIDPipe()) id: string) {
    return this.certificatesService.findOne(id);
  }

  @Post()
  @ApiOperation({ summary: 'Create a certificate (RN05: doctor must have active license)' })
  @ApiResponse({ status: 201, description: 'Certificate created' })
  @ApiResponse({ status: 400, description: 'Invalid data or inactive license' })
  @ApiResponse({ status: 404, description: 'Appointment not found' })
  create(@Body() dto: CreateCertificateDto) {
    return this.certificatesService.create(dto);
  }
}