import {
  Entity,
  PrimaryGeneratedColumn,
  Column,
  ManyToOne,
  JoinColumn,
  OneToMany,
} from 'typeorm';
import { Account } from '../accounts/account.entity';

@Entity('product_categories')
export class ProductCategory {
  @PrimaryGeneratedColumn('uuid') id: string;
  @Column({ name: 'company_id' }) companyId: string;
  @Column({ length: 20 }) code: string;
  @Column({ length: 200 }) name: string;
  @Column({ type: 'text', nullable: true }) description?: string;
  @Column({ name: 'parent_id', nullable: true }) parentId?: string;
  @Column({ name: 'parent_path', length: 500, nullable: true })
  parentPath?: string;

  @ManyToOne(() => ProductCategory, { nullable: true })
  @JoinColumn({ name: 'parent_id' })
  parent: ProductCategory;
  @OneToMany(() => ProductCategory, (c) => c.parent)
  children: ProductCategory[];

  @Column({ name: 'income_account_id', nullable: true })
  incomeAccountId?: string;
  @Column({ name: 'expense_account_id', nullable: true })
  expenseAccountId?: string;

  @ManyToOne(() => Account, { nullable: true })
  @JoinColumn({ name: 'income_account_id' })
  incomeAccount?: Account;

  @ManyToOne(() => Account, { nullable: true })
  @JoinColumn({ name: 'expense_account_id' })
  expenseAccount?: Account;

  @Column({ type: 'boolean', default: true }) active: boolean;
  @Column({ name: 'created_at', type: 'timestamptz', default: () => 'now()' })
  createdAt: Date;
  @Column({ name: 'updated_at', type: 'timestamptz', default: () => 'now()' })
  updatedAt: Date;
}
