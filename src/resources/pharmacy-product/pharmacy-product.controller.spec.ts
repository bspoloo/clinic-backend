import { Test, TestingModule } from '@nestjs/testing';
import { PharmacyProductController } from './pharmacy-product.controller.js';
import { PharmacyProductService } from './pharmacy-product.service.js';

describe('PharmacyProductController', () => {
  let controller: PharmacyProductController;

  beforeEach(async () => {
    const module: TestingModule = await Test.createTestingModule({
      controllers: [PharmacyProductController],
      providers: [PharmacyProductService],
    }).compile();

    controller = module.get<PharmacyProductController>(PharmacyProductController);
  });

  it('should be defined', () => {
    expect(controller).toBeDefined();
  });
});
