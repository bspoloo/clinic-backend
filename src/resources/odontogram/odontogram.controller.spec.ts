import { Test, TestingModule } from '@nestjs/testing';
import { OdontogramController } from './odontogram.controller.js';
import { OdontogramService } from './odontogram.service.js';

describe('OdontogramController', () => {
  let controller: OdontogramController;

  beforeEach(async () => {
    const module: TestingModule = await Test.createTestingModule({
      controllers: [OdontogramController],
      providers: [OdontogramService],
    }).compile();

    controller = module.get<OdontogramController>(OdontogramController);
  });

  it('should be defined', () => {
    expect(controller).toBeDefined();
  });
});
