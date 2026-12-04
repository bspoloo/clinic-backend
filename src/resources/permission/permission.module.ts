import { Module } from '@nestjs/common';
import { PermissionService } from './permission.service.js';
import { PermissionController } from './permission.controller.js';
import { TypeOrmModule } from '@nestjs/typeorm';
import { Permission } from './entities/permission.entity.js';
import { RolePermission } from '../role-permission/entities/role-permission.entity.js';

@Module({
  imports: [
    TypeOrmModule.forFeature([
      Permission,
      RolePermission,
    ])
  ],
  controllers: [PermissionController],
  providers: [PermissionService],
})
export class PermissionModule {}
