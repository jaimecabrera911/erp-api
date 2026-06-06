import { NestFactory } from '@nestjs/core';
import { AppModule } from '../src/app.module';
import { Account } from '../src/modules/accounts/account.entity';
import { Repository } from 'typeorm';
import { getRepositoryToken } from '@nestjs/typeorm';

interface AccountDef {
  code: string;
  name: string;
  level: number;
  parentCode: string | null;
  nature: 'debit' | 'credit';
  acceptsEntry: boolean;
}

const CHART_OF_ACCOUNTS: AccountDef[] = [
  { code: '1', name: 'Assets', level: 1, parentCode: null, nature: 'debit', acceptsEntry: false },
  { code: '2', name: 'Liabilities', level: 1, parentCode: null, nature: 'credit', acceptsEntry: false },
  { code: '3', name: 'Equity', level: 1, parentCode: null, nature: 'credit', acceptsEntry: false },
  { code: '4', name: 'Income', level: 1, parentCode: null, nature: 'credit', acceptsEntry: false },
  { code: '5', name: 'Expenses', level: 1, parentCode: null, nature: 'debit', acceptsEntry: false },
  { code: '6', name: 'Costs', level: 1, parentCode: null, nature: 'debit', acceptsEntry: false },

  { code: '11', name: 'Current Assets', level: 2, parentCode: '1', nature: 'debit', acceptsEntry: false },
  { code: '12', name: 'Non-Current Assets', level: 2, parentCode: '1', nature: 'debit', acceptsEntry: false },
  { code: '13', name: 'Intangible Assets', level: 2, parentCode: '1', nature: 'debit', acceptsEntry: false },
  { code: '14', name: 'Depreciation & Amortization', level: 2, parentCode: '1', nature: 'credit', acceptsEntry: false },
  { code: '21', name: 'Current Liabilities', level: 2, parentCode: '2', nature: 'credit', acceptsEntry: false },
  { code: '22', name: 'Non-Current Liabilities', level: 2, parentCode: '2', nature: 'credit', acceptsEntry: false },
  { code: '23', name: 'Provisions', level: 2, parentCode: '2', nature: 'credit', acceptsEntry: false },
  { code: '31', name: 'Capital', level: 2, parentCode: '3', nature: 'credit', acceptsEntry: false },
  { code: '32', name: 'Reserves', level: 2, parentCode: '3', nature: 'credit', acceptsEntry: false },
  { code: '33', name: 'Retained Earnings', level: 2, parentCode: '3', nature: 'credit', acceptsEntry: false },
  { code: '34', name: 'Net Income for the Period', level: 2, parentCode: '3', nature: 'credit', acceptsEntry: false },
  { code: '41', name: 'Operating Income', level: 2, parentCode: '4', nature: 'credit', acceptsEntry: false },
  { code: '42', name: 'Non-Operating Income', level: 2, parentCode: '4', nature: 'credit', acceptsEntry: false },
  { code: '51', name: 'Administrative Expenses', level: 2, parentCode: '5', nature: 'debit', acceptsEntry: false },
  { code: '52', name: 'Selling Expenses', level: 2, parentCode: '5', nature: 'debit', acceptsEntry: false },
  { code: '53', name: 'Financial Expenses', level: 2, parentCode: '5', nature: 'debit', acceptsEntry: false },
  { code: '54', name: 'Tax Expenses', level: 2, parentCode: '5', nature: 'debit', acceptsEntry: false },
  { code: '61', name: 'Cost of Goods Sold', level: 2, parentCode: '6', nature: 'debit', acceptsEntry: false },
  { code: '62', name: 'Cost of Services', level: 2, parentCode: '6', nature: 'debit', acceptsEntry: false },

  { code: '1105', name: 'Cash', level: 3, parentCode: '11', nature: 'debit', acceptsEntry: true },
  { code: '1110', name: 'Bank Accounts', level: 3, parentCode: '11', nature: 'debit', acceptsEntry: true },
  { code: '1120', name: 'Accounts Receivable', level: 3, parentCode: '11', nature: 'debit', acceptsEntry: true },
  { code: '1130', name: 'Inventories', level: 3, parentCode: '11', nature: 'debit', acceptsEntry: true },
  { code: '1140', name: 'Prepaid Expenses', level: 3, parentCode: '11', nature: 'debit', acceptsEntry: true },
  { code: '1205', name: 'Property, Plant & Equipment', level: 3, parentCode: '12', nature: 'debit', acceptsEntry: true },
  { code: '1210', name: 'Vehicles', level: 3, parentCode: '12', nature: 'debit', acceptsEntry: true },
  { code: '1215', name: 'Office Equipment', level: 3, parentCode: '12', nature: 'debit', acceptsEntry: true },
  { code: '1220', name: 'Computer Equipment', level: 3, parentCode: '12', nature: 'debit', acceptsEntry: true },
  { code: '1225', name: 'Leasehold Improvements', level: 3, parentCode: '12', nature: 'debit', acceptsEntry: true },
  { code: '1305', name: 'Software & Licenses', level: 3, parentCode: '13', nature: 'debit', acceptsEntry: true },
  { code: '1310', name: 'Goodwill', level: 3, parentCode: '13', nature: 'debit', acceptsEntry: true },
  { code: '1315', name: 'Trademarks & Patents', level: 3, parentCode: '13', nature: 'debit', acceptsEntry: true },
  { code: '1405', name: 'Accum. Depreciation — PPE', level: 3, parentCode: '14', nature: 'credit', acceptsEntry: true },
  { code: '1410', name: 'Accum. Depreciation — Vehicles', level: 3, parentCode: '14', nature: 'credit', acceptsEntry: true },
  { code: '1415', name: 'Accumulated Amortization', level: 3, parentCode: '14', nature: 'credit', acceptsEntry: true },
  { code: '2105', name: 'Accounts Payable — Suppliers', level: 3, parentCode: '21', nature: 'credit', acceptsEntry: true },
  { code: '2110', name: 'Taxes Payable', level: 3, parentCode: '21', nature: 'credit', acceptsEntry: true },
  { code: '2115', name: 'Payroll Payable', level: 3, parentCode: '21', nature: 'credit', acceptsEntry: true },
  { code: '2120', name: 'Short-Term Bank Loans', level: 3, parentCode: '21', nature: 'credit', acceptsEntry: true },
  { code: '2125', name: 'Accrued Liabilities', level: 3, parentCode: '21', nature: 'credit', acceptsEntry: true },
  { code: '2205', name: 'Long-Term Bank Loans', level: 3, parentCode: '22', nature: 'credit', acceptsEntry: true },
  { code: '2210', name: 'Bonds Payable', level: 3, parentCode: '22', nature: 'credit', acceptsEntry: true },
  { code: '2215', name: 'Lease Obligations', level: 3, parentCode: '22', nature: 'credit', acceptsEntry: true },
  { code: '2305', name: 'Provision for Legal Contingencies', level: 3, parentCode: '23', nature: 'credit', acceptsEntry: true },
  { code: '2310', name: 'Provision for Employee Benefits', level: 3, parentCode: '23', nature: 'credit', acceptsEntry: true },
  { code: '3105', name: 'Share Capital', level: 3, parentCode: '31', nature: 'credit', acceptsEntry: true },
  { code: '3110', name: 'Additional Paid-In Capital', level: 3, parentCode: '31', nature: 'credit', acceptsEntry: true },
  { code: '3205', name: 'Legal Reserve', level: 3, parentCode: '32', nature: 'credit', acceptsEntry: true },
  { code: '3210', name: 'Statutory Reserve', level: 3, parentCode: '32', nature: 'credit', acceptsEntry: true },
  { code: '3305', name: 'Retained Earnings from Prior Years', level: 3, parentCode: '33', nature: 'credit', acceptsEntry: true },
  { code: '3405', name: 'Net Income for the Year', level: 3, parentCode: '34', nature: 'credit', acceptsEntry: true },
  { code: '4105', name: 'Sales Revenue', level: 3, parentCode: '41', nature: 'credit', acceptsEntry: true },
  { code: '4110', name: 'Service Revenue', level: 3, parentCode: '41', nature: 'credit', acceptsEntry: true },
  { code: '4115', name: 'Sales Returns & Allowances', level: 3, parentCode: '41', nature: 'debit', acceptsEntry: true },
  { code: '4205', name: 'Interest Income', level: 3, parentCode: '42', nature: 'credit', acceptsEntry: true },
  { code: '4210', name: 'Gain on Asset Sales', level: 3, parentCode: '42', nature: 'credit', acceptsEntry: true },
  { code: '4215', name: 'Other Non-Operating Income', level: 3, parentCode: '42', nature: 'credit', acceptsEntry: true },
  { code: '5105', name: 'Salaries & Wages', level: 3, parentCode: '51', nature: 'debit', acceptsEntry: true },
  { code: '5110', name: 'Payroll Benefits', level: 3, parentCode: '51', nature: 'debit', acceptsEntry: true },
  { code: '5115', name: 'Rent Expense', level: 3, parentCode: '51', nature: 'debit', acceptsEntry: true },
  { code: '5120', name: 'Utilities Expense', level: 3, parentCode: '51', nature: 'debit', acceptsEntry: true },
  { code: '5125', name: 'Office Supplies Expense', level: 3, parentCode: '51', nature: 'debit', acceptsEntry: true },
  { code: '5130', name: 'Professional Fees', level: 3, parentCode: '51', nature: 'debit', acceptsEntry: true },
  { code: '5135', name: 'Insurance Expense', level: 3, parentCode: '51', nature: 'debit', acceptsEntry: true },
  { code: '5140', name: 'Depreciation Expense', level: 3, parentCode: '51', nature: 'debit', acceptsEntry: true },
  { code: '5145', name: 'Amortization Expense', level: 3, parentCode: '51', nature: 'debit', acceptsEntry: true },
  { code: '5205', name: 'Advertising & Marketing', level: 3, parentCode: '52', nature: 'debit', acceptsEntry: true },
  { code: '5210', name: 'Sales Commissions', level: 3, parentCode: '52', nature: 'debit', acceptsEntry: true },
  { code: '5215', name: 'Shipping & Delivery', level: 3, parentCode: '52', nature: 'debit', acceptsEntry: true },
  { code: '5305', name: 'Bank Charges & Interest', level: 3, parentCode: '53', nature: 'debit', acceptsEntry: true },
  { code: '5310', name: 'Foreign Exchange Loss', level: 3, parentCode: '53', nature: 'debit', acceptsEntry: true },
  { code: '5405', name: 'Income Tax Expense', level: 3, parentCode: '54', nature: 'debit', acceptsEntry: true },
  { code: '5410', name: 'Other Taxes', level: 3, parentCode: '54', nature: 'debit', acceptsEntry: true },
  { code: '6105', name: 'Raw Materials', level: 3, parentCode: '61', nature: 'debit', acceptsEntry: true },
  { code: '6110', name: 'Direct Labor', level: 3, parentCode: '61', nature: 'debit', acceptsEntry: true },
  { code: '6115', name: 'Manufacturing Overhead', level: 3, parentCode: '61', nature: 'debit', acceptsEntry: true },
  { code: '6205', name: 'Direct Service Costs', level: 3, parentCode: '62', nature: 'debit', acceptsEntry: true },
  { code: '6210', name: 'Indirect Service Costs', level: 3, parentCode: '62', nature: 'debit', acceptsEntry: true },

  { code: '110501', name: 'Cash on Hand', level: 4, parentCode: '1105', nature: 'debit', acceptsEntry: true },
  { code: '110502', name: 'Petty Cash', level: 4, parentCode: '1105', nature: 'debit', acceptsEntry: true },
  { code: '111001', name: 'Checking Account', level: 4, parentCode: '1110', nature: 'debit', acceptsEntry: true },
  { code: '111002', name: 'Savings Account', level: 4, parentCode: '1110', nature: 'debit', acceptsEntry: true },
  { code: '112001', name: 'Trade Receivables', level: 4, parentCode: '1120', nature: 'debit', acceptsEntry: true },
  { code: '112002', name: 'Allowance for Doubtful Accounts', level: 4, parentCode: '1120', nature: 'credit', acceptsEntry: true },
  { code: '113001', name: 'Raw Materials Inventory', level: 4, parentCode: '1130', nature: 'debit', acceptsEntry: true },
  { code: '113002', name: 'Work in Progress', level: 4, parentCode: '1130', nature: 'debit', acceptsEntry: true },
  { code: '113003', name: 'Finished Goods Inventory', level: 4, parentCode: '1130', nature: 'debit', acceptsEntry: true },
  { code: '210501', name: 'Domestic Suppliers', level: 4, parentCode: '2105', nature: 'credit', acceptsEntry: true },
  { code: '210502', name: 'Foreign Suppliers', level: 4, parentCode: '2105', nature: 'credit', acceptsEntry: true },
  { code: '211001', name: 'VAT Payable', level: 4, parentCode: '2110', nature: 'credit', acceptsEntry: true },
  { code: '211002', name: 'Income Tax Withholding Payable', level: 4, parentCode: '2110', nature: 'credit', acceptsEntry: true },
  { code: '211003', name: 'Corporate Income Tax Payable', level: 4, parentCode: '2110', nature: 'credit', acceptsEntry: true },
  { code: '211501', name: 'Salaries Payable', level: 4, parentCode: '2115', nature: 'credit', acceptsEntry: true },
  { code: '211502', name: 'Social Benefits Payable', level: 4, parentCode: '2115', nature: 'credit', acceptsEntry: true },
  { code: '510501', name: 'Management Salaries', level: 4, parentCode: '5105', nature: 'debit', acceptsEntry: true },
  { code: '510502', name: 'Administrative Staff Salaries', level: 4, parentCode: '5105', nature: 'debit', acceptsEntry: true },
];

