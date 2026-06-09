import {
  Entity,
  PrimaryGeneratedColumn,
  Column,
  ManyToOne,
  JoinColumn,
} from 'typeorm';
import { Account } from '../accounts/account.entity';

@Entity('entities')
export class BusinessEntity {
  @PrimaryGeneratedColumn('uuid')
  id: string;

  @Column({ name: 'company_id' })
  companyId: string;

  @Column({ name: 'entity_type', length: 20 })
  entityType: 'customer' | 'supplier' | 'employee' | 'bank' | 'other';

  @Column({ name: 'document_type', length: 10, default: 'NIT' })
  documentType: string;

  @Column({ name: 'document_number', length: 30 })
  documentNumber: string;

  @Column({ name: 'business_name', length: 300 })
  businessName: string;

  @Column({ name: 'trade_name', type: 'varchar', length: 300, nullable: true })
  tradeName: string | null;

  @Column({ type: 'varchar', length: 300, nullable: true })
  address: string | null;

  @Column({ type: 'varchar', length: 50, nullable: true })
  phone: string | null;

  @Column({ type: 'varchar', length: 200, nullable: true })
  email: string | null;

  @Column({
    name: 'contact_person',
    type: 'varchar',
    length: 200,
    nullable: true,
  })
  contactPerson: string | null;

  @Column({ type: 'varchar', length: 100, nullable: true })
  city: string | null;

  @Column({ name: 'tax_regime', type: 'varchar', length: 50, nullable: true })
  taxRegime: string | null;

  @Column({ name: 'retention_agent', default: false })
  retentionAgent: boolean;

  @Column({ name: 'great_contributor', default: false })
  greatContributor: boolean;

  @Column({ name: 'self_retaining', default: false })
  selfRetaining: boolean;

  @Column({ name: 'receivables_account_id', type: 'uuid', nullable: true })
  receivablesAccountId: string | null;

  @ManyToOne(() => Account, { nullable: true })
  @JoinColumn({ name: 'receivables_account_id' })
  receivablesAccount: Account | null;

  @Column({ name: 'payables_account_id', type: 'uuid', nullable: true })
  payablesAccountId: string | null;

  @ManyToOne(() => Account, { nullable: true })
  @JoinColumn({ name: 'payables_account_id' })
  payablesAccount: Account | null;

  @Column({ default: true })
  active: boolean;

  @Column({ name: 'created_at', type: 'timestamptz', default: () => 'now()' })
  createdAt: Date;

  @Column({ name: 'updated_at', type: 'timestamptz', default: () => 'now()' })
  updatedAt: Date;
}
