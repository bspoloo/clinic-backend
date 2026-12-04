import { ConflictException, Injectable, NotFoundException } from '@nestjs/common';
import { InjectRepository } from '@nestjs/typeorm';
import { In, Repository } from 'typeorm';
import { Role } from './entities/role.entity.js';
import { Permission } from '../permission/entities/permission.entity.js';
import { RolePermission } from '../role-permission/entities/role-permission.entity.js';
import { CreateRoleDto } from './dto/create-role.dto.js';
import { UpdateRoleDto } from './dto/update-role.dto.js';
import { AssignPermissionsDto } from '../role-permission/dto/assign-permissions.dto.js';


@Injectable()
export class RoleService {
  constructor(
    @InjectRepository(Role)
    private readonly roleRepository: Repository<Role>,
    @InjectRepository(Permission)
    private readonly permissionRepository: Repository<Permission>,
    @InjectRepository(RolePermission)
    private readonly rolePermissionRepository: Repository<RolePermission>,
  ) { }

  async findAll(): Promise<Role[]> {
    return this.roleRepository.find({
      relations: {
        rolePermissions: {
          permission: true,
        }
      }
    });
  }

  async findOne(id: string): Promise<Role> {
    const role = await this.roleRepository.findOne({
      where: { id },
      relations: {
        rolePermissions: {
          permission: true,
        }
      },
    });
    if (!role) {
      throw new NotFoundException(`Role with id ${id} not found`);
    }
    return role;
  }

  async create(dto: CreateRoleDto): Promise<Role> {
    const existing = await this.roleRepository.findOne({ where: { name: dto.name } });
    if (existing) {
      throw new ConflictException(`Role ${dto.name} already exists`);
    }
    return this.roleRepository.save(this.roleRepository.create(dto));
  }

  async update(id: string, dto: UpdateRoleDto): Promise<Role> {
    const role = await this.findOne(id);

    if (dto.name && dto.name !== role.name) {
      const existing = await this.roleRepository.findOne({ where: { name: dto.name } });
      if (existing) {
        throw new ConflictException(`Role ${dto.name} already exists`);
      }
    }

    Object.assign(role, dto);
    return this.roleRepository.save(role);
  }

  async assignPermissions(roleId: string, dto: AssignPermissionsDto): Promise<Role> {
    const role = await this.findOne(roleId);

    const permissions = await this.permissionRepository.find({
      where: {
        id: In(dto.permissionIds)
      }
    });
    
    if (permissions.length !== dto.permissionIds.length) {
      throw new NotFoundException('One or more permissions were not found');
    }

    await this.rolePermissionRepository.delete({ role: { id: roleId } });
    await this.rolePermissionRepository.save(
      permissions.map((p) =>
        this.rolePermissionRepository.create({ role, permission: p }),
      ),
    );

    return this.findOne(roleId);
  }
}