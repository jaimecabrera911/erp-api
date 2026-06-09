import {
  Injectable,
  NotFoundException,
  BadRequestException,
} from '@nestjs/common';
import { ConfigService } from '@nestjs/config';
import { InjectRepository } from '@nestjs/typeorm';
import { Repository, DataSource, In } from 'typeorm';
import { SalesInvoice } from './sales-invoice.entity';
import { SalesInvoiceLine } from './sales-invoice-line.entity';
import { SalesInvoiceTax } from './sales-invoice-tax.entity';
import { CreateInvoiceDto } from './dto/create-invoice.dto';
import { UpdateInvoiceDto } from './dto/update-invoice.dto';
import { JournalEntry } from '../journal-entries/journal-entry.entity';
import { JournalEntryLine } from '../journal-entries/journal-entry-line.entity';
import { Account } from '../accounts/account.entity';
import { Tax } from '../taxes/tax.entity';
import { BusinessEntity } from '../entities/business-entity.entity';

@Injectable()
export class SalesInvoicesService {
  constructor(
    @InjectRepository(SalesInvoice)
    private invoiceRepo: Repository<SalesInvoice>,
    @InjectRepository(SalesInvoiceLine)
    private lineRepo: Repository<SalesInvoiceLine>,
    @InjectRepository(SalesInvoiceTax)
    private taxRepo: Repository<SalesInvoiceTax>,
    @InjectRepository(Account)
    private accountRepo: Repository<Account>,
    @InjectRepository(JournalEntry)
    private jeRepo: Repository<JournalEntry>,
    @InjectRepository(JournalEntryLine)
    private jelRepo: Repository<JournalEntryLine>,
    @InjectRepository(Tax)
    private taxRepo2: Repository<Tax>,
    private configService: ConfigService,
    private dataSource: DataSource,
  ) {}

  getCompanyId(user?: { companyId?: string }): string {
    return (
      user?.companyId ??
      this.configService.getOrThrow<string>('DEFAULT_COMPANY_ID')
    );
  }

  async findAll(companyId: string): Promise<SalesInvoice[]> {
    const invoices = await this.invoiceRepo.find({
      where: { companyId },
      relations: {
        lines: {
          product: true,
          account: true,
        },
        taxes: {
          tax: true,
        },
      },
      order: {
        number: 'DESC',
        lines: {
          sequence: 'ASC',
        },
      } as any,
    });

    if (invoices.length > 0) {
      const jes = await this.jeRepo.find({
        where: { companyId, documentType: In(['FV', 'NC']) },
        relations: {
          lines: {
            account: true,
          },
        },
      });

      for (const inv of invoices) {
        const match = jes.find(
          (je) =>
            je.documentType === (inv.documentType === 'NC' ? 'NC' : 'FV') &&
            je.prefix === inv.prefix &&
            je.number === inv.number,
        );
        (inv as any).journalEntry = match || null;
      }
    }

    return invoices;
  }

  async findOne(id: string, companyId: string): Promise<SalesInvoice> {
    const inv = await this.invoiceRepo.findOne({
      where: { id, companyId },
      relations: {
        lines: {
          product: true,
          account: true,
        },
        taxes: {
          tax: true,
        },
      },
      order: {
        lines: {
          sequence: 'ASC',
        },
      } as any,
    });
    if (!inv) throw new NotFoundException('Factura no encontrada');

    const je = await this.jeRepo.findOne({
      where: {
        companyId,
        documentType: inv.documentType === 'NC' ? 'NC' : 'FV',
        prefix: inv.prefix,
        number: inv.number,
      },
      relations: {
        lines: {
          account: true,
        },
      },
    });
    (inv as any).journalEntry = je || null;

    return inv;
  }

  private async nextNumber(
    companyId: string,
    documentType: 'FV' | 'NC',
    prefix: string,
  ): Promise<number> {
    const last = await this.invoiceRepo.findOne({
      where: { companyId, documentType, prefix },
      order: { number: 'DESC' },
    });
    return (last?.number ?? 0) + 1;
  }

