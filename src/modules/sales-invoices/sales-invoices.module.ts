import { Module } from '@nestjs/common';
import { TypeOrmModule } from '@nestjs/typeorm';
import { SalesInvoicesController } from './sales-invoices.controller';
import { SalesInvoicesService } from './sales-invoices.service';
import { SalesInvoice } from './sales-invoice.entity';
import { SalesInvoiceLine } from './sales-invoice-line.entity';
import { SalesInvoiceTax } from './sales-invoice-tax.entity';
import { Account } from '../accounts/account.entity';
import { JournalEntry } from '../journal-entries/journal-entry.entity';
import { JournalEntryLine } from '../journal-entries/journal-entry-line.entity';
import { Tax } from '../taxes/tax.entity';

@Module({
  imports: [
    TypeOrmModule.forFeature([
      SalesInvoice,
      SalesInvoiceLine,
      SalesInvoiceTax,
      Account,
      JournalEntry,
      JournalEntryLine,
      Tax,
    ]),
  ],
  controllers: [SalesInvoicesController],
  providers: [SalesInvoicesService],
  exports: [SalesInvoicesService],
})
export class SalesInvoicesModule {}
