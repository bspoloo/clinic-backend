import { ConflictException, Injectable, NotFoundException } from '@nestjs/common';
import { InjectRepository } from '@nestjs/typeorm';
import { Not, Repository } from 'typeorm';
import { Appointment } from './entities/appointment.entity.js';
import { Doctor } from '../doctor/entities/doctor.entity.js';
import { Patient } from '../patient/entities/patient.entity.js';
import { CreateAppointmentDto } from './dto/create-appointment.dto.js';
import { UpdateAppointmentStatusDto } from './dto/update-appointment.dto.js';

@Injectable()
export class AppointmentService {
  constructor(
    @InjectRepository(Appointment)
    private readonly appointmentRepository: Repository<Appointment>,
    @InjectRepository(Doctor)
    private readonly doctorRepository: Repository<Doctor>,
    @InjectRepository(Patient)
    private readonly patientRepository: Repository<Patient>,
  ) { }

  async findAll(): Promise<Appointment[]> {
    return this.appointmentRepository.find({
      relations: {
        doctor: true,
        patient: true,
      }
    });
  }

  async findOne(id: string): Promise<Appointment> {
    const appointment = await this.appointmentRepository.findOne({
      where: { id },
      relations: {
        doctor: true,
        patient: true,
      },
    });
    if (!appointment) {
      throw new NotFoundException(`Appointment with id ${id} not found`);
    }
    return appointment;
  }

  async create(dto: CreateAppointmentDto): Promise<Appointment> {
    const doctor = await this.doctorRepository.findOne({ where: { id: dto.doctorId } });
    if (!doctor) {
      throw new NotFoundException(`Doctor with id ${dto.doctorId} not found`);
    }

    const patient = await this.patientRepository.findOne({ where: { id: dto.patientId } });
    if (!patient) {
      throw new NotFoundException(`Patient with id ${dto.patientId} not found`);
    }

    const date = new Date(dto.date);

    const doctorConflict = await this.appointmentRepository.findOne({
      where: {
        doctor: { id: dto.doctorId },
        date,
        time: dto.time,
        status: Not('CANCELLED' as any),
      },
    });
    if (doctorConflict) {
      throw new ConflictException('Doctor already has an appointment at this time');
    }

    const patientConflict = await this.appointmentRepository.findOne({
      where: {
        patient: { id: dto.patientId },
        date,
        time: dto.time,
        status: Not('CANCELLED' as any),
      },
    });
    if (patientConflict) {
      throw new ConflictException('Patient already has an appointment at this time');
    }

    const appointment = this.appointmentRepository.create({
      date,
      time: dto.time,
      reason: dto.reason ?? null,
      doctor,
      patient,
    });
    return this.appointmentRepository.save(appointment);
  }

  async updateStatus(id: string, dto: UpdateAppointmentStatusDto): Promise<Appointment> {
    const appointment = await this.findOne(id);
    appointment.status = dto.status;
    return this.appointmentRepository.save(appointment);
  }
}