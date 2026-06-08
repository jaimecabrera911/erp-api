import {
  Entity,
  PrimaryGeneratedColumn,
  Column,
  ManyToOne,
  JoinColumn,
} from 'typeorm';
import { Account } from '../accounts/account.entity';

@Entity('balances')
export class Balance {
  @PrimaryGeneratedColumn('uuid')
  id: string;

  @Column({ name: 'company_id' })
  companyId: string;

  @Column({ name: 'account_id' })
  accountId: string;

  @ManyToOne(() => Account)
  @JoinColumn({ name: 'account_id' })
  account: Account;

  @Column({ type: 'int' })
  year: number;

  @Column({ type: 'int' })
  month: number;

  @Column({
    name: 'debit_balance',
    type: 'numeric',
    precision: 18,
    scale: 4,
    default: 0,
  })
  debitBalance: number;

  @Column({
    name: 'credit_balance',
    type: 'numeric',
    precision: 18,
    scale: 4,
    default: 0,
  })
  creditBalance: number;

  @Column({ name: 'total_transactions', type: 'int', default: 0 })
  totalTransactions: number;

  @Column({
    name: 'last_updated',
    type: 'timestamptz',
    default: () => 'now()',
  })
  lastUpdated: Date;
}