  async create(
    dto: CreateInvoiceDto,
    userId?: string,
    companyId?: string,
  ): Promise<SalesInvoice> {
    const cid = this.getCompanyId({ companyId });
    const docType = dto.documentType ?? 'FV';
    const prefix = dto.prefix ?? docType;
    const number = await this.nextNumber(cid, docType, prefix);

    const inv = this.invoiceRepo.create({
      companyId: cid,
      documentType: docType,
      prefix,
      number,
      entryDate: dto.entryDate,
      customerId: dto.customerId,
      description: dto.description ?? null,
      subtotal: dto.subtotal,
      taxTotal: dto.taxTotal ?? 0,
      total: dto.total,
      status: 'draft',
      createdBy: userId ?? null,
    });
    const saved = await this.invoiceRepo.save(inv);

    if (dto.lines?.length) {
      const lines = dto.lines.map((l) =>
        this.lineRepo.create({ ...l, companyId: cid, invoiceId: saved.id }),
      );
      await this.lineRepo.save(lines);
    }

    if (dto.taxes?.length) {
      const taxes = dto.taxes.map((t) =>
        this.taxRepo.create({ ...t, companyId: cid, invoiceId: saved.id }),
      );
      await this.taxRepo.save(taxes);
    }

    return this.findOne(saved.id, cid);
  }

  async update(
    id: string,
    dto: UpdateInvoiceDto,
    companyId?: string,
  ): Promise<SalesInvoice> {
    const inv = await this.findOne(id, this.getCompanyId({ companyId }));
    if (inv.status !== 'draft') {
      throw new BadRequestException(
        'Solo se pueden editar facturas en borrador',
      );
    }

    if (dto.lines) {
      await this.lineRepo.delete({ invoiceId: id });
      const lines = dto.lines.map((l) =>
        this.lineRepo.create({ ...l, companyId: inv.companyId, invoiceId: id }),
      );
      await this.lineRepo.save(lines);
    }

    if (dto.taxes) {
      await this.taxRepo.delete({ invoiceId: id });
      const taxes = dto.taxes.map((t) =>
        this.taxRepo.create({ ...t, companyId: inv.companyId, invoiceId: id }),
      );
      await this.taxRepo.save(taxes);
    }

    Object.assign(inv, dto);
    return this.invoiceRepo.save(inv);
  }

