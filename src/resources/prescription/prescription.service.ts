import { BadRequestException, Injectable, NotFoundException } from '@nestjs/common';
import { InjectRepository } from '@nestjs/typeorm';
import { In, Repository } from 'typeorm';
import { Prescription } from './entities/prescription.entity.js';
import { PrescriptionDetail } from '../prescription-detail/entities/prescription-detail.entity.js';
import { Appointment } from '../appointment/entities/appointment.entity.js';
import { PharmacyProduct } from '../pharmacy-product/entities/pharmacy-product.entity.js';
import { CreatePrescriptionDto } from './dto/create-prescription.dto.js';
import { Doctor } from '../doctor/entities/doctor.entity.js';

@Injectable()
export class PrescriptionService {
  constructor(
    @InjectRepository(Prescription)
    private readonly prescriptionRepository: Repository<Prescription>,
    @InjectRepository(PrescriptionDetail)
    private readonly detailRepository: Repository<PrescriptionDetail>,
    @InjectRepository(Appointment)
    private readonly appointmentRepository: Repository<Appointment>,
    @InjectRepository(PharmacyProduct)
    private readonly productRepository: Repository<PharmacyProduct>,
  ) { }

  async findByAppointment(appointmentId: string): Promise<Prescription[]> {
    return this.prescriptionRepository.find({
      where: { appointment: { id: appointmentId } },
      relations: {
        details: {
          product: true,
        }
      },
    });
  }

  async create(dto: CreatePrescriptionDto): Promise<Prescription> {
    const appointment = await this.appointmentRepository.findOne({
      where: { id: dto.appointmentId },
      relations: {
        doctor: {
          specialty: true,
        }
      },
    });
    if (!appointment) {
      throw new NotFoundException(`Appointment with id ${dto.appointmentId} not found`);
    }

    const doctor: Doctor = appointment.doctor;
    if (!doctor || doctor.activeLicense !== 1) {
      throw new BadRequestException('Doctor does not have an active license to issue prescriptions');
    }

    const productIds = dto.details.map((d) => d.productId);
    const products = await this.productRepository.find({
      where: {
        id: In(productIds),
      }
    });
    if (products.length !== productIds.length) {
      throw new NotFoundException('One or more products were not found');
    }

    const prescription = this.prescriptionRepository.create({
      instructions: dto.instructions ?? null,
      appointment,
      details: dto.details.map((d) =>
        this.detailRepository.create({
          dosage: d.dosage,
          frequency: d.frequency,
          duration: d.duration,
          product: products.find((p) => p.id === d.productId),
        }),
      ),
    });

    return this.prescriptionRepository.save(prescription);
  }
}