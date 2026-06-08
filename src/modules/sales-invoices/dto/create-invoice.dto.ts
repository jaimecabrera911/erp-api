import { ApiProperty, ApiPropertyOptional } from '@nestjs/swagger';
import { IsString, IsIn, IsUUID, IsOptional, IsArray, ValidateNested, IsNumber, Min, IsDateString } from 'class-validator';
import { Type } from 'class-transformer';

export class CreateInvoiceLineDto {
  @ApiProperty({ description: 'Account UUID (revenue account for sales)' })
  @IsUUID()
  accountId: string;

  @ApiPropertyOptional({ description: 'Line description' })
  @IsString()
  @IsOptional()
  description?: string;

  @ApiProperty({ default: 1 })
  @IsNumber()
  @Min(1)
  quantity: number;

  @ApiProperty()
  @IsNumber()
  @Min(0)
  unitPrice: number;

  @ApiProperty()
  @IsNumber()
  @Min(0)
  subtotal: number;
}

export class CreateInvoiceTaxDto {
  @ApiProperty({ description: 'Tax UUID' })
  @IsUUID()
  taxId: string;

  @ApiProperty()
  @IsNumber()
  @Min(0)
  taxableAmount: number;

  @ApiProperty()
  @IsNumber()
  @Min(0)
  taxAmount: number;
}

export class CreateInvoiceDto {
  @ApiProperty({ enum: ['FV', 'NC'], default: 'FV' })
  @IsString()
  @IsIn(['FV', 'NC'])
  @IsOptional()
  documentType?: 'FV' | 'NC';

  @ApiProperty({ example: 'FV' })
  @IsString()
  @IsOptional()
  prefix?: string;

  @ApiProperty({ example: '2026-06-08' })
  @IsDateString()
  entryDate: string;

  @ApiProperty({ description: 'Customer entity UUID' })
  @IsUUID()
  customerId: string;

  @ApiPropertyOptional()
  @IsString()
  @IsOptional()
  description?: string;

  @ApiProperty()
  @IsNumber()
  @Min(0)
  subtotal: number;

  @ApiProperty({ default: 0 })
  @IsNumber()
  @Min(0)
  @IsOptional()
  taxTotal?: number;

  @ApiProperty()
  @IsNumber()
  @Min(0)
  total: number;

  @ApiProperty({ type: [CreateInvoiceLineDto] })
  @IsArray()
  @ValidateNested({ each: true })
  @Type(() => CreateInvoiceLineDto)
  lines: CreateInvoiceLineDto[];

  @ApiPropertyOptional({ type: [CreateInvoiceTaxDto] })
  @IsArray()
  @ValidateNested({ each: true })
  @Type(() => CreateInvoiceTaxDto)
  @IsOptional()
  taxes?: CreateInvoiceTaxDto[];
}
