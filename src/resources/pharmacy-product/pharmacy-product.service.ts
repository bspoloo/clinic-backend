import { BadRequestException, ConflictException, Injectable, NotFoundException } from '@nestjs/common';
import { InjectRepository } from '@nestjs/typeorm';
import { Repository } from 'typeorm';
import { PharmacyProduct } from './entities/pharmacy-product.entity.js';
import { CreatePharmacyProductDto } from './dto/create-pharmacy-product.dto.js';
import { UpdateStockDto } from './dto/update-stock.dto.js';

@Injectable()
export class PharmacyProductService {
  constructor(
    @InjectRepository(PharmacyProduct)
    private readonly productRepository: Repository<PharmacyProduct>,
  ) { }

  async findAll(): Promise<PharmacyProduct[]> {
    return this.productRepository.find();
  }

  async findOne(id: string): Promise<PharmacyProduct> {
    const product = await this.productRepository.findOne({ where: { id } });
    if (!product) {
      throw new NotFoundException(`Product with id ${id} not found`);
    }
    return product;
  }

  async create(dto: CreatePharmacyProductDto): Promise<PharmacyProduct> {
    const existing = await this.productRepository.findOne({ where: { code: dto.code } });
    if (existing) {
      throw new ConflictException(`Product with code ${dto.code} already exists`);
    }

    const product = this.productRepository.create({
      ...dto,
      expirationDate: dto.expirationDate ? new Date(dto.expirationDate) : null,
    });
    return this.productRepository.save(product);
  }

  async updateStock(id: string, dto: UpdateStockDto): Promise<PharmacyProduct> {
    const product = await this.findOne(id);
    const newStock = product.stock + dto.delta;

    if (newStock < 0) {
      throw new BadRequestException(
        `Insufficient stock. Available: ${product.stock}, requested delta: ${dto.delta}`,
      );
    }

    product.stock = newStock;
    return this.productRepository.save(product);
  }
}
