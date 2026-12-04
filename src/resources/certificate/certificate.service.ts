import { BadRequestException, Injectable, NotFoundException } from '@nestjs/common';
import { InjectRepository } from '@nestjs/typeorm';
import { Repository } from 'typeorm';
import { Certificate } from './entities/certificate.entity.js';
import { Appointment } from '../appointment/entities/appointment.entity.js';
import { CreateCertificateDto } from './dto/create-certificate.dto.js';

@Injectable()
export class CertificateService {
  constructor(
    @InjectRepository(Certificate)
    private readonly certificateRepository: Repository<Certificate>,
    @InjectRepository(Appointment)
    private readonly appointmentRepository: Repository<Appointment>,
  ) { }

  async findAll(): Promise<Certificate[]> {
    return this.certificateRepository.find({
      relations: {
        appointment: true,
      }
    });
  }

  async findOne(id: string): Promise<Certificate> {
    const certificate = await this.certificateRepository.findOne({
      where: { id },
      relations: {
        appointment: true,
      },
    });
    if (!certificate) {
      throw new NotFoundException(`Certificate with id ${id} not found`);
    }
    return certificate;
  }

  async create(dto: CreateCertificateDto): Promise<Certificate> {
    const appointment = await this.appointmentRepository.findOne({
      where: { id: dto.appointmentId },
      relations: {
        doctor: true
      },
    });
    if (!appointment) {
      throw new NotFoundException(`Appointment with id ${dto.appointmentId} not found`);
    }

    if (!appointment.doctor || appointment.doctor.activeLicense !== 1) {
      throw new BadRequestException('Doctor does not have an active license to issue certificates');
    }

    if (dto.type === 'MEDICAL_REST' && (dto.restDays === undefined || dto.restDays === null)) {
      throw new BadRequestException('restDays is required for MEDICAL_REST certificates');
    }

    const certificate = this.certificateRepository.create({
      type: dto.type,
      restDays: dto.restDays ?? null,
      description: dto.description ?? null,
      appointment,
    });
    return this.certificateRepository.save(certificate);
  }
}