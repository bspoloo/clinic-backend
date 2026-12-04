import { Injectable } from '@nestjs/common';
import { CreatePrescriptionDetailDto } from './dto/create-prescription-detail.dto.js';
import { UpdatePrescriptionDetailDto } from './dto/update-prescription-detail.dto.js';

@Injectable()
export class PrescriptionDetailService {
  create(createPrescriptionDetailDto: CreatePrescriptionDetailDto) {
    return 'This action adds a new prescriptionDetail';
  }

  findAll() {
    return `This action returns all prescriptionDetail`;
  }

  findOne(id: number) {
    return `This action returns a #${id} prescriptionDetail`;
  }

  update(id: number, updatePrescriptionDetailDto: UpdatePrescriptionDetailDto) {
    return `This action updates a #${id} prescriptionDetail`;
  }

  remove(id: number) {
    return `This action removes a #${id} prescriptionDetail`;
  }
}
