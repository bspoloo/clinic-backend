import { Module } from '@nestjs/common';
import { SpecialtyService } from './specialty.service.js';
import { SpecialtyController } from './specialty.controller.js';
import { Specialty } from './entities/specialty.entity.js';
import { TypeOrmModule } from '@nestjs/typeorm';

@Module({
  imports: [
    TypeOrmModule.forFeature([Specialty]),
  ],
  controllers: [SpecialtyController],
  providers: [SpecialtyService],
  exports: [TypeOrmModule]
})
export class SpecialtyModule { }
