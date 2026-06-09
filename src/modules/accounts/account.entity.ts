import {
  Entity,
  PrimaryGeneratedColumn,
  Column,
  ManyToOne,
  JoinColumn,
  OneToMany,
  ManyToMany,
  JoinTable,
} from 'typeorm';
import { AccountType } from './account-type.entity';
import { Tag } from '../tags/tag.entity';

@Entity('accounts')
export class Account {
  @PrimaryGeneratedColumn('uuid')
  id: string;

  @Column({ name: 'company_id' })
  companyId: string;

  @Column({ length: 20 })
  code: string;

  @Column({ length: 200 })
  name: string;

  @Column()
  level: number;

  @Column({ name: 'parent_account_id', nullable: true })
  parentAccountId?: string;

  @ManyToOne(() => Account, { nullable: true })
  @JoinColumn({ name: 'parent_account_id' })
  parent: Account;

  @OneToMany(() => Account, (a) => a.parent)
  children: Account[];

  @ManyToMany(() => Tag)
  @JoinTable({
    name: 'account_tags',
    joinColumn: { name: 'account_id', referencedColumnName: 'id' },
    inverseJoinColumn: { name: 'tag_id', referencedColumnName: 'id' },
  })
  tags: Tag[];

  @Column({ length: 10 })
  nature: 'debit' | 'credit';

  @Column({ name: 'accepts_entry', default: false })
  acceptsEntry: boolean;

  @Column({ name: 'account_type_id', type: 'uuid', nullable: true })
  accountTypeId?: string | null;

  @ManyToOne(() => AccountType, { nullable: true })
  @JoinColumn({ name: 'account_type_id' })
  accountType?: AccountType;

  @Column({ name: 'reconcile', default: false })
  reconcile: boolean;

  @Column({ type: 'text', nullable: true })
  description?: string | null;

  @Column({ type: 'varchar', length: 10, nullable: true })
  currency?: string | null;

  @Column({ default: true })
  active: boolean;

  @Column({ name: 'created_at', type: 'timestamptz', default: () => 'now()' })
  createdAt: Date;

  @Column({ name: 'updated_at', type: 'timestamptz', default: () => 'now()' })
  updatedAt: Date;
}
