import { ConflictException, Injectable, NotFoundException } from '@nestjs/common';
import { InjectRepository } from '@nestjs/typeorm';
import { Repository } from 'typeorm';
import { User } from './entities/user.entity.js';
import { Role } from '../role/entities/role.entity.js';
import { CreateUserDto } from './dto/create-user.dto.js';
import { UpdateUserDto } from './dto/update-user.dto.js';
import * as bcrypt from 'bcrypt';

@Injectable()
export class UserService {
  constructor(
    @InjectRepository(User)
    private readonly userRepository: Repository<User>,
    @InjectRepository(Role)
    private readonly roleRepository: Repository<Role>,
  ) { }

  async findAll(): Promise<User[]> {
    return this.userRepository.find({
      relations: {
        role: true,
      }
    });
  }

  async findOne(id: string): Promise<User> {
    const user = await this.userRepository.findOne({
      where: { id }, relations: {
        role: true,
      }
    });
    if (!user) {
      throw new NotFoundException(`User with id ${id} not found`);
    }
    return user;
  }

  async create(dto: CreateUserDto): Promise<User> {
    const existing = await this.userRepository.findOne({ where: { username: dto.username } });
    const saltRounds = 12;

    if (existing) {
      throw new ConflictException(`Username ${dto.username} is already taken`);
    }

    const role = await this.roleRepository.findOne({ where: { id: dto.roleId } });
    if (!role) {
      throw new NotFoundException(`Role with id ${dto.roleId} not found`);
    }

    const user = this.userRepository.create({
      username: dto.username,
      passwordHash: await bcrypt.hash(dto.password, saltRounds),
      status: dto.status,
      role,
    });

    return this.userRepository.save(user);
  }

  async update(id: string, dto: UpdateUserDto): Promise<User> {
    const user = await this.findOne(id);

    if (dto.username && dto.username !== user.username) {
      const existing = await this.userRepository.findOne({ where: { username: dto.username } });
      if (existing) {
        throw new ConflictException(`Username ${dto.username} is already taken`);
      }
      user.username = dto.username;
    }

    if (dto.password) {
      const saltRounds = 12;
      user.passwordHash = await bcrypt.hash(dto.password, saltRounds);
    }

    if (dto.status) {
      user.status = dto.status;
    }

    if (dto.roleId) {
      const role = await this.roleRepository.findOne({ where: { id: dto.roleId } });
      if (!role) {
        throw new NotFoundException(`Role with id ${dto.roleId} not found`);
      }
      user.role = role;
    }

    return this.userRepository.save(user);
  }

  async deactivate(id: string): Promise<User> {
    const user = await this.findOne(id);
    user.status = 'INACTIVE';
    return this.userRepository.save(user);
  }
}