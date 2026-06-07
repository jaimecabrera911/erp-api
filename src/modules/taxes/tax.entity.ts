import {
  Entity,
  PrimaryGeneratedColumn,
  Column,
} from 'typeorm';

@Entity('taxes')
export class Tax {
  @PrimaryGeneratedColumn('uuid')
  id: string;

  @Column({ name: 'company_id' })
  companyId: string;

  @Column({ length: 100 })
  name: string;

  @Column({ length: 20 })
  code: string;

  @Column({ name: 'tax_type', length: 20 })
  taxType: string;

  @Column({ type: 'numeric', precision: 5, scale: 2 })
  rate: number;

  @Column({ name: 'account_id' })
  accountId: string;

  @Column({ name: 'advance_account_id', nullable: true })
  advanceAccountId: string;

  @Column({ name: 'purchase_account_id', nullable: true })
  purchaseAccountId: string;

  @Column({ name: 'is_withholding', type: 'boolean', default: false })
  isWithholding: boolean;

  @Column({ type: 'boolean', default: true })
  active: boolean;

  @Column({ name: 'created_at', type: 'timestamptz', default: () => 'now()' })
  createdAt: Date;

  @Column({ name: 'updated_at', type: 'timestamptz', default: () => 'now()' })
  updatedAt: Date;
}
