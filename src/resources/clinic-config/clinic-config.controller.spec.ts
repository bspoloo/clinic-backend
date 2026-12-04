import { Test, TestingModule } from '@nestjs/testing';
import { ClinicConfigController } from './clinic-config.controller.js';
import { ClinicConfigService } from './clinic-config.service.js';

describe('ClinicConfigController', () => {
  let controller: ClinicConfigController;

  beforeEach(async () => {
    const module: TestingModule = await Test.createTestingModule({
      controllers: [ClinicConfigController],
      providers: [ClinicConfigService],
    }).compile();

    controller = module.get<ClinicConfigController>(ClinicConfigController);
  });

  it('should be defined', () => {
    expect(controller).toBeDefined();
  });
});
