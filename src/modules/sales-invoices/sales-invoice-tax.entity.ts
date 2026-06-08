import { Entity, PrimaryGeneratedColumn, Column, ManyToOne, JoinColumn } from 'typeorm';
import { SalesInvoice } from './sales-invoice.entity';

@Entity('sales_invoice_taxes')
export class SalesInvoiceTax {
  @PrimaryGeneratedColumn('uuid')
  id: string;

  @Column({ name: 'company_id' })
  companyId: string;

  @Column({ name: 'invoice_id' })
  invoiceId: string;

  @ManyToOne(() => SalesInvoice, (i) => i.taxes)
  @JoinColumn({ name: 'invoice_id' })
  invoice: SalesInvoice;

  @Column({ name: 'tax_id' })
  taxId: string;

  @Column({ name: 'taxable_amount', type: 'numeric', precision: 18, scale: 4, default: 0 })
  taxableAmount: number;

  @Column({ name: 'tax_amount', type: 'numeric', precision: 18, scale: 4, default: 0 })
  taxAmount: number;

  @Column({ name: 'created_at', type: 'timestamptz', default: () => 'now()' })
  createdAt: Date;
}
