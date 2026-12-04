import { Test, TestingModule } from '@nestjs/testing';
import { PrescriptionDetailController } from './prescription-detail.controller.js';
import { PrescriptionDetailService } from './prescription-detail.service.js';

describe('PrescriptionDetailController', () => {
  let controller: PrescriptionDetailController;

  beforeEach(async () => {
    const module: TestingModule = await Test.createTestingModule({
      controllers: [PrescriptionDetailController],
      providers: [PrescriptionDetailService],
    }).compile();

    controller = module.get<PrescriptionDetailController>(PrescriptionDetailController);
  });

  it('should be defined', () => {
    expect(controller).toBeDefined();
  });
});
