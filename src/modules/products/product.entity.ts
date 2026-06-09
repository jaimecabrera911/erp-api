import {
  Entity,
  PrimaryGeneratedColumn,
  Column,
  ManyToOne,
  JoinColumn,
} from 'typeorm';
import { ProductCategory } from '../product-categories/product-category.entity';
import { Account } from '../accounts/account.entity';
import { Tax } from '../taxes/tax.entity';
import { Uom } from '../uoms/uom.entity';

@Entity('products')
export class Product {
  @PrimaryGeneratedColumn('uuid') id: string;
  @Column({ name: 'company_id' }) companyId: string;
  @Column({ length: 50 }) code: string;
  @Column({ length: 300 }) name: string;
  @Column({ type: 'text', nullable: true }) description?: string;
  @Column({ name: 'description_sale', type: 'text', nullable: true })
  descriptionSale?: string;
  @Column({ name: 'description_purchase', type: 'text', nullable: true })
  descriptionPurchase?: string;
  @Column({ name: 'description_picking', type: 'text', nullable: true })
  descriptionPicking?: string;
  @Column({ name: 'category_id', nullable: true }) categoryId?: string;
  @ManyToOne(() => ProductCategory, { nullable: true })
  @JoinColumn({ name: 'category_id' })
  category: ProductCategory;

  @Column({
    name: 'product_type',
    length: 20,
    default: 'consu',
  })
  productType: string;

  @Column({ length: 50, nullable: true })
  barcode?: string;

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

  @Column({
    name: 'sale_price',
    type: 'numeric',
    precision: 15,
    scale: 2,
    default: 0,
  })
  salePrice: number;
  @Column({
    name: 'cost_price',
    type: 'numeric',
    precision: 15,
    scale: 2,
    default: 0,
  })
  costPrice: number;

  @Column({
    name: 'weight',
    type: 'numeric',
    precision: 15,
    scale: 3,
    nullable: true,
  })
  weight?: number;
  @Column({
    name: 'volume',
    type: 'numeric',
    precision: 15,
    scale: 3,
    nullable: true,
  })
  volume?: number;

  @Column({ name: 'uom_id', nullable: true }) uomId?: string;
  @ManyToOne(() => Uom, { nullable: true })
  @JoinColumn({ name: 'uom_id' })
  uom?: Uom;

  @Column({ name: 'uom_po_id', nullable: true }) uomPoId?: string;
  @ManyToOne(() => Uom, { nullable: true })
  @JoinColumn({ name: 'uom_po_id' })
  uomPo?: Uom;

  @Column({ name: 'customer_tax_id', nullable: true }) customerTaxId?: string;
  @ManyToOne(() => Tax, { nullable: true })
  @JoinColumn({ name: 'customer_tax_id' })
  customerTax?: Tax;

  @Column({ name: 'supplier_tax_id', nullable: true }) supplierTaxId?: string;
  @ManyToOne(() => Tax, { nullable: true })
  @JoinColumn({ name: 'supplier_tax_id' })
  supplierTax?: Tax;

  @Column({ name: 'unit_of_measure', length: 10, default: 'Unit' })
  unitOfMeasure: string;

  @Column({ name: 'sale_ok', type: 'boolean', default: true })
  saleOk: boolean;

  @Column({ name: 'purchase_ok', type: 'boolean', default: true })
  purchaseOk: boolean;

  @Column({
    name: 'tracking',
    length: 10,
    default: 'none',
  })
  tracking: string;

  @Column({
    name: 'expiration_time',
    type: 'int',
    nullable: true,
  })
  expirationTime?: number;

  @Column({
    name: 'use_expiration_date',
    type: 'boolean',
    default: false,
  })
  useExpirationDate: boolean;

  @Column({
    name: 'sale_delay',
    type: 'int',
    nullable: true,
  })
  saleDelay?: number;

  @Column({ name: 'image_1920', type: 'text', nullable: true })
  image1920?: string;

  @Column({ type: 'boolean', default: true }) active: boolean;
  @Column({ name: 'created_at', type: 'timestamptz', default: () => 'now()' })
  createdAt: Date;
  @Column({ name: 'updated_at', type: 'timestamptz', default: () => 'now()' })
  updatedAt: Date;
}
