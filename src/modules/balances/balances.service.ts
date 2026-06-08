import { Injectable, NotFoundException } from '@nestjs/common';
import { ConfigService } from '@nestjs/config';
import { InjectRepository } from '@nestjs/typeorm';
import { Repository, DataSource } from 'typeorm';
import { Balance } from './balance.entity';

@Injectable()
export class BalancesService {
  constructor(
    @InjectRepository(Balance)
    private repo: Repository<Balance>,
    private dataSource: DataSource,
    private configService: ConfigService,
  ) {}

  getFirstCompanyId(): string {
    return this.configService.getOrThrow<string>('DEFAULT_COMPANY_ID');
  }

  async findAll(
    companyId: string,
    filters?: { year?: number; month?: number; accountId?: string },
  ): Promise<Balance[]> {
    const qb = this.repo
      .createQueryBuilder('b')
      .leftJoinAndSelect('b.account', 'account')
      .where('b.companyId = :companyId', { companyId })
      .orderBy('b.year', 'DESC')
      .addOrderBy('b.month', 'DESC')
      .addOrderBy('account.code', 'ASC');

    if (filters?.year) {
      qb.andWhere('b.year = :year', { year: filters.year });
    }
    if (filters?.month) {
      qb.andWhere('b.month = :month', { month: filters.month });
    }
    if (filters?.accountId) {
      qb.andWhere('b.accountId = :accountId', { accountId: filters.accountId });
    }

    return qb.getMany();
  }

  async findOne(id: string, companyId: string): Promise<Balance> {
    const balance = await this.repo.findOne({
      where: { id, companyId },
      relations: { account: true },
    });
    if (!balance) throw new NotFoundException('Balance record not found');
    return balance;
  }

  async recalculate(
    companyId: string,
    year?: number,
    month?: number,
  ): Promise<{ affected: number }> {
    const targetYear = year ?? new Date().getFullYear();
    const targetMonth = month ?? new Date().getMonth() + 1;

    const result = await this.dataSource.query(
      `WITH movements AS (
         SELECT
           jel.company_id,
           jel.account_id,
           EXTRACT(YEAR FROM je.entry_date)::int AS y,
           EXTRACT(MONTH FROM je.entry_date)::int AS m,
           SUM(jel.debit) AS total_debit,
           SUM(jel.credit) AS total_credit,
           COUNT(*) AS tx_count
         FROM journal_entry_lines jel
         JOIN journal_entries je ON je.id = jel.journal_entry_id
         WHERE je.company_id = $1
           AND je.status = 'posted'
           AND EXTRACT(YEAR FROM je.entry_date)::int = $2
           AND EXTRACT(MONTH FROM je.entry_date)::int = $3
         GROUP BY jel.company_id, jel.account_id, y, m
       )
       INSERT INTO balances (company_id, account_id, year, month, debit_balance, credit_balance, total_transactions)
       SELECT
         movements.company_id,
         movements.account_id,
         movements.y,
         movements.m,
         movements.total_debit,
         movements.total_credit,
         movements.tx_count
       FROM movements
       ON CONFLICT (company_id, account_id, year, month)
       DO UPDATE SET
         debit_balance = EXCLUDED.debit_balance,
         credit_balance = EXCLUDED.credit_balance,
         total_transactions = EXCLUDED.total_transactions,
         last_updated = now()
       RETURNING id`,
      [companyId, targetYear, targetMonth],
    );

    return { affected: result?.length ?? 0 };
  }

  async getPeriodBalance(
    companyId: string,
    accountId: string,
    year: number,
    month: number,
  ): Promise<{
    debitBalance: number;
    creditBalance: number;
    netBalance: number;
  }> {
    const balance = await this.repo.findOneBy({
      companyId,
      accountId,
      year,
      month,
    });

    if (!balance) {
      return { debitBalance: 0, creditBalance: 0, netBalance: 0 };
    }

    return {
      debitBalance: Number(balance.debitBalance),
      creditBalance: Number(balance.creditBalance),
      netBalance: Number(balance.debitBalance) - Number(balance.creditBalance),
    };
  }
}
