import { Test, TestingModule } from '@nestjs/testing';
import { PrescriptionDetailService } from './prescription-detail.service.js';

describe('PrescriptionDetailService', () => {
  let service: PrescriptionDetailService;

  beforeEach(async () => {
    const module: TestingModule = await Test.createTestingModule({
      providers: [PrescriptionDetailService],
    }).compile();

    service = module.get<PrescriptionDetailService>(PrescriptionDetailService);
  });

  it('should be defined', () => {
    expect(service).toBeDefined();
  });
});