async function seed() {
  const app = await NestFactory.createApplicationContext(AppModule);
  const repo = app.get<Repository<Account>>(getRepositoryToken(Account));

  const existing = await repo.count();
  if (existing > 0) {
    console.log(`Chart of accounts already has ${existing} accounts. Skipping seed.`);
    await app.close();
    return;
  }

  const codeMap = new Map<string, string>();

  for (const def of CHART_OF_ACCOUNTS) {
    const parentCode = def.parentCode;
    const parentId = parentCode ? (codeMap.get(parentCode) ?? null) : null;

    const account = new Account();
    account.companyId = '00000000-0000-0000-0000-000000000001';
    account.code = def.code;
    account.name = def.name;
    account.level = def.level;
    account.parentAccountId = parentId ?? undefined;
    account.nature = def.nature;
    account.acceptsEntry = def.acceptsEntry;
    account.active = true;

    const saved = await repo.save(account);
    codeMap.set(def.code, saved.id);
    console.log(`  ${def.code.padEnd(8)} ${def.name.padEnd(42)} L${def.level}`);
  }

  const total = await repo.count();
  console.log(`\n✓ ${total} accounts created successfully.`);
  await app.close();
}

seed().catch((err) => {
  console.error('Seed failed:', err);
  process.exit(1);
});
