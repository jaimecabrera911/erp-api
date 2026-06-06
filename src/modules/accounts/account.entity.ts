import {
  Entity,
  PrimaryGeneratedColumn,
  Column,
  ManyToOne,
  JoinColumn,
  OneToMany,
} from 'typeorm';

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

  @Column({ length: 10 })
  nature: 'debit' | 'credit';

  @Column({ name: 'accepts_entry', default: false })
  acceptsEntry: boolean;

  @Column({ default: true })
  active: boolean;

  @Column({ name: 'created_at', type: 'timestamptz', default: () => 'now()' })
  createdAt: Date;

  @Column({ name: 'updated_at', type: 'timestamptz', default: () => 'now()' })
  updatedAt: Date;
}
