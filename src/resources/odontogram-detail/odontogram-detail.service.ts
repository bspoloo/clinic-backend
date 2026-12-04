import { Injectable } from '@nestjs/common';
import { CreateOdontogramDetailDto } from './dto/create-odontogram-detail.dto.js';
import { UpdateOdontogramDetailDto } from './dto/update-odontogram-detail.dto.js';

@Injectable()
export class OdontogramDetailService {
  create(createOdontogramDetailDto: CreateOdontogramDetailDto) {
    return 'This action adds a new odontogramDetail';
  }

  findAll() {
    return `This action returns all odontogramDetail`;
  }

  findOne(id: number) {
    return `This action returns a #${id} odontogramDetail`;
  }

  update(id: number, updateOdontogramDetailDto: UpdateOdontogramDetailDto) {
    return `This action updates a #${id} odontogramDetail`;
  }

  remove(id: number) {
    return `This action removes a #${id} odontogramDetail`;
  }
}
