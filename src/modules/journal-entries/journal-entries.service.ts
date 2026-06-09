import {
  Injectable,
  NotFoundException,
  BadRequestException,
  ForbiddenException,
} from '@nestjs/common';
import { ConfigService } from '@nestjs/config';
import { InjectRepository } from '@nestjs/typeorm';
import { Repository, DataSource } from 'typeorm';
import { JournalEntry } from './journal-entry.entity';
import { JournalEntryLine } from './journal-entry-line.entity';
import {
  CreateJournalEntryDto,
  UpdateJournalEntryDto,
} from './dto/journal-entry.dto';

@Injectable()
export class JournalEntriesService {
  constructor(
    @InjectRepository(JournalEntry)
    private repo: Repository<JournalEntry>,
    @InjectRepository(JournalEntryLine)
    private linesRepo: Repository<JournalEntryLine>,
    private dataSource: DataSource,
    private configService: ConfigService,
  ) {}

  async findAll(
    companyId: string,
    filters?: { status?: string; from?: string; to?: string },
  ): Promise<JournalEntry[]> {
    const qb = this.repo
      .createQueryBuilder('je')
      .leftJoinAndSelect('je.lines', 'lines')
      .leftJoinAndSelect('lines.account', 'account')
      .where('je.companyId = :companyId', { companyId })
      .orderBy('je.entryDate', 'DESC')
      .addOrderBy('je.number', 'DESC');

    if (filters?.status) {
      qb.andWhere('je.status = :status', { status: filters.status });
    }
    if (filters?.from) {
      qb.andWhere('je.entryDate >= :from', { from: filters.from });
    }
    if (filters?.to) {
      qb.andWhere('je.entryDate <= :to', { to: filters.to });
    }

    return qb.getMany();
  }

  async findOne(id: string, companyId: string): Promise<JournalEntry> {
    const entry = await this.repo.findOne({
      where: { id, companyId },
      relations: { lines: { account: true } },
    });
    if (!entry) throw new NotFoundException('Journal entry not found');
    return entry;
  }

  async create(
    dto: CreateJournalEntryDto,
    companyId: string,
    userId?: string,
  ): Promise<JournalEntry> {
    this.validateDoubleEntry(dto.lines);
    await this.validateAccountsAcceptEntries(
      dto.lines.map((l) => l.accountId),
      companyId,
    );

    return this.dataSource.transaction(async (em) => {
      const number = await this.nextNumber(
        em,
        companyId,
        dto.documentType ?? 'JE',
        dto.prefix ?? '',
      );

      const entry = em.create(JournalEntry, {
        companyId,
        documentType: dto.documentType ?? 'JE',
        prefix: dto.prefix ?? '',
        number,
        entryDate: dto.entryDate,
        description: dto.description,
        status: 'draft',
        createdBy: userId,
      });
      const saved = await em.save(JournalEntry, entry);

      const lines = dto.lines.map((l) =>
        em.create(JournalEntryLine, {
          companyId,
          journalEntryId: saved.id,
          accountId: l.accountId,
          entityId: l.entityId,
          costCenterId: l.costCenterId ?? null,
          debit: l.debit,
          credit: l.credit,
          description: l.description,
        }),
      );
      await em.save(JournalEntryLine, lines);

      return em.findOne(JournalEntry, {
        where: { id: saved.id },
        relations: { lines: { account: true } },
      }) as Promise<JournalEntry>;
    });
  }

  async update(
    id: string,
    dto: UpdateJournalEntryDto,
    companyId: string,
  ): Promise<JournalEntry> {
    const entry = await this.findOne(id, companyId);
    if (entry.status === 'voided') {
      throw new ForbiddenException('Voided entries cannot be modified');
    }

    if (dto.lines) {
      this.validateDoubleEntry(dto.lines);
      await this.validateAccountsAcceptEntries(
        dto.lines.map((l) => l.accountId),
        companyId,
      );
    }

    return this.dataSource.transaction(async (em) => {
      if (dto.lines) {
        await em.delete(JournalEntryLine, { journalEntryId: id });
        const lines = dto.lines.map((l) =>
          em.create(JournalEntryLine, {
            companyId,
            journalEntryId: id,
            accountId: l.accountId,
            entityId: l.entityId,
            costCenterId: l.costCenterId ?? null,
            debit: l.debit,
            credit: l.credit,
            description: l.description,
          }),
        );
        await em.save(JournalEntryLine, lines);
      }

      if (dto.entryDate || dto.description) {
        await em.update(JournalEntry, id, {
          ...(dto.entryDate && { entryDate: dto.entryDate }),
          ...(dto.description && { description: dto.description }),
        });
      }

      return em.findOne(JournalEntry, {
        where: { id },
        relations: { lines: { account: true } },
      }) as Promise<JournalEntry>;
    });
  }

