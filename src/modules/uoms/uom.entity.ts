import { Entity, PrimaryGeneratedColumn, Column } from 'typeorm';

@Entity('units_of_measure')
export class Uom {
  @PrimaryGeneratedColumn('uuid') id: string;
  @Column({ name: 'company_id' }) companyId: string;
  @Column({ length: 20 }) code: string;
  @Column({ length: 100 }) name: string;
  @Column({ length: 20, default: 'unit' })
  category: string;
  @Column({ type: 'numeric', precision: 15, scale: 6, default: 1 })
  factor: number;
  @Column({ name: 'uom_type', length: 10, default: 'reference' })
  uomType: string;
  @Column({
    name: 'rounding',
    type: 'numeric',
    precision: 15,
    scale: 6,
    default: 0.01,
  })
  rounding: number;
  @Column({ type: 'boolean', default: true }) active: boolean;
  @Column({ name: 'created_at', type: 'timestamptz', default: () => 'now()' })
  createdAt: Date;
  @Column({ name: 'updated_at', type: 'timestamptz', default: () => 'now()' })
  updatedAt: Date;
}
