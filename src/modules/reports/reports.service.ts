import { Injectable, BadRequestException } from '@nestjs/common';
import { ConfigService } from '@nestjs/config';
import { InjectDataSource } from '@nestjs/typeorm';
import { DataSource } from 'typeorm';

export interface TrialBalanceRow {
  accountId: string;
  code: string;
  name: string;
  level: number;
  nature: string;
  previousDebit: number;
  previousCredit: number;
  periodDebit: number;
  periodCredit: number;
  netBalance: number;
}

export interface BalanceSheetSection {
  name: string;
  totalDebit: number;
  totalCredit: number;
  totalNet: number;
  accounts: TrialBalanceRow[];
}

export interface BalanceSheetReport {
  date: string;
  assets: BalanceSheetSection;
  liabilities: BalanceSheetSection;
  equity: BalanceSheetSection;
  totalAssets: number;
  totalLiabilities: number;
  totalEquity: number;
}

export interface IncomeStatementRow {
  accountId: string;
  code: string;
  name: string;
  balance: number;
}

export interface IncomeStatementSection {
  name: string;
  total: number;
  accounts: IncomeStatementRow[];
}

export interface IncomeStatementReport {
  date: string;
  period: string;
  revenues: IncomeStatementSection;
  costs: IncomeStatementSection;
  grossProfit: number;
  operatingExpenses: IncomeStatementSection;
  operatingIncome: number;
  nonOperating: IncomeStatementSection;
  netIncome: number;
}

export interface GeneralLedgerRow {
  date: string;
  entryNumber: number;
  description: string;
  debit: number;
  credit: number;
  runningBalance: number;
  entityName?: string;
  costCenterName?: string;
}

@Injectable()
export class ReportsService {
  constructor(
    private dataSource: DataSource,
    private configService: ConfigService,
  ) {}

  getFirstCompanyId(): string {
    return this.configService.getOrThrow<string>('DEFAULT_COMPANY_ID');
  }

  async getTrialBalance(
    companyId: string,
    year: number,
    month: number,
    level?: number,
  ): Promise<TrialBalanceRow[]> {
    const maxLevel = level ?? 4;

    const rows = await this.dataSource.query<any[]>(
      `WITH prev_balances AS (
         SELECT
           account_id,
           SUM(debit_balance) AS debit_total,
           SUM(credit_balance) AS credit_total
         FROM balances
         WHERE company_id = $1
           AND (year < $2 OR (year = $2 AND month < $3))
         GROUP BY account_id
       ),
       cur_balances AS (
         SELECT
           account_id,
           SUM(debit_balance) AS debit_total,
           SUM(credit_balance) AS credit_total
         FROM balances
         WHERE company_id = $1 AND year = $2 AND month = $3
         GROUP BY account_id
       )
       SELECT
         a.id AS "accountId",
         a.code,
         a.name,
         a.level,
         a.nature,
         COALESCE(pb.debit_total, 0) AS "previousDebit",
         COALESCE(pb.credit_total, 0) AS "previousCredit",
         COALESCE(cb.debit_total, 0) AS "periodDebit",
         COALESCE(cb.credit_total, 0) AS "periodCredit",
         CASE a.nature
           WHEN 'debit' THEN
             COALESCE(pb.debit_total, 0) + COALESCE(cb.debit_total, 0)
             - COALESCE(pb.credit_total, 0) - COALESCE(cb.credit_total, 0)
           ELSE
             COALESCE(pb.credit_total, 0) + COALESCE(cb.credit_total, 0)
             - COALESCE(pb.debit_total, 0) - COALESCE(cb.debit_total, 0)
         END AS "netBalance"
       FROM accounts a
       LEFT JOIN prev_balances pb ON pb.account_id = a.id
       LEFT JOIN cur_balances cb ON cb.account_id = a.id
       WHERE a.company_id = $1
         AND a.level <= $4
         AND (pb.account_id IS NOT NULL OR cb.account_id IS NOT NULL)
       ORDER BY a.code`,
      [companyId, year, month, maxLevel],
    );

    return rows.map((r) => ({
      ...r,
      previousDebit: Number(r.previousDebit),
      previousCredit: Number(r.previousCredit),
      periodDebit: Number(r.periodDebit),
      periodCredit: Number(r.periodCredit),
      netBalance: Number(r.netBalance),
    }));
  }

