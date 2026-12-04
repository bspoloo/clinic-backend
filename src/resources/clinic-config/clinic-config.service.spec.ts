import { Test, TestingModule } from '@nestjs/testing';
import { ClinicConfigService } from './clinic-config.service.js';

describe('ClinicConfigService', () => {
  let service: ClinicConfigService;

  beforeEach(async () => {
    const module: TestingModule = await Test.createTestingModule({
      providers: [ClinicConfigService],
    }).compile();

    service = module.get<ClinicConfigService>(ClinicConfigService);
  });

  it('should be defined', () => {
    expect(service).toBeDefined();
  });
});