  async post(id: string, companyId: string): Promise<JournalEntry> {
    const entry = await this.findOne(id, companyId);
    if (entry.status !== 'draft') {
      throw new BadRequestException(
        `Cannot post entry with status "${entry.status}"`,
      );
    }
    if (entry.lines.length < 2) {
      throw new BadRequestException('Entry must have at least 2 lines');
    }

    await this.validateAccountsAcceptEntries(
      entry.lines.map((l) => l.accountId),
      companyId,
    );

    const totalDebit = entry.lines.reduce((s, l) => s + Number(l.debit), 0);
    const totalCredit = entry.lines.reduce((s, l) => s + Number(l.credit), 0);
    if (Math.abs(totalDebit - totalCredit) > 0.0001) {
      throw new BadRequestException(
        `Debits (${totalDebit}) must equal credits (${totalCredit})`,
      );
    }

    entry.status = 'posted';
    entry.postedAt = new Date();
    return this.repo.save(entry);
  }

  async void(
    id: string,
    companyId: string,
    reason?: string,
  ): Promise<JournalEntry> {
    const entry = await this.findOne(id, companyId);
    if (entry.status !== 'posted') {
      throw new BadRequestException(
        `Cannot void entry with status "${entry.status}"`,
      );
    }

    entry.status = 'voided';
    entry.voidedAt = new Date();
    entry.voidReason = reason ?? null;
    return this.repo.save(entry);
  }

  private validateDoubleEntry(
    lines: { debit: number; credit: number }[],
  ): void {
    if (lines.length < 2) {
      throw new BadRequestException('Entry must have at least 2 lines');
    }

    let hasDebit = false;
    let hasCredit = false;
    let totalDebit = 0;
    let totalCredit = 0;

    for (const l of lines) {
      const db = Number(l.debit);
      const cr = Number(l.credit);

      if (db > 0 && cr > 0) {
        throw new BadRequestException(
          'Each line must be either debit OR credit, not both',
        );
      }
      if (db === 0 && cr === 0) {
        throw new BadRequestException(
          'Each line must have a debit or credit amount',
        );
      }

      if (db > 0) hasDebit = true;
      if (cr > 0) hasCredit = true;
      totalDebit += db;
      totalCredit += cr;
    }

    if (!hasDebit || !hasCredit) {
      throw new BadRequestException(
        'Entry must have at least one debit and one credit line',
      );
    }

    if (Math.abs(totalDebit - totalCredit) > 0.0001) {
      throw new BadRequestException(
        `Total debits (${totalDebit}) must equal total credits (${totalCredit})`,
      );
    }
  }

  private async validateAccountsAcceptEntries(
    accountIds: string[],
    companyId: string,
  ): Promise<void> {
    const uniqueIds = [...new Set(accountIds)];
    const invalid = await this.dataSource.query(
      `SELECT code, name FROM accounts WHERE id = ANY($1) AND company_id = $2 AND accepts_entry = false`,
      [uniqueIds, companyId],
    );
    if (invalid.length > 0) {
      throw new BadRequestException(
        `Accounts that do not accept entries: ${invalid.map((a: any) => `${a.code} - ${a.name}`).join(', ')}`,
      );
    }
  }

  getFirstCompanyId(): string {
    return this.configService.getOrThrow<string>('DEFAULT_COMPANY_ID');
  }

  private async nextNumber(
    em: any,
    companyId: string,
    documentType: string,
    prefix: string,
  ): Promise<number> {
    const result = await em.query(
      `INSERT INTO sequences (company_id, document_type, prefix, current_value)
       VALUES ($1, $2, $3, 1)
       ON CONFLICT (company_id, document_type, prefix)
       DO UPDATE SET current_value = sequences.current_value + 1
       RETURNING current_value`,
      [companyId, documentType, prefix],
    );
    return result[0].current_value;
  }
}
