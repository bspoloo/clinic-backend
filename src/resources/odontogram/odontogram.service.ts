import { Injectable, NotFoundException } from '@nestjs/common';
import { InjectRepository } from '@nestjs/typeorm';
import { Repository } from 'typeorm';
import { Odontogram } from './entities/odontogram.entity.js';
import { OdontogramDetail } from '../odontogram-detail/entities/odontogram-detail.entity.js';
import { Patient } from '../patient/entities/patient.entity.js';
import { CreateOdontogramDetailDto } from '../odontogram-detail/dto/create-odontogram-detail.dto.js';

@Injectable()
export class OdontogramService {
  constructor(
    @InjectRepository(Odontogram)
    private readonly odontogramRepository: Repository<Odontogram>,
    @InjectRepository(OdontogramDetail)
    private readonly detailRepository: Repository<OdontogramDetail>,
    @InjectRepository(Patient)
    private readonly patientRepository: Repository<Patient>,
  ) { }

  async findByPatient(patientId: string): Promise<Odontogram> {
    const patient = await this.patientRepository.findOne({ where: { id: patientId } });
    if (!patient) {
      throw new NotFoundException(`Patient with id ${patientId} not found`);
    }

    let odontogram = await this.odontogramRepository.findOne({
      where: { patient: { id: patientId } },
      relations: {
        details: true,
      },
    });

    if (!odontogram) {
      odontogram = await this.odontogramRepository.save(
        this.odontogramRepository.create({ patient }),
      );
      odontogram.details = [];
    }
    return odontogram;
  }

  async addDetail(odontogramId: string, dto: CreateOdontogramDetailDto): Promise<OdontogramDetail> {
    const odontogram = await this.odontogramRepository.findOne({ where: { id: odontogramId } });
    if (!odontogram) {
      throw new NotFoundException(`Odontogram with id ${odontogramId} not found`);
    }

    const detail = this.detailRepository.create({ ...dto, odontogram });
    return this.detailRepository.save(detail);
  }
}