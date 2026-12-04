import { ConflictException, Injectable, NotFoundException } from '@nestjs/common';
import { InjectRepository } from '@nestjs/typeorm';
import { Repository } from 'typeorm';
import { Doctor } from './entities/doctor.entity.js';
import { Specialty } from '../specialty/entities/specialty.entity.js';
import { CreateDoctorDto } from './dto/create-doctor.dto.js';
import { UpdateDoctorDto } from './dto/update-doctor.dto.js';

@Injectable()
export class DoctorService {
  constructor(
    @InjectRepository(Doctor)
    private readonly doctorRepository: Repository<Doctor>,
    @InjectRepository(Specialty)
    private readonly specialtyRepository: Repository<Specialty>,
  ) { }

  async findAll(): Promise<Doctor[]> {
    return this.doctorRepository.find({
      relations: {
        specialty: true,
      }
    });
  }

  async findOne(id: string): Promise<Doctor> {
    const doctor = await this.doctorRepository.findOne({
      where: { id },
      relations: {
        specialty: true,
      },
    });
    if (!doctor) {
      throw new NotFoundException(`Doctor with id ${id} not found`);
    }
    return doctor;
  }

  async create(dto: CreateDoctorDto): Promise<Doctor> {
    const existing = await this.doctorRepository.findOne({ where: { licenseNumber: dto.licenseNumber } });
    if (existing) {
      throw new ConflictException(`Doctor with license ${dto.licenseNumber} already exists`);
    }

    const specialty = await this.specialtyRepository.findOne({ where: { id: dto.specialtyId } });
    if (!specialty) {
      throw new NotFoundException(`Specialty with id ${dto.specialtyId} not found`);
    }

    const doctor = this.doctorRepository.create({
      licenseNumber: dto.licenseNumber,
      firstName: dto.firstName,
      lastName: dto.lastName,
      phone: dto.phone ?? null,
      email: dto.email ?? null,
      specialty,
    });
    return this.doctorRepository.save(doctor);
  }

  async update(id: string, dto: UpdateDoctorDto): Promise<Doctor> {
    const doctor = await this.findOne(id);

    if (dto.licenseNumber && dto.licenseNumber !== doctor.licenseNumber) {
      const existing = await this.doctorRepository.findOne({ where: { licenseNumber: dto.licenseNumber } });
      if (existing) {
        throw new ConflictException(`Doctor with license ${dto.licenseNumber} already exists`);
      }
    }

    if (dto.specialtyId) {
      const specialty = await this.specialtyRepository.findOne({ where: { id: dto.specialtyId } });
      if (!specialty) {
        throw new NotFoundException(`Specialty with id ${dto.specialtyId} not found`);
      }
      doctor.specialty = specialty;
    }

    const { specialtyId, ...rest } = dto;
    Object.assign(doctor, rest);
    return this.doctorRepository.save(doctor);
  }

  async deactivate(id: string): Promise<Doctor> {
    const doctor = await this.findOne(id);
    doctor.activeLicense = 0;
    return this.doctorRepository.save(doctor);
  }
}