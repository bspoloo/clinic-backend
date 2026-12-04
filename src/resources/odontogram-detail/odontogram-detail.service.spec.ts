import { Test, TestingModule } from '@nestjs/testing';
import { OdontogramDetailService } from './odontogram-detail.service.js';

describe('OdontogramDetailService', () => {
  let service: OdontogramDetailService;

  beforeEach(async () => {
    const module: TestingModule = await Test.createTestingModule({
      providers: [OdontogramDetailService],
    }).compile();

    service = module.get<OdontogramDetailService>(OdontogramDetailService);
  });

  it('should be defined', () => {
    expect(service).toBeDefined();
  });
});