  async getBalanceSheet(
    companyId: string,
    year: number,
    month: number,
  ): Promise<BalanceSheetReport> {
    const trialBalance = await this.getTrialBalance(companyId, year, month, 4);

    const isAsset = (code: string) => code.startsWith('1');
    const isLiability = (code: string) => code.startsWith('2');
    const isEquity = (code: string) => code.startsWith('3');

    const filterAccounts = (pred: (code: string) => boolean) =>
      trialBalance.filter((a) => pred(a.code)).map((a) => ({ ...a }));

    const assets = filterAccounts(isAsset);
    const liabilities = filterAccounts(isLiability);
    const equity = filterAccounts(isEquity);

    const sumSection = (items: TrialBalanceRow[]) => ({
      totalDebit: items.reduce(
        (s, i) => s + i.previousDebit + i.periodDebit,
        0,
      ),
      totalCredit: items.reduce(
        (s, i) => s + i.previousCredit + i.periodCredit,
        0,
      ),
      totalNet: items.reduce((s, i) => s + i.netBalance, 0),
    });

    return {
      date: `${year}-${String(month).padStart(2, '0')}`,
      assets: { name: 'ACTIVOS', accounts: assets, ...sumSection(assets) },
      liabilities: {
        name: 'PASIVOS',
        accounts: liabilities,
        ...sumSection(liabilities),
      },
      equity: { name: 'PATRIMONIO', accounts: equity, ...sumSection(equity) },
      totalAssets: sumSection(assets).totalNet,
      totalLiabilities: sumSection(liabilities).totalNet,
      totalEquity: sumSection(equity).totalNet,
    };
  }

  async getIncomeStatement(
    companyId: string,
    year: number,
    month: number,
  ): Promise<IncomeStatementReport> {
    const trialBalance = await this.getTrialBalance(companyId, year, month, 4);

    const isRevenue = (code: string) => code.startsWith('4');
    const isCost = (code: string) => code.startsWith('5');
    const isExpense = (code: string) => code.startsWith('6');
    const isNonOp = (code: string) => code.startsWith('7');

    const mapRows = (items: TrialBalanceRow[]) =>
      items.map((a) => ({
        accountId: a.accountId,
        code: a.code,
        name: a.name,
        balance: a.netBalance,
      }));

    const filterByCode = (pred: (code: string) => boolean) =>
      trialBalance.filter((a) => pred(a.code));

    const revenues = mapRows(filterByCode(isRevenue));
    const costs = mapRows(filterByCode(isCost));
    const expenses = mapRows(filterByCode(isExpense));
    const nonOp = mapRows(filterByCode(isNonOp));

    const sumBalance = (items: IncomeStatementRow[]) =>
      items.reduce((s, i) => s + i.balance, 0);

    const grossProfit = sumBalance(revenues) - sumBalance(costs);
    const operatingIncome = grossProfit - sumBalance(expenses);
    const netIncome = operatingIncome + sumBalance(nonOp);

    return {
      date: `${year}-${String(month).padStart(2, '0')}`,
      period: `Enero - ${new Date(year, month - 1).toLocaleString('es-CO', { month: 'long', year: 'numeric' })}`,
      revenues: {
        name: 'INGRESOS',
        accounts: revenues,
        total: sumBalance(revenues),
      },
      costs: { name: 'COSTOS', accounts: costs, total: sumBalance(costs) },
      grossProfit,
      operatingExpenses: {
        name: 'GASTOS',
        accounts: expenses,
        total: sumBalance(expenses),
      },
      operatingIncome,
      nonOperating: {
        name: 'NO OPERACIONALES',
        accounts: nonOp,
        total: sumBalance(nonOp),
      },
      netIncome,
    };
  }

  async getGeneralLedger(
    companyId: string,
    accountId: string,
    from: string,
    to: string,
  ): Promise<GeneralLedgerRow[]> {
    const both = await this.dataSource.query<any[]>(
      `SELECT
         a.nature,
         je.entry_date,
         je.number,
         je.description,
         jel.debit,
         jel.credit,
         e.business_name,
         cc.name
       FROM journal_entry_lines jel
       JOIN journal_entries je ON je.id = jel.journal_entry_id
       LEFT JOIN entities e ON e.id = jel.entity_id
       LEFT JOIN cost_centers cc ON cc.id = jel.cost_center_id
       JOIN accounts a ON a.id = jel.account_id
       WHERE jel.account_id = $1
         AND je.company_id = $2
         AND je.status = 'posted'
         AND je.entry_date >= CAST($3 AS date)
         AND je.entry_date <= CAST($4 AS date)
       ORDER BY je.entry_date, je.number`,
      [accountId, companyId, from, to],
    );

    let runningBalance = 0;
    return both.map((r) => {
      const debit = Number(r.debit);
      const credit = Number(r.credit);
      const nature = r.nature ?? 'debit';
      runningBalance =
        runningBalance + (nature === 'debit' ? debit - credit : credit - debit);
      return {
        date: r.entry_date,
        entryNumber: r.number,
        description: r.description,
        debit,
        credit,
        runningBalance: Number(runningBalance.toFixed(4)),
        entityName: r.business_name ?? undefined,
        costCenterName: r.name ?? undefined,
      };
    });
  }
}
