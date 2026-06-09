import { ApiProperty, ApiPropertyOptional } from '@nestjs/swagger';
import {
  IsString,
  IsNumber,
  IsBoolean,
  IsOptional,
  IsUUID,
  IsIn,
  Min,
  Length,
} from 'class-validator';

export class CreateProductDto {
  @ApiProperty({ description: 'Product SKU/code', example: 'PROD-001' })
  @IsString()
  @Length(1, 50)
  code: string;

  @ApiProperty({ description: 'Product name', example: 'Laptop ThinkPad X1' })
  @IsString()
  @Length(1, 300)
  name: string;

  @ApiPropertyOptional({ description: 'Product description (invoice)' })
  @IsString()
  @IsOptional()
  description?: string;

  @ApiPropertyOptional({ description: 'Description for sale/eCommerce' })
  @IsString()
  @IsOptional()
  descriptionSale?: string;

  @ApiPropertyOptional({ description: 'Description for purchase orders' })
  @IsString()
  @IsOptional()
  descriptionPurchase?: string;

  @ApiPropertyOptional({ description: 'Description for picking/packing' })
  @IsString()
  @IsOptional()
  descriptionPicking?: string;

  @ApiPropertyOptional({
    description: 'Product type',
    default: 'consu',
    enum: ['consu', 'service', 'stock', 'product'],
  })
  @IsString()
  @IsIn(['consu', 'service', 'stock', 'product'])
  @IsOptional()
  productType?: string;

  @ApiPropertyOptional({ description: 'Barcode (EAN-13, UPC, etc.)' })
  @IsString()
  @IsOptional()
  @Length(0, 50)
  barcode?: string;

  @ApiPropertyOptional({ description: 'Category UUID' })
  @IsUUID()
  @IsOptional()
  categoryId?: string;

  @ApiPropertyOptional({ description: 'Sale price', default: 0 })
  @IsNumber()
  @Min(0)
  @IsOptional()
  salePrice?: number;

  @ApiPropertyOptional({ description: 'Cost price', default: 0 })
  @IsNumber()
  @Min(0)
  @IsOptional()
  costPrice?: number;

  @ApiPropertyOptional({ description: 'Weight' })
  @IsNumber()
  @Min(0)
  @IsOptional()
  weight?: number;

  @ApiPropertyOptional({ description: 'Volume' })
  @IsNumber()
  @Min(0)
  @IsOptional()
  volume?: number;

  @ApiPropertyOptional({ description: 'Unit of measure UUID' })
  @IsUUID()
  @IsOptional()
  uomId?: string;

  @ApiPropertyOptional({ description: 'Purchase unit of measure UUID' })
  @IsUUID()
  @IsOptional()
  uomPoId?: string;

  @ApiPropertyOptional({ description: 'Default customer tax UUID' })
  @IsUUID()
  @IsOptional()
  customerTaxId?: string;

  @ApiPropertyOptional({ description: 'Default supplier tax UUID' })
  @IsUUID()
  @IsOptional()
  supplierTaxId?: string;

  @ApiPropertyOptional({
    description: 'Unit of measure (display)',
    default: 'Unit',
  })
  @IsString()
  @IsOptional()
  unitOfMeasure?: string;

  @ApiPropertyOptional({ description: 'Can be sold', default: true })
  @IsBoolean()
  @IsOptional()
  saleOk?: boolean;

  @ApiPropertyOptional({ description: 'Can be purchased', default: true })
  @IsBoolean()
  @IsOptional()
  purchaseOk?: boolean;

  @ApiPropertyOptional({
    description: 'Tracking method',
    default: 'none',
    enum: ['none', 'lot', 'serial'],
  })
  @IsString()
  @IsIn(['none', 'lot', 'serial'])
  @IsOptional()
  tracking?: string;

  @ApiPropertyOptional({ description: 'Expiration time in days' })
  @IsNumber()
  @Min(0)
  @IsOptional()
  expirationTime?: number;

  @ApiPropertyOptional({
    description: 'Use expiration date tracking',
    default: false,
  })
  @IsBoolean()
  @IsOptional()
  useExpirationDate?: boolean;

  @ApiPropertyOptional({ description: 'Sales delivery lead time (days)' })
  @IsNumber()
  @Min(0)
  @IsOptional()
  saleDelay?: number;

  @ApiPropertyOptional({ description: 'Product image (base64)' })
  @IsString()
  @IsOptional()
  image1920?: string;

  @ApiPropertyOptional({ description: 'Active', default: true })
  @IsBoolean()
  @IsOptional()
  active?: boolean;

  @ApiPropertyOptional({ description: 'Income account UUID' })
  @IsUUID()
  @IsOptional()
  incomeAccountId?: string;

  @ApiPropertyOptional({ description: 'Expense/cost account UUID' })
  @IsUUID()
  @IsOptional()
  expenseAccountId?: string;
}
