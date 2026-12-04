import { BadRequestException, ConflictException, Injectable, NotFoundException } from '@nestjs/common';
import { InjectRepository } from '@nestjs/typeorm';
import { DataSource, Repository } from 'typeorm';
import { Invoice } from './entities/invoice.entity.js';
import { InvoiceItem } from '../invoice-item/entities/invoice-item.entity.js';
import { PharmacyProduct } from '../pharmacy-product/entities/pharmacy-product.entity.js';
import { FinancialTransaction } from '../financial-transaction/entities/financial-transaction.entity.js';
import { CreateInvoiceDto } from './dto/create-invoice.dto.js';
import { Patient } from '../patient/entities/patient.entity.js';
import { Appointment } from '../appointment/entities/appointment.entity.js';
import { Treatment } from '../treatment/entities/treatment.entity.js';

@Injectable()
export class InvoiceService {
  constructor(
    @InjectRepository(Invoice)
    private readonly invoiceRepository: Repository<Invoice>,
    private readonly dataSource: DataSource,
  ) { }

  async findAll(): Promise<Invoice[]> {
    return this.invoiceRepository.find({ relations: {
      items: true,
      patient: true,
    } });
  }

  async findOne(id: string): Promise<Invoice> {
    const invoice = await this.invoiceRepository.findOne({
      where: { id },
      relations: {
        items: true,
        patient: true,
        appointment: true,
      },
    });
    if (!invoice) {
      throw new NotFoundException(`Invoice with id ${id} not found`);
    }
    return invoice;
  }

  async create(dto: CreateInvoiceDto): Promise<Invoice> {
    return this.dataSource.transaction(async (manager) => {
      const patient = await manager.findOne(Patient, { where: { id: dto.patientId } });
      if (!patient) {
        throw new NotFoundException(`Patient with id ${dto.patientId} not found`);
      }

      let appointment: Appointment | null = null;
      if (dto.appointmentId) {
        appointment = await manager.findOne(Appointment, { where: { id: dto.appointmentId } });
        if (!appointment) {
          throw new NotFoundException(`Appointment with id ${dto.appointmentId} not found`);
        }
      }

      const existingInvoice = await manager.findOne(Invoice, { where: { invoiceNumber: dto.invoiceNumber } });
      if (existingInvoice) {
        throw new ConflictException(`Invoice number ${dto.invoiceNumber} already exists`);
      }

      let subtotal = 0;
      const items: InvoiceItem[] = [];

      for (const item of dto.items) {
        if (!item.treatmentId && !item.productId) {
          throw new BadRequestException('Each invoice item must reference a treatment or a product');
        }
        if (item.treatmentId && item.productId) {
          throw new BadRequestException('An invoice item cannot reference both a treatment and a product');
        }

        let treatment: Treatment | null = null;
        let product: PharmacyProduct | null = null;

        if (item.treatmentId) {
          treatment = await manager.findOne(Treatment, { where: { id: item.treatmentId } });
          if (!treatment) {
            throw new NotFoundException(`Treatment with id ${item.treatmentId} not found`);
          }
        }

        if (item.productId) {
          product = await manager.findOne(PharmacyProduct, {
            where: { id: item.productId },
            lock: { mode: 'pessimistic_write' },
          });
          if (!product) {
            throw new NotFoundException(`Product with id ${item.productId} not found`);
          }
          if (product.stock < item.quantity) {
            throw new BadRequestException(
              `Insufficient stock for product ${product.code}. Available: ${product.stock}, requested: ${item.quantity}`,
            );
          }
          product.stock -= item.quantity;
          await manager.save(product);
        }

        const lineSubtotal = item.quantity * item.unitPrice;
        subtotal += lineSubtotal;

        items.push(
          manager.create(InvoiceItem, {
            quantity: item.quantity,
            unitPrice: item.unitPrice,
            subtotal: lineSubtotal,
            treatment,
            product,
          }),
        );
      }

      const total = subtotal + dto.tax;

      const invoice = manager.create(Invoice, {
        invoiceNumber: dto.invoiceNumber,
        subtotal,
        tax: dto.tax,
        total,
        patient,
        appointment,
        items,
      });

      const saved = await manager.save(invoice);

      await manager.save(
        manager.create(FinancialTransaction, {
          type: 'INCOME',
          amount: total,
          description: `Invoice ${saved.invoiceNumber}`,
          invoice: saved,
        }),
      );

      return saved;
    });
  }

  async cancel(id: string): Promise<Invoice> {
    return this.dataSource.transaction(async (manager) => {
      const invoice = await manager.findOne(Invoice, {
        where: { id },
        relations: {
          items: {
            product: true,
          }
        },
      });
      if (!invoice) {
        throw new NotFoundException(`Invoice with id ${id} not found`);
      }
      if (invoice.status === 'CANCELLED') {
        throw new BadRequestException('Invoice is already cancelled');
      }

      for (const item of invoice.items) {
        if (item.product) {
          const product = await manager.findOne(PharmacyProduct, {
            where: { id: item.product.id },
            lock: { mode: 'pessimistic_write' },
          });
          if (product) {
            product.stock += item.quantity;
            await manager.save(product);
          }
        }
      }

      invoice.status = 'CANCELLED';
      const saved = await manager.save(invoice);

      await manager.save(
        manager.create(FinancialTransaction, {
          type: 'EXPENSE',
          amount: invoice.total,
          description: `Cancellation of invoice ${saved.invoiceNumber}`,
          invoice: saved,
        }),
      );

      return saved;
    });
  }
}