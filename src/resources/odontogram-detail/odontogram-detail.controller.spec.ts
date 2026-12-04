import { Test, TestingModule } from '@nestjs/testing';
import { OdontogramDetailController } from './odontogram-detail.controller.js';
import { OdontogramDetailService } from './odontogram-detail.service.js';

describe('OdontogramDetailController', () => {
  let controller: OdontogramDetailController;

  beforeEach(async () => {
    const module: TestingModule = await Test.createTestingModule({
      controllers: [OdontogramDetailController],
      providers: [OdontogramDetailService],
    }).compile();

    controller = module.get<OdontogramDetailController>(OdontogramDetailController);
  });

  it('should be defined', () => {
    expect(controller).toBeDefined();
  });
});
