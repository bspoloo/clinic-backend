import { Injectable, NotFoundException } from '@nestjs/common';
import { InjectRepository } from '@nestjs/typeorm';
import { Repository } from 'typeorm';
import { ClinicConfig } from './entities/clinic-config.entity.js';
import { UpdateClinicConfigDto } from './dto/update-clinic-config.dto.js';

@Injectable()
export class ClinicConfigService {
  constructor(
    @InjectRepository(ClinicConfig)
    private readonly configRepository: Repository<ClinicConfig>,
  ) { }

  async find(): Promise<ClinicConfig> {
    const config = await this.configRepository.find({ take: 1 });
    if (!config.length) {
      throw new NotFoundException('Clinic configuration has not been set up yet');
    }
    return config[0];
  }

  async upsert(dto: UpdateClinicConfigDto): Promise<ClinicConfig> {
    const existing = await this.configRepository.find({ take: 1 });
    if (existing.length) {
      Object.assign(existing[0], dto);
      return this.configRepository.save(existing[0]);
    }
    return this.configRepository.save(this.configRepository.create(dto));
  }
}