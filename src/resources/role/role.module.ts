import { Module } from '@nestjs/common';
import { RoleService } from './role.service.js';
import { RoleController } from './role.controller.js';
import { TypeOrmModule } from '@nestjs/typeorm';
import { Role } from './entities/role.entity.js';
import { RolePermission } from '../role-permission/entities/role-permission.entity.js';
import { Permission } from '../permission/entities/permission.entity.js';

@Module({
  imports: [
    TypeOrmModule.forFeature([
      Role,
      Permission,
      RolePermission
    ])
  ],
  controllers: [RoleController],
  providers: [RoleService],
  exports: [
    TypeOrmModule
  ]
})
export class RoleModule {}
