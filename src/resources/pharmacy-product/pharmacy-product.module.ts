import { Module } from '@nestjs/common';
import { PharmacyProductService } from './pharmacy-product.service.js';
import { PharmacyProductController } from './pharmacy-product.controller.js';
import { TypeOrmModule } from '@nestjs/typeorm';
import { PharmacyProduct } from './entities/pharmacy-product.entity.js';

@Module({
  imports: [
    TypeOrmModule.forFeature([
      PharmacyProduct
    ])
  ],
  controllers: [PharmacyProductController],
  providers: [PharmacyProductService],
  exports: [TypeOrmModule]
})
export class PharmacyProductModule {}