  async post(id: string, companyId?: string): Promise<SalesInvoice> {
    const cid = this.getCompanyId({ companyId });
    const inv = await this.findOne(id, cid);
    if (inv.status !== 'draft') {
      throw new BadRequestException(
        'Solo se pueden contabilizar facturas en borrador',
      );
    }

    const lines = inv.lines;
    const taxes = inv.taxes;
    if (!lines?.length)
      throw new BadRequestException('La factura debe tener líneas');

    const queryRunner = this.dataSource.createQueryRunner();
    await queryRunner.connect();
    await queryRunner.startTransaction();

    try {
      const accountIds = [
        ...new Set(
          lines.filter((l) => l.accountId).map((l) => l.accountId as string),
        ),
      ];
      if (taxes?.length) {
        const taxEntities = await this.taxRepo2.find({
          where: { id: In(taxes.map((t) => t.taxId)), companyId: cid },
        });
        for (const t of taxes) {
          const te = taxEntities.find((e) => e.id === t.taxId);
          if (te) accountIds.push(te.accountId);
        }
      }
      accountIds.push('CLIENTES');
      const accounts = await this.accountRepo.find({
        where: { companyId: cid },
      });

      const customer = await queryRunner.manager.findOne(BusinessEntity, {
        where: { id: inv.customerId, companyId: cid },
      });
      let customerAccountId = customer?.receivablesAccountId;
      if (!customerAccountId) {
        const customerAccount = accounts.find((a) => a.code.startsWith('13'));
        if (!customerAccount)
          throw new NotFoundException(
            'No se encontró cuenta de clientes (código 13xx) ni cuenta específica en la entidad',
          );
        customerAccountId = customerAccount.id;
      }

      const je = this.jeRepo.create({
        companyId: cid,
        documentType: inv.documentType === 'NC' ? 'NC' : 'FV',
        prefix: inv.prefix,
        number: inv.number,
        entryDate: inv.entryDate,
        description: inv.description ?? `Factura ${inv.prefix}${inv.number}`,
        status: 'posted',
        createdBy: inv.createdBy,
        postedAt: new Date(),
      });
      const savedJe = await queryRunner.manager.save(je);

      const entryLines: JournalEntryLine[] = [];

      for (const l of lines) {
        if (l.lineType === 'section' || l.lineType === 'note') continue;

        if (!l.accountId) {
          const itemIdentifier =
            l.lineType === 'product' && l.product
              ? `producto "${l.product.name}"`
              : `línea "${l.description || 'sin descripción'}"`;
          throw new BadRequestException(
            `La línea de ${itemIdentifier} no tiene configurada o asignada una cuenta contable.`,
          );
        }

        if (inv.documentType === 'NC') {
          entryLines.push(
            this.jelRepo.create({
              companyId: cid,
              journalEntryId: savedJe.id,
              accountId: l.accountId,
              entityId: inv.customerId,
              debit: l.subtotal,
              credit: 0,
              description: l.description ?? 'Devolución',
            }),
          );
        } else {
          entryLines.push(
            this.jelRepo.create({
              companyId: cid,
              journalEntryId: savedJe.id,
              accountId: l.accountId,
              entityId: inv.customerId,
              debit: 0,
              credit: l.subtotal,
              description: l.description ?? 'Venta',
            }),
          );
        }
      }

      if (taxes?.length) {
        const taxEntities = await this.taxRepo2.find({
          where: { id: In(taxes.map((t) => t.taxId)), companyId: cid },
        });
        for (const t of taxes) {
          const te = taxEntities.find((e) => e.id === t.taxId);
          if (!te) continue;
          if (inv.documentType === 'NC') {
            entryLines.push(
              this.jelRepo.create({
                companyId: cid,
                journalEntryId: savedJe.id,
                accountId: te.accountId,
                entityId: inv.customerId,
                debit: t.taxAmount,
                credit: 0,
                description: `IVA NC ${inv.prefix}${inv.number}`,
              }),
            );
          } else {
            entryLines.push(
              this.jelRepo.create({
                companyId: cid,
                journalEntryId: savedJe.id,
                accountId: te.accountId,
                entityId: inv.customerId,
                debit: 0,
                credit: t.taxAmount,
                description: `IVA ${inv.prefix}${inv.number}`,
              }),
            );
          }
        }
      }

      entryLines.push(
        this.jelRepo.create({
          companyId: cid,
          journalEntryId: savedJe.id,
          accountId: customerAccountId,
          entityId: inv.customerId,
          debit: inv.documentType === 'NC' ? 0 : inv.total,
          credit: inv.documentType === 'NC' ? inv.total : 0,
          description:
            inv.documentType === 'NC'
              ? `NC ${inv.prefix}${inv.number}`
              : `FV ${inv.prefix}${inv.number}`,
        }),
      );

      await queryRunner.manager.save(entryLines);

      inv.status = 'posted';
      inv.postedAt = new Date();
      await queryRunner.manager.save(inv);

      await queryRunner.commitTransaction();
      return this.findOne(id, cid);
    } catch (err) {
      await queryRunner.rollbackTransaction();
      throw err;
    } finally {
      await queryRunner.release();
    }
  }

  async void(
    id: string,
    reason: string,
    companyId?: string,
  ): Promise<SalesInvoice> {
    const cid = this.getCompanyId({ companyId });
    const inv = await this.findOne(id, cid);
    if (inv.status !== 'posted') {
      throw new BadRequestException(
        'Solo se pueden anular facturas contabilizadas',
      );
    }

    inv.status = 'voided';
    inv.voidedAt = new Date();
    inv.voidReason = reason;
    return this.invoiceRepo.save(inv);
  }
}
