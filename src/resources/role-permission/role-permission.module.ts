import { Module } from '@nestjs/common';
import { RolePermissionService } from './role-permission.service.js';
import { RolePermissionController } from './role-permission.controller.js';
import { TypeOrmModule } from '@nestjs/typeorm';
import { RolePermission } from './entities/role-permission.entity.js';
import { Role } from '../role/entities/role.entity.js';
import { Permission } from '../permission/entities/permission.entity.js';

@Module({
  imports: [
    TypeOrmModule.forFeature([
      Permission,
      Role
    ])
  ],
  controllers: [RolePermissionController],
  providers: [RolePermissionService],
  exports: [
    TypeOrmModule
  ]
})
export class RolePermissionModule {}
