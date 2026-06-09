import { Entity, PrimaryGeneratedColumn, Column, ManyToMany } from 'typeorm';
import { Account } from './account.entity';

@Entity('account_tags')
export class AccountTag {
  @PrimaryGeneratedColumn('uuid')
  id: string;

  @Column({ name: 'company_id' })
  companyId: string;

  @Column({ length: 100 })
  name: string;

  @Column({ default: true })
  active: boolean;

  @ManyToMany(() => Account, (a) => a.tags)
  accounts: Account[];
}
