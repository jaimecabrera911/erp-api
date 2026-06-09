import { Entity, PrimaryGeneratedColumn, Column, OneToMany } from 'typeorm';
import { SalesInvoiceLine } from './sales-invoice-line.entity';
import { SalesInvoiceTax } from './sales-invoice-tax.entity';

@Entity('sales_invoices')
export class SalesInvoice {
  @PrimaryGeneratedColumn('uuid')
  id: string;

  @Column({ name: 'company_id' })
  companyId: string;

  @Column({ name: 'document_type', length: 20, default: 'FV' })
  documentType: 'FV' | 'NC';

  @Column({ length: 10, default: '' })
  prefix: string;

  @Column()
  number: number;

  @Column({ name: 'entry_date', type: 'date' })
  entryDate: string;

  @Column({ name: 'customer_id' })
  customerId: string;

  @Column({ type: 'text', nullable: true })
  description: string | null;

  @Column({ type: 'numeric', precision: 18, scale: 4, default: 0 })
  subtotal: number;

  @Column({
    name: 'tax_total',
    type: 'numeric',
    precision: 18,
    scale: 4,
    default: 0,
  })
  taxTotal: number;

  @Column({ type: 'numeric', precision: 18, scale: 4, default: 0 })
  total: number;

  @Column({ length: 20, default: 'draft' })
  status: 'draft' | 'posted' | 'voided';

  @Column({ name: 'related_invoice_id', type: 'varchar', nullable: true })
  relatedInvoiceId: string | null;

  @Column({ name: 'created_by', type: 'varchar', length: 200, nullable: true })
  createdBy: string | null;

  @Column({ name: 'posted_at', type: 'timestamptz', nullable: true })
  postedAt: Date | null;

  @Column({ name: 'voided_at', type: 'timestamptz', nullable: true })
  voidedAt: Date | null;

  @Column({ name: 'void_reason', type: 'text', nullable: true })
  voidReason: string | null;

  @Column({ name: 'created_at', type: 'timestamptz', default: () => 'now()' })
  createdAt: Date;

  @Column({ name: 'updated_at', type: 'timestamptz', default: () => 'now()' })
  updatedAt: Date;

  @OneToMany(() => SalesInvoiceLine, (l) => l.invoice, { cascade: true })
  lines: SalesInvoiceLine[];

  @OneToMany(() => SalesInvoiceTax, (t) => t.invoice, { cascade: true })
  taxes: SalesInvoiceTax[];
}
