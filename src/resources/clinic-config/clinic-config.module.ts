import { Module } from '@nestjs/common';
import { ClinicConfigService } from './clinic-config.service.js';
import { ClinicConfigController } from './clinic-config.controller.js';
import { TypeOrmModule } from '@nestjs/typeorm';
import { ClinicConfig } from './entities/clinic-config.entity.js';

@Module({
  imports: [
    TypeOrmModule.forFeature([ClinicConfig])
  ],
  controllers: [ClinicConfigController],
  providers: [ClinicConfigService],
  exports:[
    TypeOrmModule
  ]
})
export class ClinicConfigModule {}
