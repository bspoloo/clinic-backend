import { ConflictException, Injectable, NotFoundException } from '@nestjs/common';
import { InjectRepository } from '@nestjs/typeorm';
import { Repository } from 'typeorm';
import { Patient } from './entities/patient.entity.js';
import { CreatePatientDto } from './dto/create-patient.dto.js';
import { UpdatePatientDto } from './dto/update-patient.dto.js';

@Injectable()
export class PatientService {
  constructor(
    @InjectRepository(Patient)
    private readonly patientRepository: Repository<Patient>,
  ) { }

  async findAll(): Promise<Patient[]> {
    return this.patientRepository.find();
  }

  async findOne(id: string): Promise<Patient> {
    const patient = await this.patientRepository.findOne({ where: { id } });
    if (!patient) {
      throw new NotFoundException(`Patient with id ${id} not found`);
    }
    return patient;
  }

  async create(dto: CreatePatientDto): Promise<Patient> {
    const existing = await this.patientRepository.findOne({ where: { documentId: dto.documentId } });
    if (existing) {
      throw new ConflictException(`Patient with document ${dto.documentId} already exists`);
    }
    const patient = this.patientRepository.create({
      ...dto,
      birthDate: new Date(dto.birthDate),
    });
    return this.patientRepository.save(patient);
  }

  async update(id: string, dto: UpdatePatientDto): Promise<Patient> {
    const patient = await this.findOne(id);

    if (dto.documentId && dto.documentId !== patient.documentId) {
      const existing = await this.patientRepository.findOne({ where: { documentId: dto.documentId } });
      if (existing) {
        throw new ConflictException(`Patient with document ${dto.documentId} already exists`);
      }
    }

    Object.assign(patient, dto);
    if (dto.birthDate) {
      patient.birthDate = new Date(dto.birthDate);
    }
    return this.patientRepository.save(patient);
  }

  async remove(id: string): Promise<void> {
    const patient = await this.findOne(id);
    await this.patientRepository.softRemove(patient);
  }
}